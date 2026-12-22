;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Private synchronous input on a dedicated authenticated actor stream
(import :std/actor/message
        :std/crypto/pkey
        :std/encoding/zlib
        :std/error
        :std/io
        :std/time/time
        ../network/interface
        ../network/error
        ../ucan/interface
        (only-in ./base log.verbose)
        ./util
        ./auth
        ./codec)
(export ActorInput
        open-actor-input
        actor-input-close!
        actor-input-receive!)

(defstruct ActorInput
  ((stream   :- Stream)
   (messages :? MessageReader)
   (inflater :? Reader)
   (context  :- CapabilityContext)
   (host     :- :string)
   (peer     :? :string)
   (key      :? PubKey)
   (closed?  :- :boolean))
  final: #t)

;; Only owned IO is retired; the Connection, context and public key stay borrowed.
;; Retain the first failure while attempting all owned cleanup.
(def (actor-input-close! (self : ActorInput))
  => :void
  (unless self.closed?
    (set! self.closed? #t)
    (with-first-error (attempt failed? failure)
      (attempt (lambda () (self.stream.close)))
      (cond
       (self.messages (attempt (lambda () (self.messages.close))))
       (self.inflater (attempt (lambda () (self.inflater.close)))))
      (set! self.messages #f)
      (set! self.inflater #f)
      (when failed? (raise failure)))))

;; The internal caller and authenticated Connection supply normalized DIDs.
;; Capture peer identity from the Connection, never a decoded claim.
;; Context callbacks must not escape or reenter their calling continuation.
(def (open-actor-input (stream  : Stream)
                      (limit   : :fixnum)
                      (context : CapabilityContext)
                      (host    : :string))
  => ActorInput
  (let ((self (ActorInput stream #f #f context host #f #f #f))
        (ready? #f))
    (using (self :- ActorInput)
      (unwind-protect!
        (begin
          (using (connection (stream.connection) : Connection)
            (set! self.peer (connection.peer)))
          (set! self.key (context.public-key self.peer))
          (set! self.inflater (open-inflate-reader (stream.reader)))
          (set! self.messages (open-message-reader self.inflater limit))
          (set! ready? #t)
          self)
        (unless ready? (ignore-errors (actor-input-close! self)))))))

;; Retirement after a failure must not replace that failure with cleanup errors.
(def (actor-input-failed! (self : ActorInput)
                         (exn  : :t))
  => (Values :symbol :t)
  (ignore-errors (actor-input-close! self))
  (values 'failed exn))

;; Skip checks controller state itself. Any skip failure is terminal, including
;; Closed from an already-failed controller; it supersedes the decode exception.
(def (actor-input-decode-error! (self : ActorInput)
                               (exn  : :t))
  => (Values :symbol :t)
  (with-catch
   (lambda (skip-error) (actor-input-failed! self skip-error))
   (lambda () (self.messages.skip-message) (values 'rejected exn))))

;; One call handles one frame, including any bounded-storage rejection drain.
;; Unmarshal/untaint and context callbacks must be nonescaping. Aborting the
;; Stream externally never releases the active reader's buffers.
(def (actor-input-receive! (self : ActorInput))
  => (Values :symbol :t)
  (when self.closed?
    (raise-io-closed actor-input-receive! "actor input is retired"))
  (with-catch
   (lambda (exn) (actor-input-failed! self exn))
   (lambda ()
     (let-values (((status value)
                   (with-catch
                    (lambda (exn) (actor-input-decode-error! self exn))
                    (lambda ()
                      (values 'decoded (decode-envelope-frame self.messages self.key))))))
       (cond
        ((not (eq? status 'decoded)) (values status value))
        ((eof-object? value)
         ;; A cleanup failure here becomes failed, not clean EOF.
         (actor-input-close! self)
         (values 'eof #f))
        (else
         ;; Keep context failures separate from codec data errors.
         (with-catch
          (lambda (exn)
            (log.verbose "Actor envelope dropped"
              peer: self.peer
              reason: (if (AuthorizationFailure? exn) 'authorization 'context-failure)
              envelope: value exception: (exception->string exn))
            (if (AuthorizationFailure? exn)
              (values 'rejected exn)
              (actor-input-failed! self exn)))
          (lambda ()
            (using (envelope value : Envelope)
              (let (required (check-envelope-auth self.context self.host self.peer envelope))
                (when (<= envelope.expire (current-time-seconds))
                  (raise/context (AuthorizationFailure
                                  "envelope expired before return" irritants: [])))
                (if required
                  (begin
                    (log.verbose "Actor request needs authority" peer: self.peer protocol: envelope.protocol)
                    (values 'unauthorized envelope))
                  (values 'received envelope))))))))))))
