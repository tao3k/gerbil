;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Synchronous inbound frame, authorization and cooperative abort fixtures
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import (for-syntax (only-in :gerbil/expander core-resolve-path))
          :std/test
          :std/error
          :std/interface
          :std/actor/message
          :std/actor/serde
          :std/crypto/pkey
          :std/crypto/error
          :std/encoding/zlib
          :std/io
          :std/net/address
          :std/serde/marshal
          :std/string/utf8
          :std/sync/channel
          :std/sync/threads
          :std/time/time
          :std/vector/u8vector
          ../network/interface
          ../network/error
          ../keystore/interface
          ../keystore/memory
          ../ucan/interface
          ../ucan/context
          ../ucan/ext
          ../ucan/util
          ./auth
          ./codec)
  (export input-test)
  ;; Source-boundary hooks are test-only; exact counts reject stale fixtures.
  (defsyntax (input-fixture-module stx)
    (syntax-case stx ()
      ((_ name path)
       (let* ((rules '(((current-time-seconds) (test-clock) 1)
                       ((context.public-key self.peer) (test-key context self.peer) 1)
                       ((open-message-reader self.inflater limit)
                        (test-messages self.inflater limit) 1)
                       ((decode-envelope-frame self.messages self.key)
                        ((test-decode) self.messages self.key) 1)
                       ((check-envelope-auth self.context self.host self.peer envelope)
                        ((test-verify) self.context self.host self.peer envelope) 1)))
              (counts (make-vector (length rules) 0)))
         (def (instrument form)
           (let loop ((rules rules) (i 0))
             (cond
              ((null? rules)
               (if (pair? form)
                 (cons (instrument (car form)) (instrument (cdr form))) form))
              ((equal? form (caar rules))
               (vector-set! counts i (+ 1 (vector-ref counts i)))
               (cadar rules))
              (else (loop (cdr rules) (+ i 1))))))
         (let (forms
               (call-with-input-file (core-resolve-path #'path (stx-source stx))
                 (lambda (port)
                   (let loop ((forms []))
                     (let (form (read port))
                       (if (eof-object? form) (reverse forms)
                         (loop (cons (instrument form) forms))))))))
           (for-each (lambda (rule count)
                       (unless (= count (caddr rule))
                         (error "input source anchor changed" rule count)))
                     rules (vector->list counts))
           (datum->syntax #'name
             `(module ,(stx-e #'name)
                ,@forms
                (export #t)
                (def test-clock (make-parameter (current-time-seconds)))
                (def test-key-hook (make-parameter void))
                (def test-reader-hook (make-parameter void))
                (def test-verify (make-parameter check-envelope-auth))
                (def test-decode
                  (make-parameter
                   (lambda (messages key)
                     (decode-envelope-frame messages key (test-clock)))))
                (def (test-key (context : CapabilityContext) (peer : :string))
                  => PubKey
                  ((test-key-hook) peer)
                  (context.public-key peer))
                (def (test-messages (reader : Reader) (limit : :fixnum))
                  => MessageReader
                  ((test-reader-hook) reader)
                  (open-message-reader reader limit)))))))))

  (input-fixture-module fixture "input.ss")
  (import fixture)

  ;; Open contexts before generating identities, so trust is explicit and isolated.
  (def (with-input-contexts (proc : :procedure))
    => :void
    (using (store (make-memory-keystore #u8(1 2 3)) : Keystore)
      (unwind-protect
        (using (sender (open-capability-context ":memory:" store) : CapabilityContext)
          (unwind-protect
            (using (receiver (open-capability-context ":memory:" store) : CapabilityContext)
              (unwind-protect
                (let ((a (store.generate-key!)) (b (store.generate-key!))
                      (c (store.generate-key!)) (now (current-time-seconds)))
                  (sender.add-root! a)
                  (receiver.add-root! b)
                  (parameterize ((test-clock now))
                    (proc sender receiver a b c now (+ now 3600))))
                (receiver.close)))
            (sender.close)))
        (store.close))))

  (def (input-envelope (sender : CapabilityContext)
                       (a : :string)
                       (b : :string)
                       (expiry : :integer)
                       (message : :t := 'hello))
    => Envelope
    (let (envelope (Envelope source: (Handle a "source") dest: (Handle b "dest")
                            message: message protocol: "/request/read" expire: expiry
                            continue: (Continue protocol: "/reply")))
      (prepare-envelope-auth! sender a envelope)
      envelope))

  (def (frame-bytes (envelope : Envelope)
                    (key : PrivKey)
                    (now : :integer))
    => :u8vector
    (using ((sink (open-buffered-writer #f) : BufferedWriter)
            (messages (open-message-writer sink 16380) : MessageWriter))
      (unwind-protect
        (begin
          (encode-envelope-frame! messages envelope key now)
          (messages.flush)
          (get-memory-output-u8vector sink))
        (messages.close))))

  (def (signed-body (body : :u8vector)
                    (key : PrivKey))
    => :u8vector
    (let* ((domain (string->utf8 (string-append "gerbil/ensemble/actor-envelope/v0" (string #\nul))))
           (signature (digest-sign! key (append-u8vectors [domain body]) (make-u8vector 64)))
           (frame (append-u8vectors [(make-u8vector 4) signature body])))
      (u8vector-u32-set! frame 0 (- (u8vector-length frame) 4) big)
      frame))

  (def (length-prefix (size : :integer))
    => :u8vector
    (let (prefix (make-u8vector 4))
      (u8vector-u32-set! prefix 0 size big)
      prefix))

  ;; Snapshot an unfinished compressed header so drain must fetch again, rather
  ;; than observing a finished compressor's tolerant EOF without touching Reader.
  (def (unfinished-prefix (size : :integer))
    => :u8vector
    (using (sink (open-buffered-writer #f) : BufferedWriter)
      (using (writer (open-deflate-writer sink) : DeflateWriter)
        (unwind-protect!
          (begin
            (writer.write (length-prefix size))
            (writer.flush)
            (get-memory-output-u8vector sink #f))
          (writer.close)))))

  (def (receive-result (input : ActorInput))
    => :list
    (call-with-values (lambda () (actor-input-receive! input)) list))

  (defstruct input-connection
    ((peer :- :string) (closes :- :fixnum) (peer-reads :- :fixnum)))
  (implement
   (Closer
    (input-connection
     (close (lambda (self) (set! self.closes (fx+ self.closes 1))))))
   (NetworkTimeout
    (input-connection
     (set-input-timeout! (lambda args (error "unexpected connection timeout")))
     (set-output-timeout! (lambda args (error "unexpected connection timeout")))))
   (Connection
    (input-connection
     (peer (lambda (self)
             (set! self.peer-reads (fx+ self.peer-reads 1)) self.peer))
     (network (lambda (_) (error "unexpected Network access")))
     (address (lambda (_) (error "unexpected address access")))
     (peer-address (lambda (_) (error "unexpected address access")))
     (direction (lambda (_) DIRECTION-IN))
     (expire (lambda (_) 0))
     (open-stream! (lambda args (error "unexpected stream creation"))))))

  (defstruct input-stream
    ((connection :- Connection)
     (source :- Reader)
     (dead? :- :boolean)
     (closes :- :fixnum)
     (reads :- :fixnum)
     (reader-closes :- :fixnum)
     (failure-at :? :fixnum)
     (gate-at :? :fixnum)
     (gate :- Channel)
     (entered :- Channel)
     (fail-close? :- :boolean)
     (read-hook :- :procedure)))
  (defstruct input-reader ((owner :- input-stream)))

  (def (fixture-read (self : input-reader)
                     (bytes : :u8vector)
                     (start : :fixnum)
                     (end : :fixnum)
                     (need : :fixnum))
    => :fixnum
    (using (stream self.owner :- input-stream)
      (set! stream.reads (fx+ stream.reads 1))
      (stream.read-hook)
      (when (eqv? stream.reads stream.gate-at)
        (channel-put stream.entered #t)
        (when (eq? (channel-get stream.gate 5 'timeout) 'timeout)
          (raise-timeout fixture-read "fixture gate timed out")))
      (when stream.dead? (raise-io-closed fixture-read "external abort"))
      (when (eqv? stream.reads stream.failure-at) (raise 'reader-failure))
      (stream.source.read bytes start (fxmin end (fx+ start (fxmax need 16))) need)))

  (def (fixture-reader-close (self : input-reader))
    => :void
    (using (stream self.owner :- input-stream)
      (set! stream.reader-closes (fx+ stream.reader-closes 1))
      (unless stream.dead? (error "wrapper closed before Stream abort"))
      (stream.source.close)))

  (def (fixture-abort (self : input-stream))
    => :void
    (set! self.closes (fx+ self.closes 1))
    (unless self.dead?
      (set! self.dead? #t)
      (channel-put self.gate #t)
      (when self.fail-close? (raise 'abort-failure))))

  (implement
   (Closer
    (input-reader
     (close fixture-reader-close)))
   (Reader
    (input-reader
     (read fixture-read))))
  (implement
   (Closer
    (input-stream
     (close fixture-abort)))
   (NetworkTimeout
    (input-stream
     (set-input-timeout! (lambda args (error "unexpected timeout change")))
     (set-output-timeout! (lambda args (error "unexpected timeout change")))))
   (Stream
    (input-stream
     (connection (lambda (self) self.connection))
     (id (lambda (_) 1))
     (direction (lambda (_) DIRECTION-IN))
     (protocol (lambda (_) "/ensemble/actor/v0"))
     (expire (lambda (_) 0))
     (reader (lambda (self) (Reader (input-reader self))))
     (writer (lambda (_) (error "input must not get writer"))))))

  (def (new-input-stream (bytes : :u8vector)
                         (peer : :string))
    => input-stream
    (input-stream (Connection (input-connection peer 0 0))
                  (Reader (open-buffered-reader bytes)) #f 0 0 0 #f #f
                  (make-channel) (make-channel) #f void))

  (def (with-input (bytes : :u8vector)
                   (peer : :string)
                   (context : CapabilityContext)
                   (host : :string)
                   (limit : :fixnum)
                   (proc : :procedure))
    => :t
    (using (stream (new-input-stream bytes peer) :- input-stream)
      (unwind-protect
        (let (input (open-actor-input stream limit context host))
          (unwind-protect (proc stream input)
            (ignore-errors (actor-input-close! input))))
        (stream.source.close))))

  (def input-test
    (test-suite "inbound actor stream"
      (test-case "persistent authenticated frames bind peer/key and preserve signed fields and trust"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (receiver.add-root! a)
           (let* ((envelope (input-envelope sender a b expiry))
                  (frame (frame-bytes envelope (sender.get-principal a) now))
                  (token (marshal-token (car (Auth-auth (Envelope-auth envelope)))))
                  (roots (receiver.roots))
                  (keys []))
             (parameterize ((test-key-hook (lambda (peer) (set! keys (cons peer keys)))))
               (with-input (compress (append-u8vectors [frame frame])) a receiver b 16380
                (lambda (stream input)
                  (using ((stream :- input-stream) (input :- ActorInput)
                          (connection (interface-instance-object stream.connection) : input-connection))
                    (let ((inflater input.inflater) (messages input.messages))
                      (set! connection.peer c) ; authenticated selection is already captured
                      (for-each
                       (lambda (_)
                         (let* ((result (receive-result input)) (received (cadr result)))
                           (check (car result) => 'received)
                           (check (Handle-host (Envelope-source received)) => a)
                           (check (Handle-host (Envelope-dest received)) => b)
                           (check (Envelope-expire received) => expiry)
                           (check (marshal-token (car (Auth-auth (Envelope-auth received)))) => token)
                           (check (marshal-token (Continue-auth (Envelope-continue received)))
                                  => (marshal-token (Continue-auth (Envelope-continue envelope))))))
                       '(first second))
                      (check (eq? inflater input.inflater) => #t)
                      (check (eq? messages input.messages) => #t)
                      (check keys => [a])
                      (check connection.peer-reads => 1)
                      (check (receiver.roots) => roots)
                      (check (receive-result input) => '(eof #f))
                      (check stream.closes => 1)
                      (check stream.reader-closes => 1)
                      (check connection.closes => 0))))))))))
      (test-case "signature verification precedes malformed payload decode; rejection advances exactly one frame"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (receiver.add-root! a)
           (let* ((good (frame-bytes (input-envelope sender a b expiry) (sender.get-principal a) now))
                  (wrong-key (frame-bytes (input-envelope sender c b expiry) (sender.get-principal c) now))
                  (tampered (signed-body #u8(255) (sender.get-principal a))))
             (u8vector-set! tampered 4 (bitwise-xor 1 (u8vector-ref tampered 4)))
             (for-each
              (lambda (bad)
                (with-input (compress (append-u8vectors [bad good])) a receiver b 16380
                 (lambda (stream input)
                   (let (result (receive-result input))
                     (check (car result) => 'rejected)
                     (check (Error-message (cadr result)) => "invalid envelope signature"))
                   (check (car (receive-result input)) => 'received)
                   (check (receive-result input) => '(eof #f)))))
              [wrong-key tampered])))))
      (test-case "signed malformed roots, field types, trailing bytes and short frames preserve boundary"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (receiver.add-root! a)
           (let* ((key (sender.get-principal a))
                  (envelope (input-envelope sender a b expiry))
                  (good (frame-bytes envelope key now))
                  (body (marshal-envelope envelope)))
             (unchecked-slot-set! envelope 'protocol 42)
             (for-each
              (lambda (bad)
                (with-input (compress (append-u8vectors [bad good])) a receiver b 16380
                 (lambda (stream input)
                   (check (car (receive-result input)) => 'rejected)
                   (check (car (receive-result input)) => 'received)
                   (check (receive-result input) => '(eof #f)))))
              [(signed-body (marshal 'not-an-envelope) key)
               (signed-body (marshal-envelope envelope) key)
               (signed-body (append-u8vectors [body #u8(0)]) key)
               (signed-body #u8(255) key)
               (append-u8vectors [(length-prefix 64) (make-u8vector 64)])])))))
      (test-case "transport permission alone is not invocation authority; Host mismatches reject"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (receiver.add-input-anchor! (sender.grant! DELEGATE a b "/ensemble/actor/v0" expiry))
           (let* ((key (sender.get-principal a))
                  (envelope (input-envelope sender a b expiry))
                  (good (frame-bytes envelope key now)))
             (with-input (compress good) a receiver b 16380
              (lambda (stream input)
                (let (result (receive-result input))
                  (check (car result) => 'unauthorized)
                  (check (Envelope-protocol (cadr result)) => "/request/read"))))
             (for-each
              (lambda (modify!)
                (let (request (input-envelope sender a b expiry))
                  (modify! request)
                  (with-input (compress (frame-bytes request key now)) a receiver b 16380
                    (lambda (_ input)
                      (check (car (receive-result input)) => 'rejected)))))
              [(lambda ((request : Envelope)) (set! request.continue #f))
               (lambda ((request : Envelope)) (set! request.continue.protocol "/wrong-reply"))])
             (receiver.add-root! a)
             (for-each
              (lambda (mutate!)
                (let (bad (input-envelope sender a b expiry))
                  (mutate! bad)
                  (with-input (compress (append-u8vectors [(frame-bytes bad key now) good])) a receiver b 16380
                   (lambda (stream input)
                     (let (result (receive-result input))
                       (check (car result) => 'rejected)
                       (check (AuthorizationFailure? (cadr result)) => #t))
                     (check (car (receive-result input)) => 'received)))))
              [(lambda (e) (set! (Envelope-source e) (Handle c "third-party")))
               (lambda (e) (set! (Envelope-dest e) (Handle c "wrong-host")))
               (lambda (e) (set! (Envelope-protocol e) "/ungranted"))])))))
      (test-case "entry, read and verification-time expiry never refresh lifetime"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (receiver.add-root! a)
           (let* ((envelope (input-envelope sender a b expiry))
                  (frame (frame-bytes envelope (sender.get-principal a) now)))
             (for-each
              (lambda (phase)
                (parameterize ((test-clock now))
                  (with-input (compress frame) a receiver b 16380
                   (lambda (stream input)
                     (using (stream :- input-stream)
                       (case phase
                         ((entry) (test-clock expiry))
                         ((read) (set! stream.read-hook (lambda () (test-clock expiry)))))
                     (parameterize
                         ((test-verify
                           (lambda (ctx host peer envelope)
                             (let (required (check-envelope-auth ctx host peer envelope))
                               (when (eq? phase 'verify) (test-clock expiry))
                               required))))
                       (check (car (receive-result input)) => 'rejected))
                     (check (Envelope-expire envelope) => expiry))))))
              '(entry read verify))))))
      (test-case "authorization rejects lifetime exhausted since the codec time snapshot"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (receiver.add-root! a)
           (let (envelope (input-envelope sender a b expiry))
             (set! (Envelope-expire envelope) (- now 1))
             (let (frame (frame-bytes envelope (sender.get-principal a) (- now 2)))
               (parameterize ((test-clock (- now 2)))
                 (with-input (compress frame) a receiver b 16380
                  (lambda (stream input)
                    (let (result (receive-result input))
                      (check (car result) => 'rejected)
                      (check (AuthorizationFailure? (cadr result)) => #t))
                    (check (Envelope-expire envelope) => (- now 1))))))))))
      (test-case "context exceptions are terminal; malformed wire identities reject before context"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (receiver.add-root! a)
           (let* ((envelope (input-envelope sender a b expiry))
                  (key (sender.get-principal a))
                  (frame (frame-bytes envelope key now)))
             (let (failure (ContractViolation "custom context failure"))
               (parameterize ((test-verify (lambda args (raise failure))))
                 (with-input (compress frame) a receiver b 16380
                  (lambda (stream input)
                    (let (result (receive-result input))
                      (check (car result) => 'failed)
                      (check (eq? (cadr result) failure) => #t))
                    (check (ActorInput-closed? input) => #t)))))
              ;; Raw signed bytes bypass the encoder's canonical admission check.
              (set! (Envelope-source envelope) (Handle "not-a-did" "source"))
              (with-input (compress (append-u8vectors [(signed-body (marshal-envelope envelope) key) frame]))
                          a receiver b 16380
               (lambda (stream input)
                 (parameterize ((test-verify (lambda args (error "malformed endpoint reached context"))))
                   (let (result (receive-result input))
                     (check (car result) => 'rejected)
                     (check (IOError? (cadr result)) => #t)))
                 (check (ActorInput-closed? input) => #f)
                 (check (car (receive-result input)) => 'received)))
             ;; Exception type does not affect decode recovery: an intact frame
             ;; boundary and successful skip suffice, unlike the context stage.
             (for-each
              (lambda (failure)
                (with-input (compress (append-u8vectors [frame frame])) a receiver b 16380
                 (lambda (stream input)
                   (parameterize
                       ((test-decode
                         (lambda (messages key)
                           (decode-envelope-frame messages key now)
                           (raise failure))))
                     (let (result (receive-result input))
                       (check (car result) => 'rejected)
                       (check (eq? (cadr result) failure) => #t)))
                   (check (ActorInput-closed? input) => #f)
                   (check (car (receive-result input)) => 'received))))
              [(ContractViolation "custom untaint failure" where: 'custom-callback)
               (LibCryptoError 'input-test 0)])))))
      (test-case "exact limit, bounded oversize drain and hard ceiling"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (receiver.add-root! a)
           (let* ((frame (frame-bytes (input-envelope sender a b expiry) (sender.get-principal a) now))
                  (limit (- (u8vector-length frame) 4))
                  (oversize (append-u8vectors [(length-prefix (+ limit 1)) (make-u8vector (+ limit 1))])))
             (with-input (compress (append-u8vectors [oversize frame])) a receiver b limit
              (lambda (stream input)
                (using (messages (ActorInput-messages input) : MessageReader)
                  (let (view (messages.reader))
                    (let (result (receive-result input))
                      (check (car result) => 'rejected)
                      (check (MessageSizeError? (cadr result)) => #t))
                    (check (eq? view (messages.reader)) => #t)
                    (check (car (receive-result input)) => 'received)
                    (check (receive-result input) => '(eof #f))))))
             (with-input (compress (length-prefix (+ maximum-message-size-limit 1))) a receiver b limit
              (lambda (stream input)
                (let (result (receive-result input))
                  (check (car result) => 'failed)
                  ;; The hard-ceiling error failed the controller; skip reports Closed.
                  (check (io-closed-error? (cadr result)) => #t))
                (check (input-stream-reads stream) => 1)
                (check (ActorInput-closed? input) => #t)))))))
      (test-case "truncated prefix/payload, broken compression and failed drain are terminal"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (for-each
            (lambda (bytes)
              (with-input bytes a receiver b 256
               (lambda (stream input)
                 (let (result (receive-result input))
                   (check (car result) => 'failed)
                   (check (Error? (cadr result)) => #t))
                 (check (ActorInput-closed? input) => #t)
                 (check (input-stream-closes stream) => 1)
                 (check (input-stream-reader-closes stream) => 1))))
            [(compress #u8(0 0))
             (compress (append-u8vectors [(length-prefix 100) #u8(1 2)]))
             #u8(255 255 255 255)])
           ;; The announced oversized frame is truncated; return the drain cause,
           ;; not the preceding MessageSizeError and never a reusable rejection.
           (with-input (compress (append-u8vectors [(length-prefix 1024) #u8(1)])) a receiver b 256
            (lambda (stream input)
              (let (result (receive-result input))
                (check (car result) => 'failed)
                (check (premature-end-of-input-error? (cadr result)) => #t))
              (check (ActorInput-closed? input) => #t)))
           (with-input (compress #u8()) a receiver b 256
            (lambda (stream input)
              (set! (input-stream-failure-at stream) 1)
              (set! (input-stream-fail-close? stream) #t)
              (let (result (receive-result input))
                (check (car result) => 'failed)
                ;; Failed-controller skip supersedes the underlying read error,
                ;; and secondary abort failure must not replace that Closed.
                (check (io-closed-error? (cadr result)) => #t))
              (check (input-stream-reader-closes stream) => 1))))))
      (test-case "EOF cleanup failure is failed; explicit close releases once and keeps borrowed key/context"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (let (key (receiver.public-key a))
             (with-input (compress #u8()) a receiver b 256
              (lambda (stream input)
                (using ((input :- ActorInput) (messages input.messages : MessageReader))
                  (let* ((view (messages.reader))
                         (inflater (interface-instance-object input.inflater))
                         (native (slot-ref inflater 'zstream)))
                    (set! (input-stream-fail-close? stream) #t)
                    (check (receive-result input) => '(failed abort-failure))
                    (check (foreign-released? native) => #t)
                    (check (slot-ref inflater 'buffer) => #f)
                    (check (input-stream-closes stream) => 1)
                    (check (input-stream-reader-closes stream) => 1)
                    (actor-input-close! input)
                    (check (input-stream-closes stream) => 1)
                    (check-exception (BufferedReader-read-u8 view) io-closed-error?)
                    (check-exception (actor-input-receive! input) io-closed-error?)))))
             (with-input (compress #u8()) a receiver b 256
              (lambda (stream input)
                (actor-input-close! input)
                (actor-input-close! input)
                (check (input-stream-closes stream) => 1)
                (check (input-stream-reader-closes stream) => 1)))
             (check (eq? key (receiver.public-key a)) => #t)
             (using (key : PubKey) (check (foreign-released? key.key) => #f))
             (check (receiver.normalize-did b) => b)))))
      (test-case "constructor failures cover before and after inflater ownership"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (using (stream (new-input-stream #u8() a) :- input-stream)
             (unwind-protect
               (parameterize ((test-key-hook (lambda (_) (raise 'key-failure))))
                 (check (with-catch identity
                          (lambda () (open-actor-input stream 256 receiver b))) => 'key-failure)
                 (check stream.closes => 1)
                 (check stream.reader-closes => 0))
               (stream.source.close)))
           (using (stream (new-input-stream #u8() a) :- input-stream)
             (let ((inflater #f) (native #f))
               (unwind-protect
                 (begin
                   (set! stream.fail-close? #t)
                   (parameterize
                       ((test-reader-hook
                         (lambda (reader)
                           (set! inflater (interface-instance-object reader))
                           (set! native (slot-ref inflater 'zstream))
                           (raise 'message-construction-failure))))
                     (check (with-catch identity
                              (lambda () (open-actor-input stream 256 receiver b)))
                            => 'message-construction-failure))
                   (check stream.closes => 1)
                   (check stream.reader-closes => 1)
                   (check (foreign-released? native) => #t)
                   (check (slot-ref inflater 'buffer) => #f))
                 (stream.source.close)))))))
      (test-case "cooperative external abort unblocks header and oversize drain without freeing active wrappers"
        (with-input-contexts
         (lambda ((sender : CapabilityContext) (receiver : CapabilityContext) a b c now expiry)
           (for-each
            (lambda (gate-at)
              (with-input (if (= gate-at 1) #u8() (unfinished-prefix 1024)) a receiver b 256
               (lambda (stream input)
                 (using ((stream :- input-stream) (input :- ActorInput))
                   (let* ((inflater (interface-instance-object input.inflater))
                          (native (slot-ref inflater 'zstream)))
                     (set! stream.gate-at gate-at)
                     (let (worker (spawn-thread (lambda () (receive-result input))))
                       (unwind-protect
                         (begin
                           (check (channel-get stream.entered 5 'timeout) => #t)
                           (check (foreign-released? native) => #f)
                           (check stream.reader-closes => 0)
                           (fixture-abort stream)
                           (let (result (thread-join! worker 6 'timeout))
                             (check (pair? result) => #t)
                             (when (pair? result)
                               (check (car result) => 'failed)
                               (check (io-closed-error? (cadr result)) => #t)))
                           (check (foreign-released? native) => #t)
                           ;; One external call, one component retirement call.
                           (check stream.closes => 2)
                           (check stream.reader-closes => 1)
                           (actor-input-close! input)
                           (check stream.closes => 2)
                           (check stream.reader-closes => 1))
                         (unless stream.dead? (fixture-abort stream))
                         (thread-join! worker 6 'timeout))))))))
            '(1 2)))))
      ))
  ))
