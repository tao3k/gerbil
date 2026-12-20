;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Service ownership around Host one-shot stream handlers
(import :std/actor
        :std/error
        :std/interface
        :std/log
        :std/sync/completion
        :std/sync/threads
        :std/ensemble/svc/util
        :std/ensemble/host/interface)
(export #t)

(deflogger log name: "/ensemble/svc/proto/data")
(def proto:transfer/events "/svc/data/events/local")

(defclass service-transfer
  ((owner       :  LocalActor)
   (handler     :  StreamHandler)
   (name        :  :string)
   (operation   :~ (one-of upload download))
   (destination :? :string := #f)
   (protocol    :? :string := #f)
   (mutex       :  :mutex := (make-mutex 'service-transfer))
   (state       :~ (one-of pending active closing done) := 'pending)
   (stream      :? Stream := #f)
   (thread      :? :thread := #f)
   (done        :  Completion := (make-completion 'service-transfer)))
  final: #t)

(defclass !TransferDone
  ((transfer : service-transfer))
  final: #t)

(def (service-transfer-finish! (self : service-transfer))
  => :void
  (do-with-lock self.mutex (set! self.state 'done))
  (completion-post! self.done (void))
  (-> self.owner (!TransferDone transfer: self) proto:transfer/events))

(def (service-transfer-handle! (self   : service-transfer)
                          (stream : Stream))
  => :void
  (if (do-with-lock self.mutex
        (and (eq? self.state 'pending)
             (begin (set! self.state 'active)
                    (set! self.stream stream)
                    (set! self.thread (current-thread))
                    #t)))
    (try
     (log.debug "transfer started" operation: self.operation name: self.name)
     (self.handler.handle-stream! stream)
     (log.debug "transfer completed" operation: self.operation name: self.name)
     (catch (e)
       (log.warn "transfer failed" operation: self.operation name: self.name
                 exception: (exception->string e))
       (raise e))
     (finally (service-transfer-finish! self)))
    (stream.close)))

;; Either this callback owns pending cleanup, or the admitted handler owns it.
(def (service-transfer-remove! (self : service-transfer))
  => :void
  (when (do-with-lock self.mutex
          (and (eq? self.state 'pending)
               (begin (set! self.state 'closing) #t)))
    (unwind-protect!
      (begin
        (log.debug "unclaimed transfer retired" operation: self.operation name: self.name)
        (self.handler.on-remove))
      (service-transfer-finish! self))))

(def (service-transfer-expire! (self : service-transfer))
  => :void
  (when (do-with-lock self.mutex
          (and (eq? self.state 'pending)
               (begin (set! self.state 'closing) #t)))
    (unwind-protect!
      (begin
        (log.debug "transfer expired" operation: self.operation name: self.name)
        (self.handler.on-expire))
      (service-transfer-finish! self))))

(def (service-transfer-stop! (self    : service-transfer)
                        (control : NetworkControl))
  => :void
  (when self.protocol (control.remove-stream-handler! self.protocol))
  ;; Removal callbacks are asynchronous; claim pending cleanup here if necessary.
  (service-transfer-remove! self)
  (using (stream (do-with-lock self.mutex self.stream) :? Stream)
    (when stream (stream.close)))
  (completion-wait! self.done)
  (when self.thread
    (join-worker! self.thread log.debug "error joining transfer")))

(implement StreamHandler service-transfer
  (handle-stream! __service-transfer-handle!)
  (on-expire __service-transfer-expire!)
  (on-remove __service-transfer-remove!))
