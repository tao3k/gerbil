;;; -*- Gerbil -*-
;;; © gerbil-mcp contributors
;;; Thread-group utilities — recursive inspection and deterministic shutdown.

(import (only-in :gerbil/runtime/thread spawn-thread)
        :std/error)
(export make-detached-thread-group
        thread-group->thread-list*
        thread-group-kill!
        thread-join!/error
        on-all-processors)

;; Start one worker per VM processor and return the threads in processor order.
;; Yield after pinning so each thunk runs on its designated processor.
(def (on-all-processors (thunk : :procedure))
  => :list
  (cond-expand
    (gerbil-smp
     (map (lambda (index)
            (spawn-thread
             (lambda ()
               (##thread-pin! (current-thread) (##processor index))
               (thread-yield!)
               (thunk))))
          (iota (##current-vm-processor-count))))
    (else [(spawn-thread thunk)])))

;; Join with the native timeout/timeout-value semantics, but propagate the
;; worker's original exception instead of its uncaught-exception wrapper.
;; A native join timeout becomes Timeout; explicit timeout values are unchanged.
;; Worker failures (even a worker-raised native timeout), termination, and caller
;; cancellation propagate unchanged. Classify before unwrapping worker failures.
(def (thread-join!/error (thread        : :thread)
                         (timeout       : :t := absent-obj)
                         (timeout-value : :t := absent-obj))
  => :t
  (with-catch
   (lambda (e)
     (cond
      ((uncaught-exception? e) (raise (uncaught-exception-reason e)))
      ((join-timeout-exception? e)
       (raise-timeout thread-join!/error "Thread join timed out" thread timeout))
      (else (raise e))))
   (lambda () (thread-join! thread timeout timeout-value))))

;; Make a thread group with no parent.
(def (make-detached-thread-group (name : :t := (void)))
  => :thread-group
  (make-thread-group name #f))

;; Return the threads in a group and all its descendant groups.
(def (thread-group->thread-list* (tgroup : :thread-group))
  => List
  (let loop ((groups [tgroup]) (threads []))
    (if (null? groups)
      threads
      (let (next (car groups))
        (loop (foldl cons
                     (cdr groups)
                     (thread-group->thread-group-list next))
              (foldl cons
                     threads
                     (thread-group->thread-list next)))))))

;; Terminate and join every active thread in a group hierarchy except the caller.
(def (thread-group-kill! (tgroup : :thread-group))
  => :void
  (def (active-thread? thread)
    (let (state (thread-state thread))
      (not (or (thread-state-uninitialized? state)
               (thread-state-initialized? state)
               (thread-state-normally-terminated? state)
               (thread-state-abnormally-terminated? state)))))

  (let (self (current-thread))
    (let loop ()
      (let (threads
            (foldl (lambda (thread result)
                     (if (or (eq? thread self)
                             (not (active-thread? thread)))
                       result
                       (cons thread result)))
                   []
                   (thread-group->thread-list* tgroup)))
        (unless (null? threads)
          (for-each (lambda (thread)
                      (ignore-errors (thread-terminate! thread)))
                    threads)
          (for-each (lambda (thread)
                      (ignore-errors (thread-join! thread)))
                    threads)
          (loop))))))
