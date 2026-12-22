;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Private, synchronous publication on one dedicated actor stream
(import :std/actor/message
        :std/crypto/pkey
        :std/encoding/zlib
        :std/error
        :std/io
        :std/time/time
        :std/time/timeout
        ../network/interface
        ./codec
        ./util)
(export ActorOutput
        open-actor-output
        actor-output-close!
        actor-output-send!)

(defstruct ActorOutput
  ((stream   :- Stream)
   (messages :? MessageWriter)
   (deflater :? DeflateWriter)
   (timeout  :- :flonum)
   (closed?  :- :boolean))
  final: #t)

;; Abort before compressor finalization. IO methods cannot escape; retain the
;; first error and attempt each owner once.
(def (actor-output-close! (self : ActorOutput))
  => :void
  (unless self.closed?
    (set! self.closed? #t)
    (with-first-error (attempt failed? failure)
      (attempt (lambda () (self.stream.close)))
      (cond
       (self.messages
        (attempt (lambda () (self.messages.close))))
       (self.deflater
        (attempt (lambda () (self.deflater.close)))))
      (set! self.messages #f)
      (set! self.deflater #f)
      (when failed? (raise failure)))))

;; Ownership transfers on entry, even on validation/construction failure. The
;; deflater slot covers the interval before MessageWriter takes its ownership.
(def (open-actor-output (stream         : Stream)
                       (limit          : :fixnum)
                       (output-timeout : :real))
  => ActorOutput
  (let (self (ActorOutput stream #f #f (inexact output-timeout) #f))
    (using (self :- ActorOutput)
      (with-catch
       (lambda (exn)
         (ignore-errors (actor-output-close! self))
         (raise exn))
       (lambda ()
         (unless (positive-finite-real? output-timeout)
           (raise-bad-argument open-actor-output "positive finite duration" output-timeout))
         (set! self.deflater (DeflateWriter (open-deflate-writer (stream.writer))))
         (set! self.messages (open-message-writer self.deflater limit))
         self)))))

;; Return a status plus the original exception, never an exception-truthiness
;; sentinel. Serialization callbacks must not escape their continuation; failed
;; preparation discards pending bytes inside the encoder.
;; The timeout setter is also the Stream interface's live-state check.
(def (actor-output-send! (self     : ActorOutput)
                        (envelope : Envelope)
                        (key      : PrivKey))
  => (Values :symbol :t)
  (when self.closed?
    (raise-io-closed actor-output-send! "actor output is retired"))
  (using ((messages self.messages : MessageWriter)
          (deflater self.deflater : DeflateWriter))
    (let ((phase 'prepare)
          (now (##current-time-point)))
      (with-catch
       (lambda (exn)
         (cond
          ((eq? phase 'publish)
           (ignore-errors (actor-output-close! self))
           (values 'uncertain exn))
          (else
           (when (or (not (eq? phase 'prepare)) (io-closed-error? exn))
             (ignore-errors (actor-output-close! self)))
           (values 'failed exn))))
       (lambda ()
         (if (<= envelope.expire now)
           (values 'expired #f)
           (begin
             (encode-envelope-frame! messages envelope key (exact (floor now)))
             (set! phase 'ready)
             (let (now (##current-time-point))
               (if (<= envelope.expire now)
                 (begin (messages.discard) (values 'expired #f))
                 (begin
                   (self.stream.set-output-timeout!
                    (IOTimeout (InexactTime
                                (flmin (inexact envelope.expire) (fl+ now self.timeout)))))
                   ;; No potentially failing work between this boundary and flush.
                   (set! phase 'publish)
                   (messages.flush)
                   (deflater.flush)
                   (values 'sent #f)))))))))))
