;;; -*- Gerbil -*-
;;; © vyzo
;;; transient parallel workgroups
(import :std/error
        :std/iter
        ./channel)
(export WG? make-wg wg-add! wg-wait!)

(definstance WorkChannel (ChannelOf (Fn () :t)))

(defstruct WG
  ((workch : WorkChannel)
   workers)
  final: #t)

(def (make-wg cores)
  (let* ((ch (WorkChannel))
         (wg (WG ch #f))
         (threads (map (lambda (x) (spawn/name [worker x] worker wg)) (iota cores))))
    (set! wg.workers threads)
    wg))

(def (worker (wg :- WG))
  (let (ch wg.workch)
    (let loop ()
      (let (next (channel-get ch))
        (when (procedure? next)
          (next)
          (loop))))))

(def (wg-add! wg
              (thunk : (Fn () :t)))
  (if (WG? wg)
    (using (wg :- WG)
      (channel-put wg.workch thunk))
    (thunk)))

(def (wg-wait! wg)
  (if (WG? wg)
    (using (wg :- WG)
      (channel-close wg.workch)
      (for (worker wg.workers)
        (with-catch
          (lambda (e) (raise (if (uncaught-exception? e) (uncaught-exception-reason e) e)))
          (cut thread-join! worker))))
    (void)))
