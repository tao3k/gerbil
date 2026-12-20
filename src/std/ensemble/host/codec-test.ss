;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Detached envelope framing, signature and structural validation tests
(import :std/test
        :std/error
        :std/actor/message
        :std/actor/serde
        :std/crypto/pkey
        :std/io
        :std/serde/marshal
        :std/string/utf8
        :std/vector/u8vector
        ../ucan/interface
        ../ucan/did
        (rename-in ./codec
                   (encode-envelope-frame! prepare-envelope!)
                   (decode-envelope-frame read-envelope)))
(export codec-test)

(def codec-sender (public-key-bytes->did DID-KEY-ED25519-code (make-u8vector 32 1)))
(def codec-receiver (public-key-bytes->did DID-KEY-ED25519-code (make-u8vector 32 2)))

(def (call-with-codec-keys (proc : :procedure))
  => :t
  (using (key (generate-ed25519-key) : PrivKey)
    (unwind-protect
      (using (pub (bytes->ed25519-public-key (private-key->public-bytes key)) : PubKey)
        (unwind-protect (proc key pub) (foreign-release! pub.key)))
      (foreign-release! key.key))))

;; Whole-frame conveniences are test fixtures only. Production borrows controllers.
(def (encode-envelope-frame! (envelope : Envelope)
                            (key      : PrivKey)
                            (limit    : :fixnum)
                            (now      : :integer))
  => :u8vector
  (using (sink (open-buffered-writer #f) : BufferedWriter)
    (unwind-protect
      (using (messages (open-message-writer sink limit) : MessageWriter)
        (unwind-protect
          (begin
            (prepare-envelope! messages envelope key now)
            (messages.flush)
            (get-memory-output-u8vector sink))
          (messages.close)))
      (sink.close))))

(def (decode-envelope-frame (frame : :u8vector)
                           (key   : PubKey)
                           (limit : :fixnum)
                           (now   : :integer))
  => :t
  (using (messages (open-message-reader (open-buffered-reader frame) limit) : MessageReader)
    (unwind-protect (read-envelope messages key now) (messages.close))))

;; Token signatures are opaque fixtures: this codec checks representation, not
;; UCAN trust. The transport must perform authorization before actor dispatch.
(def (codec-envelope)
  => Envelope
  (Envelope source: (Handle codec-sender "actor-a")
            dest: (Handle codec-receiver "alias-b")
            message: ["hello" #u8(1 2 3)]
            protocol: "/request/0"
            expire: 2000
            continue: (Continue protocol: "/reply/0"
                                auth: (Token type: DELEGATE issuer: codec-sender
                                             audience: codec-receiver protocol: "/reply/0"
                                             expire: 2000 nonce: #u8(7) signature: #u8(8)))
            auth: (Auth auth: [(Token type: INVOKE issuer: codec-sender
                                     audience: codec-receiver protocol: "/request/0"
                                     expire: 2000 nonce: #u8(9) signature: #u8(10))]
                        nonce: (make-u8vector 16 1))))

;; Independently assemble authenticated malformed fixtures and wire expectations.
(def (codec-signed-frame (key  : PrivKey)
                         (body : :u8vector)
                         (tag  : :u8vector := (string->utf8
                                              (string-append "gerbil/ensemble/actor-envelope/v0"
                                                             (string #\nul)))))
  => :u8vector
  (let* ((signature (digest-sign! key (append-u8vectors [tag body]) (make-u8vector 64)))
         (frame (append-u8vectors [(make-u8vector 4) signature body])))
    (u8vector-u32-set! frame 0 (- (u8vector-length frame) 4) big)
    frame))

(def codec-test
  (test-suite "test :std/ensemble/host/codec"
    (test-case "round trip, wire layout and independently verified transcript"
      (call-with-codec-keys
       (lambda (key pub)
         (def original (codec-envelope))
         (def frame (encode-envelope-frame! original key 4096 1000))
         (def decoded (decode-envelope-frame frame pub 4096 1000))
         (check (u8vector-u32-ref frame 0 big) => (- (u8vector-length frame) 4))
         (check (Envelope-message decoded) => (Envelope-message original))
         (check (Handle-actor (Envelope-dest decoded)) => "alias-b")
         (check (Envelope-protocol decoded) => "/request/0")
         (check (Envelope-expire decoded) => 2000)
         (check (u8vector-length (Auth-nonce (Envelope-auth original))) => 16)
         (check (Token-signature (Continue-auth (Envelope-continue decoded))) => #u8(8))
         (check frame => (codec-signed-frame key (marshal-envelope original)))
         ;; No transport deduplication: receiving the same frame again is legal.
         (check (Envelope-message (decode-envelope-frame frame pub 4096 1000))
                => (Envelope-message original)))))
    (test-case "fresh nonces and DAG sharing"
      (call-with-codec-keys
       (lambda (key pub)
         (def original (codec-envelope))
         (def shared ["shared"])
         (set! (Envelope-message original) [shared shared])
         (def first (encode-envelope-frame! original key 4096 1000))
         (def first-nonce (Auth-nonce (Envelope-auth original)))
         (def second (encode-envelope-frame! (codec-envelope) key 4096 1000))
         (def decoded (decode-envelope-frame first pub 4096 1000))
         (def payload (Envelope-message decoded))
         (check (eq? (car payload) (cadr payload)) => #t)
         (check (equal? first-nonce
                        (Auth-nonce (Envelope-auth (decode-envelope-frame second pub 4096 1000))))
                => #f))))
    (test-case "signature, body and domain tampering"
      (call-with-codec-keys
       (lambda (key pub)
         (def frame (encode-envelope-frame! (codec-envelope) key 4096 1000))
         (for-each
          (lambda (offset)
            (def bad (u8vector-copy frame))
            (u8vector-set! bad offset (bitwise-xor 1 (u8vector-ref bad offset)))
            (check-exception (decode-envelope-frame bad pub 4096 1000) IOError?))
          [4 67 68 (- (u8vector-length frame) 1)])
         (check-exception
          (decode-envelope-frame
           (codec-signed-frame key (marshal-envelope (codec-envelope)) #u8()) pub 4096 1000)
          IOError?)
         (call-with-codec-keys
          (lambda (_ wrong-pub)
            (check-exception (decode-envelope-frame frame wrong-pub 4096 1000) IOError?))))))
    (test-case "signature verification precedes deserialization"
      (call-with-codec-keys
       (lambda (key pub)
         (def bad (codec-signed-frame key #u8(255)))
         (u8vector-set! bad 4 (bitwise-xor 1 (u8vector-ref bad 4)))
         (check-exception
          (decode-envelope-frame bad pub 4096 1000)
          (lambda (e) (and (IOError? e) (equal? (Error-message e) "invalid envelope signature")))))))
    (test-case "exact payload boundary includes signature, not prefix"
      (call-with-codec-keys
       (lambda (key pub)
         (def frame (encode-envelope-frame! (codec-envelope) key 4096 1000))
         (def limit (- (u8vector-length frame) 4))
         (check (u8vector-length (encode-envelope-frame! (codec-envelope) key limit 1000))
                => (+ limit 4))
         (check (Envelope? (decode-envelope-frame frame pub limit 1000)) => #t)
         (check-exception (encode-envelope-frame! (codec-envelope) key (- limit 1) 1000)
                          MessageSizeError?)
         (check-exception (decode-envelope-frame frame pub (- limit 1) 1000)
                          MessageSizeError?)
         (def huge (codec-envelope))
         (set! (Envelope-message huge) (make-u8vector 10000))
         (check-exception (encode-envelope-frame! huge key 1024 1000) MessageSizeError?)
         (check-exception (encode-envelope-frame! (codec-envelope) key 0 1000) MessageSizeError?)
         (check-exception (decode-envelope-frame frame pub -1 1000) ContractViolation?)
         (check-exception (encode-envelope-frame! (codec-envelope) key 268435453 1000)
                          ContractViolation?))))
    (test-case "length mismatch, truncation and hard ceiling"
      (call-with-codec-keys
       (lambda (key pub)
         (def frame (encode-envelope-frame! (codec-envelope) key 4096 1000))
         (check (decode-envelope-frame #u8() pub 4096 1000) => '#!eof)
         (for-each
          (lambda (size)
            (check-exception (decode-envelope-frame (subu8vector frame 0 size) pub 4096 1000)
                             IOError?))
          [3 4 67 68 (- (u8vector-length frame) 1)])
         (def bad (u8vector-copy frame))
         (u8vector-u32-set! bad 0 #xffffffff big)
         (check-exception (decode-envelope-frame bad pub 268435452 1000) MessageSizeError?)
         (using (input (open-message-reader (open-buffered-reader (append-u8vectors [frame #u8(0)])) 4096)
                       : MessageReader)
           (unwind-protect
             (begin
               (check (Envelope? (read-envelope input pub 1000)) => #t)
               (check-exception (read-envelope input pub 1000) premature-end-of-input-error?))
             (input.close))))))
    (test-case "authenticated trailing bytes and malformed roots"
      (call-with-codec-keys
       (lambda (key pub)
         (check-exception
          (decode-envelope-frame
           (codec-signed-frame key (append-u8vectors [(marshal-envelope (codec-envelope)) #u8(0)]))
           pub 4096 1000)
          IOError?)
         (check-exception (decode-envelope-frame (codec-signed-frame key #u8(255)) pub 4096 1000)
                          (lambda (_) #t))
         (check-exception
          (decode-envelope-frame (codec-signed-frame key (marshal ["not an envelope"])) pub 4096 1000)
          ContractViolation?))))
    (test-case "outgoing rejects local sources, improper credentials and cycles"
      (call-with-codec-keys
       (lambda (key _)
         (def local (codec-envelope))
         (set! (Envelope-source local) (LocalActor (current-thread)))
         (check-exception (encode-envelope-frame! local key 4096 1000) IOError?)
         (def improper (codec-envelope))
         (set! (Auth-auth (Envelope-auth improper)) (cons 'invalid 'tail))
         (check-exception (encode-envelope-frame! improper key 4096 1000) IOError?)
         (def cyclic (codec-envelope))
         (def payload ["cycle"])
         (set-cdr! payload payload)
         (set! (Envelope-message cyclic) payload)
         (check-exception (encode-envelope-frame! cyclic key 4096 1000) (lambda (_) #t))
         ;; Failure has no persistent codec state to poison the next encode.
         (check (u8vector? (encode-envelope-frame! (codec-envelope) key 4096 1000)) => #t))))
    (test-case "authenticated invalid envelope fields"
      (call-with-codec-keys
       (lambda (key pub)
         (for-each
          (lambda (mutate!)
            (def envelope (codec-envelope))
            (mutate! envelope)
            (check-exception
             (decode-envelope-frame (codec-signed-frame key (marshal-envelope envelope)) pub 4096 1000)
             IOError?))
          [(lambda (e) (set! (Envelope-auth e) #f))
           (lambda (e) (set! (Auth-nonce (Envelope-auth e)) #f))
           (lambda (e) (set! (Auth-nonce (Envelope-auth e)) (make-u8vector 15)))
           (lambda (e) (set! (Envelope-expire e) #f))
           (lambda (e) (set! (Envelope-expire e) 1000))
           (lambda (e) (set! (Envelope-dest e) (ActorGroup "group")))
           (lambda (e) (set! (Auth-auth (Envelope-auth e)) []))
           (lambda (e) (set! (Auth-auth (Envelope-auth e)) (car (Auth-auth (Envelope-auth e)))))
           (lambda (e) (set! (Token-type (car (Auth-auth (Envelope-auth e)))) DELEGATE))
           (lambda (e) (set! (Continue-auth (Envelope-continue e)) #f))
           (lambda (e) (set! (Token-type (Continue-auth (Envelope-continue e))) INVOKE))]))))
    (test-case "borrowed controllers defer publication, reuse storage and discard failures"
      (call-with-codec-keys
       (lambda (key pub)
         (using ((sink (open-buffered-writer #f) : BufferedWriter)
                 (output (open-message-writer sink 4096) : MessageWriter))
           (unwind-protect
             (let (storage (output.payload-buffer))
               (prepare-envelope! output (codec-envelope) key 1000)
               (check (get-memory-output-u8vector sink #f) => #u8())
               (check (eq? storage (output.payload-buffer)) => #t)
               (check-exception (prepare-envelope! output (codec-envelope) key 1000) ContractViolation?)
               (output.flush)
               (let (huge (codec-envelope))
                 (set! (Envelope-message huge) (make-u8vector 10000))
                 (check-exception (prepare-envelope! output huge key 1000) MessageSizeError?))
               (check (output.payload-length) => 0)
               (prepare-envelope! output (codec-envelope) key 1000)
               (check (eq? storage (output.payload-buffer)) => #t)
               (output.flush)
               (using (input (open-message-reader
                              (open-buffered-reader (get-memory-output-u8vector sink)) 4096)
                             : MessageReader)
                 (unwind-protect
                   (begin
                     (check (Envelope? (read-envelope input pub 1000)) => #t)
                     (check (Envelope? (read-envelope input pub 1000)) => #t)
                     (check (read-envelope input pub 1000) => '#!eof))
                   (input.close))))
             (output.close))))))
    (test-case "bad signature restores borrowed bytes and next frame survives skip"
      (call-with-codec-keys
       (lambda (key pub)
         (def good (encode-envelope-frame! (codec-envelope) key 4096 1000))
         (def bad (u8vector-copy good))
         (u8vector-set! bad 4 (bitwise-xor 1 (u8vector-ref bad 4)))
         (using (input (open-message-reader (open-buffered-reader (append-u8vectors [bad good])) 4096)
                       : MessageReader)
           (unwind-protect
             (begin
               (check-exception (read-envelope input pub 1000) IOError?)
               (check (subu8vector (input.payload-buffer) 4 (u8vector-length bad))
                      => (subu8vector bad 4 (u8vector-length bad)))
               (input.skip-message)
               (check (Envelope? (read-envelope input pub 1000)) => #t)
               (check (read-envelope input pub 1000) => '#!eof))
             (input.close))))))
    (test-case "multiple credentials and absent continuation"
      (call-with-codec-keys
       (lambda (key pub)
         (def envelope (codec-envelope))
         (def token (car (Auth-auth (Envelope-auth envelope))))
         (set! (Auth-auth (Envelope-auth envelope)) [token token])
         (set! (Envelope-continue envelope) #f)
         (def decoded (decode-envelope-frame (encode-envelope-frame! envelope key 4096 1000)
                                             pub 4096 1000))
         (check (length (Auth-auth (Envelope-auth decoded))) => 2)
         (check (Envelope-continue decoded) => #f))))))
