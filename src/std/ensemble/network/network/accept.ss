;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Listener lifecycle thread and ListenerMonitor adapter for EnsembleNetwork
(import :std/interface
        :std/io
        :std/net/address
        :std/sync/mutex-guard
        :std/time/time
        (only-in ../auth
                 operation-deadline)
        ../interface
        ../listener
        ../thread
        ./owner
        ./types
        ./setup)
(export #t)

(def (network-listener-thread (self : EnsembleNetwork)
                              (job  : NetworkJob)
                              (addr : Address))
  => :void
  (try
    (using (listener (make-listener self.acceptor addr) :- Listener)
      (unwind-protect
        (begin
          (do-with-lock self.mutex
            ;; Track even a late construction so shutdown owns its join.
            (set! job.listener listener)
            (network-check-open! self)
            (set! job.status 'ready)
            (%cv-broadcast! self.cv))
          (network-thread-join! listener.worker))
        (begin
          (listener-close! listener)
          (network-thread-join! listener.worker))))
    (catch (e)
      (let (published?
            (do-with-lock self.mutex
              (let (published? (eq? job.status 'ready))
                (set! job.error e)
                (set! job.status 'failed)
                (%cv-broadcast! self.cv)
                published?)))
        ;; Construction failure belongs to listen!'s caller. A later listener
        ;; cleanup failure must also reach the supervisor's blocking close result.
        (when published? (raise e))))))

;; Accept transfers a raw socket only after reserving capacity and publishing its
;; worker. TLS and the entire handshake consume the deadline captured here.
(def (network-accept! (self     : EnsembleNetwork)
                      (listener : Listener)
                      (socket   : StreamSocket))
  => :boolean
  (let* ((start (current-time-seconds))
         (deadline (operation-deadline start self.config.handshake-timeout)))
    (do-with-lock self.mutex
      (and (not self.closed?)
           (let (reservation (network-reserve! self.owner #f deadline))
             (and reservation
                  (try
                    (let* ((job (NetworkJob))
                           (setup (NetworkSetup network: self job: job reservation: reservation)))
                      (network-attach! self.owner reservation socket)
                      (network-start-job! self job
                        (lambda () (network-incoming-thread setup socket start deadline)))
                      #t)
                    (catch (e)
                      (network-retire! self.owner reservation)
                      (raise e)))))))))

(def (network-listener-closed! (self     : EnsembleNetwork)
                               (listener : Listener))
  => :void
  (do-with-lock self.mutex
    (%cv-broadcast! self.cv)))

(implement ListenerMonitor EnsembleNetwork
  (accept! __network-accept!)
  (closed! __network-listener-closed!))
