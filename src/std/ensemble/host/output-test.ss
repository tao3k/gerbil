;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Synchronous actor publication fixtures; no sockets or Host workers
(import (for-syntax (only-in :gerbil/expander core-resolve-path))
        :std/test
        :std/error
        :std/interface
        :std/actor/message
        :std/crypto/pkey
        :std/encoding/zlib
        :std/io
        :std/serde/interface
        :std/serde/marshal
        :std/serde/serialize
        :std/string/utf8
        :std/time/time
        :std/time/timeout
        :std/vector/u8vector
        ../network/interface
        ../ucan/interface
        ../ucan/did
        ./codec)
(export output-test)

;; Expand the actual source with exact-count boundary substitutions. Production
;; has no clock/fault parameters; all encoding/compression remains real by default.
(defsyntax (output-fixture-module stx)
  (syntax-case stx ()
    ((_ name path)
     (let* ((rules '(((##current-time-point) (test-clock) 2)
                     ((open-message-writer self.deflater limit)
                      (test-open-messages self.deflater limit) 1)
                     ((encode-envelope-frame! messages envelope key (exact (floor now)))
                      ((test-encode) messages envelope key (exact (floor now))) 1)
                     ((messages.flush) (test-publish messages) 1)
                     ((deflater.flush) (test-flush deflater) 1)))
            (counts (make-vector (length rules) 0)))
       (def (instrument form)
         (let loop ((rules rules) (i 0))
           (cond
            ((null? rules)
             (if (pair? form)
               (cons (instrument (car form)) (instrument (cdr form)))
               form))
            ((equal? form (caar rules))
             (vector-set! counts i (+ 1 (vector-ref counts i)))
             (cadar rules))
            (else (loop (cdr rules) (+ i 1))))))
       (let (forms
             (call-with-input-file (core-resolve-path #'path (stx-source stx))
               (lambda (port)
                 (let loop ((forms []))
                   (let (form (read port))
                     (if (eof-object? form)
                       (reverse forms)
                       (loop (cons (instrument form) forms))))))))
         (for-each (lambda (rule count)
                     (unless (= count (caddr rule))
                       (error "output fixture anchor changed" rule count)))
                   rules (vector->list counts))
         (datum->syntax #'name
           `(module ,(stx-e #'name)
              ,@forms
              (export #t)
              (def test-clock (make-parameter 1000.25))
              (def test-encode (make-parameter encode-envelope-frame!))
              (def test-construction (make-parameter void))
              (def test-phase (make-parameter 'idle))
              (def (test-open-messages (sink : DeflateWriter) (limit : :fixnum))
                => MessageWriter
                ((test-construction) sink)
                (open-message-writer sink limit))
              (def (test-publish (messages : MessageWriter))
                => :void
                (parameterize ((test-phase 'message)) (messages.flush)))
              (def (test-flush (deflater : DeflateWriter))
                => :void
                (parameterize ((test-phase 'flush)) (deflater.flush))))))))))

(output-fixture-module fixture "output.ss")
(import fixture)

;; Fail inside the real encoder after writing bytes. Its discard handler, not
;; an encoder substitute, must leave the output reusable.
(defclass failing-output-message
  ((failure : :t))
  final: #t)

(implement ObjectWriter failing-output-message
  (write (lambda (self (writer : BufferedWriter) ctx)
           (writer.serialize "partial serialized bytes" ctx)
           (raise self.failure))))

(defstruct recording-stream
  ((bytes         :- BufferedWriter)
   (dead?         :- :boolean)
   (closes        :- :fixnum)
   (writer-closes :- :fixnum)
   (writes        :- :fixnum)
   (observations  :- :list)
   (events        :- :list)
   (deadline     :? IOTimeout)
   (fail-phase    : :t)
   (failure       : :t)
   (fail-close?   :- :boolean)
   (fail-set?     :- :boolean)))
(defstruct recording-writer ((owner :- recording-stream)))

(def (record-write (self  : recording-writer)
                   (input : :u8vector)
                   (start : :fixnum)
                   (end   : :fixnum))
  => :fixnum
  (using (owner self.owner :- recording-stream)
    (set! owner.events (cons (if owner.dead? 'write-closed 'write) owner.events))
    (when owner.dead? (raise-io-closed record-write "aborted fixture"))
    (set! owner.writes (fx+ owner.writes 1))
    (set! owner.observations (cons (cons (test-phase) owner.deadline) owner.observations))
    (when (eq? owner.fail-phase (test-phase)) (raise owner.failure))
    (owner.bytes.write input start end)))

(def (record-writer-close (self : recording-writer))
  => :void
  (using (owner self.owner :- recording-stream)
    (set! owner.writer-closes (fx+ owner.writer-closes 1))
    (set! owner.events (cons 'writer-close owner.events))
    (unless owner.dead? (error "compressor closed before Stream abort"))))

(def (record-abort (self : recording-stream))
  => :void
  ;; Count calls, not just transitions: idempotence must not hide duplicate cleanup.
  (set! self.closes (fx+ self.closes 1))
  (unless self.dead?
    (set! self.dead? #t)
    (set! self.events (cons 'abort self.events))
    (when self.fail-close? (raise 'secondary-abort))))

(def (record-timeout (self : recording-stream)
                     (timeo : IOTimeout))
  => :void
  (when self.dead? (raise-io-closed record-timeout "aborted fixture"))
  (when self.fail-set? (raise self.failure))
  (set! self.deadline timeo))

(implement
 (Closer
  (recording-writer
   (close record-writer-close)))
 (Writer
  (recording-writer
   (write record-write))))
(implement
 (Closer
  (recording-stream
   (close record-abort)))
 (NetworkTimeout
  (recording-stream
   (set-input-timeout! (lambda (_ timeo) (error "output must not set input timeout")))
   (set-output-timeout! record-timeout)))
 (Stream
  (recording-stream
   (connection (lambda (_) (error "output must not access Connection")))
   (id (lambda (_) 1))
   (direction (lambda (_) DIRECTION-OUT))
   (protocol (lambda (_) "/ensemble/actor/v0"))
   (expire (lambda (_) 3000))
   (reader (lambda (_) (error "output must not read Stream")))
   (writer (lambda (self) (Writer (recording-writer self)))))))

(def (new-recording-stream)
  => recording-stream
  (recording-stream (open-buffered-writer #f) #f 0 0 0 [] [] #f #f #f #f #f))

;; Structural credentials, not UCAN authorization evidence.
(def output-sender (public-key-bytes->did DID-KEY-ED25519-code (make-u8vector 32 1)))
(def output-receiver (public-key-bytes->did DID-KEY-ED25519-code (make-u8vector 32 2)))

(def (output-envelope (message : :t := "hello")
                      (expire  : :integer := 2000))
  => Envelope
  (Envelope source: (Handle output-sender "actor") dest: (Handle output-receiver "actor")
            message: message protocol: "/request/0" expire: expire
            auth: (Auth auth: [(Token type: INVOKE issuer: output-sender audience: output-receiver
                                     protocol: "/request/0" expire: 2000
                                     nonce: #u8(9) signature: #u8(10))])))

(def (with-output-keys (proc : :procedure))
  => :t
  (using (key (generate-ed25519-key) : PrivKey)
    (unwind-protect
      (using (pub (bytes->ed25519-public-key (private-key->public-bytes key)) : PubKey)
        (unwind-protect (proc key pub) (foreign-release! pub.key)))
      (foreign-release! key.key))))

(def (send-result (output : ActorOutput)
                  (envelope : Envelope)
                  (key : PrivKey))
  => :list
  (call-with-values (lambda () (actor-output-send! output envelope key)) list))

(def (caught (proc : :procedure))
  => :pair
  (with-catch (lambda (e) (cons 'raised e))
              (lambda () (proc) '(returned))))

(def (with-output (limit : :fixnum)
                  (timeout : :real)
                  (proc : :procedure))
  => :t
  (using (stream (new-recording-stream) :- recording-stream)
    (unwind-protect
      (let (output (open-actor-output stream limit timeout))
        (unwind-protect (proc stream output)
          (ignore-errors (actor-output-close! output))))
      (stream.bytes.close))))

;; Decode all frames through one actual inflater, independently of the sender's
;; persistent deflater. Snapshot copies are confined to these test observations.
(def (decoded-messages (stream : recording-stream)
                       (pub : PubKey)
                       (limit : :fixnum := 262140))
  => :list
  (using (messages (open-message-reader
                    (open-inflate-reader
                     (open-buffered-reader (get-memory-output-u8vector stream.bytes #f)))
                    limit) : MessageReader)
    (unwind-protect!
      (let loop ((result []))
        (let (envelope (decode-envelope-frame messages pub 1000))
          (if (eof-object? envelope)
            (reverse result)
            (loop (cons (Envelope-message envelope) result)))))
      (messages.close))))

;; A finite, poorly compressible payload forces framing through multiple native
;; output buffers; small envelopes alone would only observe the final sync flush.
(def (publication-payload)
  => :list
  (let (bytes (make-u8vector 100000))
    (let loop ((i 0) (seed 1))
      (when (fx< i (u8vector-length bytes))
        (let (next (modulo (+ (* seed 1103515245) 12345) 2147483648))
          (u8vector-set! bytes i (bitwise-and (arithmetic-shift next -16) 255))
          (loop (fx+ i 1) next))))
    ;; Stay within serde's per-vector element limit without reducing wire volume.
    [(subu8vector bytes 0 50000) (subu8vector bytes 50000 100000)]))

(def output-test
  (test-suite "actor stream output"
    (test-case "constructor validation owns the stream and releases an allocated deflater"
      (using (stream (new-recording-stream) :- recording-stream)
        (let ((compressor #f) (native #f))
          (unwind-protect
            (begin
              (parameterize
                  ((test-construction
                    (lambda (deflater)
                      (set! compressor (interface-instance-object deflater))
                      (set! native (slot-ref compressor 'zstream)))))
                (check-exception (open-actor-output stream -1 1) ContractViolation?))
              (check stream.closes => 1)
              (check stream.writer-closes => 1)
              (check (foreign-released? native) => #t)
              (check (slot-ref compressor 'buffer) => #f))
            (stream.bytes.close))))
      (using (stream (new-recording-stream) :- recording-stream)
        (unwind-protect
          (begin
            (check-exception (open-actor-output stream 4096 0) ContractViolation?)
            (check stream.closes => 1)
            (check stream.writer-closes => 0))
          (stream.bytes.close))))
    (test-case "close attempts wrapper release after abort fails and reports first failure"
      (with-output 4096 1
       (lambda (stream output)
         (using ((stream :- recording-stream) (output :- ActorOutput))
           (let* ((compressor (interface-instance-object output.deflater))
                  (native (slot-ref compressor 'zstream)))
             (set! stream.fail-close? #t)
             (check (caught (lambda () (actor-output-close! output))) => '(raised . secondary-abort))
             (check (foreign-released? native) => #t)
             (check (slot-ref compressor 'buffer) => #f)
             (check stream.writer-closes => 1)
             (actor-output-close! output)
             (check stream.closes => 1)
             (check stream.writer-closes => 1))))))
    (test-case "one absolute deadline across multiple framing writes and final flush"
      (with-output-keys
       (lambda (key pub)
         (for-each
          (lambda (duration)
            (with-output 262140 duration
             (lambda (stream output)
               (using (stream :- recording-stream)
                 (let (data (publication-payload))
                   (check (send-result output (output-envelope data 1001) key) => '(sent #f))
                   (let ((message-writes 0) (flush-writes 0)
                         (deadline (cdar stream.observations)))
                     (check (timeout->abs-timeout deadline) => (min 1001.0 (+ 1000.25 duration)))
                     (for-each
                      (lambda (entry)
                        (check (eq? deadline (cdr entry)) => #t)
                        (case (car entry)
                          ((message) (set! message-writes (+ message-writes 1)))
                          ((flush) (set! flush-writes (+ flush-writes 1)))
                          (else (error "unexpected publication phase" entry))))
                      stream.observations)
                     (check (>= message-writes 2) => #t)
                     (check (> flush-writes 0) => #t))
                   (check (decoded-messages stream pub) => [data]))))))
          [0.5 10]))))
    (test-case "publication and compression-flush failures are uncertain, never replayed"
      (with-output-keys
       (lambda (key pub)
         (for-each
          (lambda (phase)
            (for-each
             (lambda (failure)
               (with-output 4096 1
                (lambda (stream output)
                  (using ((stream :- recording-stream) (output :- ActorOutput)
                          (messages output.messages : MessageWriter))
                    (let* ((compressor (interface-instance-object output.deflater))
                           (native (slot-ref compressor 'zstream))
                           (view (messages.writer)))
                      (set! stream.fail-phase phase)
                      (set! stream.failure failure)
                      (set! stream.fail-close? #t)
                      (check (send-result output (output-envelope) key) => ['uncertain failure])
                      (check output.closed? => #t)
                      (check stream.closes => 1)
                      (check stream.writer-closes => 1)
                      (check (foreign-released? native) => #t)
                      (check (slot-ref compressor 'buffer) => #f)
                      (check (memq 'abort (reverse stream.events))
                             => '(abort write-closed writer-close))
                      (let (writes stream.writes)
                        (actor-output-close! output)
                        (check-exception (actor-output-send! output (output-envelope "expired" 999) key)
                                         io-closed-error?)
                        (check stream.writes => writes)
                        (check stream.closes => 1))
                      (check-exception (BufferedWriter-write view #u8(1)) io-closed-error?))))))
             [#f 'write-failure]))
          '(message flush)))))
    (test-case "timeout-setting failure is prepublication and preserves false through abort"
      (with-output-keys
       (lambda (key pub)
         (with-output 4096 1
          (lambda (stream output)
            (using ((stream :- recording-stream) (output :- ActorOutput))
              (set! stream.fail-set? #t)
              (set! stream.fail-close? #t)
              (check (send-result output (output-envelope) key) => '(failed #f))
              (check stream.writes => 0)
              (check output.closed? => #t)
              (check stream.closes => 1)
              (actor-output-close! output)
              (check stream.closes => 1)))))))
    (test-case "observed external closure before publication is not uncertainty"
      (with-output-keys
       (lambda (key pub)
         (with-output 4096 1
          (lambda (stream output)
            (parameterize
                ((test-encode
                  (lambda (messages envelope key now)
                    (encode-envelope-frame! messages envelope key now)
                    (Stream-close stream))))
              (let (result (send-result output (output-envelope) key))
                (check (car result) => 'failed)
                (check (io-closed-error? (cadr result)) => #t)))
            (check (ActorOutput-closed? output) => #t)
            ;; One external abort plus one component cleanup invocation.
            (check (recording-stream-closes stream) => 2)
            (actor-output-close! output)
            (check (recording-stream-closes stream) => 2)
            (check (recording-stream-writer-closes stream) => 1)
            (check (reverse (recording-stream-events stream))
                   => '(abort write-closed writer-close))
            (check (recording-stream-writes stream) => 0))))))
    (test-case "unobserved abort after preparation failure is caught before the next publication"
      (with-output-keys
       (lambda (key pub)
         (with-output 4096 1
          (lambda (stream output)
            (parameterize
                ((test-encode
                  (lambda (messages envelope key now)
                    (Stream-close stream)
                    (raise #f))))
              (check (send-result output (output-envelope) key) => '(failed #f)))
            ;; No failure-path liveness probe: discard does not establish liveness.
            (check (ActorOutput-closed? output) => #f)
            (check (recording-stream-closes stream) => 1) ; external abort only
            (let (result (send-result output (output-envelope) key))
              (check (car result) => 'failed)
              (check (io-closed-error? (cadr result)) => #t))
            (check (ActorOutput-closed? output) => #t)
            (check (recording-stream-closes stream) => 2) ; plus component cleanup
            (actor-output-close! output)
            (check (recording-stream-closes stream) => 2)
            (check (recording-stream-writer-closes stream) => 1)
            (check (reverse (recording-stream-events stream))
                   => '(abort write-closed writer-close))
            (check (recording-stream-writes stream) => 0))))))
    (test-case "signature-inclusive exact limit, overflow discard and reuse"
      (with-output-keys
       (lambda (key pub)
         (let (limit 0)
           (with-output 4096 1
            (lambda (stream output)
              (check (send-result output (output-envelope) key) => '(sent #f))
              (set! limit (u8vector-u32-ref
                           (uncompress (get-memory-output-u8vector
                                        (recording-stream-bytes stream) #f)) 0 big))))
           (with-output limit 1
            (lambda (stream output)
              (using (stream :- recording-stream)
                (let (failure (send-result output (output-envelope (make-u8vector 8192)) key))
                  (check (car failure) => 'failed)
                  (check (MessageSizeError? (cadr failure)) => #t))
                (check stream.writes => 0)
                (check (send-result output (output-envelope) key) => '(sent #f))
                (check (decoded-messages stream pub limit) => '("hello")))))))))
    (test-case "expiration on entry skips codec; expiration after encoding discards"
      (with-output-keys
       (lambda (key pub)
         (with-output 4096 1
          (lambda (stream output)
            (let (expired (output-envelope "old" 1000))
              (parameterize ((test-encode (lambda args (error "expired work reached codec"))))
                (check (send-result output expired key) => '(expired #f)))
              (check (Auth-nonce (Envelope-auth expired)) => #f)
              (check (Envelope-expire expired) => 1000))
            (let (expires (output-envelope "during preparation" 1001))
              (parameterize ((test-clock 1000.25)
                             (test-encode
                              (lambda (messages envelope key now)
                                (encode-envelope-frame! messages envelope key now)
                                (test-clock 1001.0))))
                (check (send-result output expires key) => '(expired #f)))
              (check (Envelope-expire expires) => 1001))
            (check (recording-stream-writes stream) => 0)
            (check (send-result output (output-envelope "fresh") key) => '(sent #f))
            (check (decoded-messages stream pub 4096) => '("fresh")))))))
    (test-case "partial serialization failures including false discard before reuse"
      (with-output-keys
       (lambda (key pub)
         (for-each
          (lambda (failure)
            (with-output 4096 1
             (lambda (stream output)
               (check (send-result output
                                   (output-envelope (failing-output-message failure: failure)) key)
                      => ['failed failure])
               (check (recording-stream-writes stream) => 0)
               (check (send-result output (output-envelope "clean") key) => '(sent #f))
               (check (decoded-messages stream pub 4096) => '("clean")))))
          [#f 'serializer-failure]))))
    (test-case "Closed observed during preparation retires without publication"
      (with-output-keys
       (lambda (key pub)
         (with-output 4096 1
          (lambda (stream output)
            (parameterize
                ((test-encode
                  (lambda (messages envelope key now)
                    (raise-io-closed output-test "preparation observed closure"))))
              (let (result (send-result output (output-envelope) key))
                (check (car result) => 'failed)
                (check (io-closed-error? (cadr result)) => #t)))
            (check (ActorOutput-closed? output) => #t)
            (check (recording-stream-writes stream) => 0))))))
    (test-case "persistent compression, independent v0 signature, fractional deadline"
      (with-output-keys
       (lambda (key pub)
         (with-output 4096 0.5
          (lambda (stream output)
            (using ((stream :- recording-stream) (output :- ActorOutput))
              (let ((first (output-envelope "first"))
                    (deflater output.deflater))
                (check (send-result output first key) => '(sent #f))
                (let* ((raw (uncompress (get-memory-output-u8vector stream.bytes #f)))
                       (size (u8vector-u32-ref raw 0 big))
                       (body (subu8vector raw 68 (u8vector-length raw)))
                       (domain (string->utf8
                                (string-append "gerbil/ensemble/actor-envelope/v0" (string #\nul)))))
                  (check size => (- (u8vector-length raw) 4))
                  (let (valid? (digest-verify! pub (append-u8vectors [domain body])
                                              (subu8vector raw 4 68)))
                    (check valid? => #t)))
                (check (send-result output (output-envelope "second") key) => '(sent #f))
                (check (eq? deflater output.deflater) => #t)
                (check (decoded-messages stream pub 4096) => '("first" "second"))
                (check (> (length stream.observations) 1) => #t)
                (for-each
                 (lambda (observation)
                   (check (timeout->abs-timeout (cdr observation)) => 1000.75))
                 stream.observations))))))))
    (test-case "constructor failure releases deflater and preserves raised false"
      (using (stream (new-recording-stream) :- recording-stream)
        (let ((native #f) (compressor #f))
          (unwind-protect
            (begin
              (set! stream.fail-close? #t)
              (parameterize
                  ((test-construction
                    (lambda (deflater)
                      (set! compressor (interface-instance-object deflater))
                      (set! native (slot-ref compressor 'zstream))
                      (raise #f))))
                (check (caught (lambda () (open-actor-output stream 4096 1)))
                       => '(raised . #f)))
              (check stream.dead? => #t)
              (check stream.closes => 1)
              (check stream.writer-closes => 1)
              (check (foreign-released? native) => #t)
              (check (slot-ref compressor 'buffer) => #f)
              (check (reverse stream.events) => '(abort write-closed writer-close)))
            (stream.bytes.close)))))
    (test-case "close aborts before finalization and invalidates retained views once"
      (with-output 4096 1
       (lambda (stream output)
         (using ((stream :- recording-stream) (output :- ActorOutput)
                 (messages output.messages : MessageWriter)
                 (deflater output.deflater : DeflateWriter))
           (using (view (messages.writer) : BufferedWriter)
             (view.write #u8(1 2 3))
             (check-exception (actor-output-close! output) io-closed-error?)
             (check stream.closes => 1)
             (check stream.writer-closes => 1)
             (check (get-memory-output-u8vector stream.bytes #f) => #u8())
             (check (reverse stream.events) => '(abort write-closed writer-close))
             (actor-output-close! output)
             (check stream.closes => 1)
             (check stream.writer-closes => 1)
             (check-exception (view.write #u8(1)) io-closed-error?)
             (check-exception (messages.flush) io-closed-error?)
             (check-exception (deflater.flush) io-closed-error?))))))))
