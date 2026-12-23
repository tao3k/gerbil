;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Shared service request handling and worker lifecycle
(import :std/error
        :std/actor
        :std/sync/threads
        :std/sync/completion)
(export default-service-startup-timeout
        join-worker!
        join-workers!
        prune-workers!
        with-service-reply
        with-service-error
        request-source-host)

;; Cold-loading individual .o1 modules under Darwin dyld/AMFI takes longer than
;; on Linux when launching supervised service and replica subprocesses.
(def default-service-startup-timeout
  (cond-expand (darwin 60) (else 10)))

;; Join an owned worker without letting its failure take down the controller.
;; Accept the caller's logging macro so its logger, level, and message survive.
;; Worker failures are reported once here; successful return values are discarded.
(defrule (join-worker! worker log-error message fields ...)
  (begin
    (try
     (thread-join!/error worker)
     (catch (e)
       (log-error message fields ... exception: (exception->string e))))
    (void)))

;; The controller owns the list; joining does not remove entries until the
;; caller has finished its cleanup. No cancellation or extra worker queue.
(defrule (join-workers! workers log-error message fields ...)
  (for-each
   (lambda ((worker :- :thread))
     (join-worker! worker log-error message fields ...))
   workers))

;; Replace an owned list/slot with its live workers, reaping every dead worker.
(defrule (prune-workers! workers log-error message fields ...)
  (set! workers
    (filter
     (lambda ((worker :- :thread))
       (if (thread-dead? worker)
         (begin (join-worker! worker log-error message fields ...) #f)
         #t))
     workers)))

;; Convert an operation result/error to a reply once. Logging stays with the
;; service; a failed send must escape rather than trigger a second reply.
(defrule (with-service-reply request (e on-error ...) body ...)
  (let (envelope request)
    (send-reply!
     (try
      (!OK (begin body ...))
      (catch (e)
        on-error ...
        (!Error (exception->string e))))
     envelope)))

;; Startup failures complete readiness exceptionally; later failures must not
;; overwrite published readiness. Owned cleanup stays inside the protected body.
(defrule (with-service-error ready log-error message body ...)
  (try
   body ...
   (catch (e)
     (unless (completion-ready? ready)
       (completion-error! ready e))
     (log-error message exception: (exception->string e))
     (raise e))))

;; Resolve only the source of an already admitted request. Local actor peers and
;; empty-host Handles refer to local-host; remote Handles retain their host DID.
(def (request-source-host (request    : Envelope)
                          (local-host : :string))
  => :string
  (match request.source
    ((? Handle? source)
     (using (source :- Handle)
       (if (string-empty? source.host) local-host source.host)))
    ((? LocalActor?) local-host)))
