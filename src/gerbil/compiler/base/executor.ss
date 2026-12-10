;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Parallel SMP compile-executor DAG worker pool & job capture
prelude: "../../core"
package: gerbil/compiler/base
namespace: gxc

(import "../../expander"
        "context"
        "host"
        "admission"
        (only-in "../../runtime/thread" system-thread-group)
        (only-in "../../runtime/gambit"
                 macro-lock-mutex!
                 macro-unlock-mutex!
                 macro-lock-thread!
                 macro-unlock-thread!
                 macro-btq-owner
                 macro-btq-link!
                 macro-mutex-state-not-abandoned
                 macro-mutex-lock!
                 macro-mutex-unlock!
                 ##thread-abandoned-mutex-action!))
(export #t)

(def __available-cores (available-build-cores))
(defstruct compile-executor (submit close abort pending))
(defstruct compile-job-handle (owner completed? failed? dependents))
(defstruct compile-job-record (body name handle remaining failed? weight))
(def __compile-executor #f)
(def __compile-executor-mx (make-mutex 'compile-executor-lifecycle))
(def __compile-executor-cleanups [])

(def (register-compile-executor-cleanup! thunk)
  (with-lock __compile-executor-mx
    (lambda ()
      (set! __compile-executor-cleanups
            (cons thunk __compile-executor-cleanups)))))

;; Shared single-source owned-mutex & condvar helpers (stage0-bootstrap-safe in gxc namespace).
(include "../../runtime/smp-sync-impl.ss")

(def (open-compile-executor)
  (def mx (make-mutex 'compile-worker-pool))
  (def cv (make-condition-variable 'compile-worker-pool))
  (def front [])
  (def back [])
  (def closing? #f)
  (def active 0)
  (def first-error? #f)
  (def first-error #f)

  (def (broadcast!)
    (__runtime-cv-broadcast! cv))

  ;; Online LPT extraction: pop highest-weight job from ready list (O(1) head
  ;; pop when all queued weights are 0 so FIFO order is preserved for unweighted jobs).
  ;; When `max-mem-mb` is a fixnum, restrict candidates to jobs whose estimated memory
  ;; fits `<= max-mem-mb` (eliminating head-of-line memory blocking while strictly
  ;; preserving `inv_MemoryBudgetNeverBreached`). Returns `#f` if no ready job fits.
  (def (pop-heaviest-ready! (max-mem-mb #f))
    (let ((fits? (lambda (j)
                   (or (not max-mem-mb)
                       (fx<= (compile-job-est-mem-mb (compile-job-record-name j)
                                                     (compile-job-record-weight j))
                             max-mem-mb)))))
      (if (and (not max-mem-mb) (null? (cdr front)))
        (let ((head (car front)))
          (set! front [])
          head)
        (let loop ((rest front) (best #f) (best-w -1))
          (if (null? rest)
            (if (not best)
              #f
              (if (eq? best (car front))
                (begin
                  (set! front (cdr front))
                  best)
                (let rebuild ((xs front) (acc []))
                  (cond
                   ((null? xs) (set! front (reverse! acc)) best)
                   ((eq? (car xs) best)
                    (set! front (append (reverse! acc) (cdr xs)))
                    best)
                   (else (rebuild (cdr xs) (cons (car xs) acc)))))))
            (let* ((cand (car rest))
                   (cw (compile-job-record-weight cand)))
              (if (and (fits? cand) (or (not best) (fx> cw best-w)))
                (loop (cdr rest) cand cw)
                (loop (cdr rest) best best-w))))))))

  (def (submit! thunk name dependencies (weight 0))
    (unless (and (list? dependencies) (andmap compile-job-handle? dependencies))
      (error "Invalid compiler task dependencies" name))
    (set! dependencies
          (if (or (null? dependencies) (null? (cdr dependencies)))
            dependencies
            (let ((seen (make-hash-table-eq)))
              (let loop ((rest dependencies) (acc []))
                (match rest
                  ([dep . tl]
                   (if (hash-get seen dep)
                     (loop tl acc)
                     (begin
                       (hash-put! seen dep #t)
                       (loop tl (cons dep acc)))))
                  (else (reverse! acc)))))))
    (match (make-compile-job thunk name)
      ([body job-name]
       (let* ((handle (make-compile-job-handle mx #f #f []))
              (job (make-compile-job-record body job-name handle 0 #f (if (fixnum? weight) weight 0))))
         (with-lock mx
           (lambda ()
             (when (and closing? (not (memq (current-thread) workers)))
               (error "Compiler executor is closing" name))
             (for-each
              (lambda (dep)
                (unless (eq? (compile-job-handle-owner dep) mx)
                  (error "Compiler dependency belongs to a different executor" name)))
              dependencies)
             (let* ((waiting (filter (lambda (dep) (not (compile-job-handle-completed? dep)))
                                     dependencies))
                    (links (map (lambda (dep)
                                  (cons dep (cons job (compile-job-handle-dependents dep))))
                                waiting))
                    (queue (if (null? waiting) (cons job back) back)))
               (set! (compile-job-record-remaining job) (length waiting))
               (set! (compile-job-record-failed? job)
                     (ormap compile-job-handle-failed? dependencies))
               (for-each
                (lambda (entry)
                  (set! (compile-job-handle-dependents (car entry)) (cdr entry)))
                links)
               (set! back queue)
               (broadcast!))))
         handle))))

  ;; Async-interrupt-safe dequeue recording the claimed job into `job-box`
  ;; atomically alongside `active += 1` so the caller's `unwind-protect` never
  ;; leaks `active` or abandons `mx`.
  (def (next-job-into! job-box)
    (let loop ()
      (let* ((self (##current-thread))
             (state (##vector 0))
             (eh (##current-exception-handler))
             (res
              (##with-exception-handler
               (lambda (e)
                 (declare (not interrupts-enabled))
                 (__runtime-mx-unlock-if-held! mx self state)
                 (eh e))
               (lambda ()
                 (__runtime-mx-lock-into! mx self state)
                 (let wait ()
                   (cond
                    ((pair? back)
                     (let ()
                       (declare (not interrupts-enabled))
                       (set! front (append front (reverse! back)))
                       (set! back []))
                     (wait))
                    ((pair? front)
                     (let ()
                       (declare (not interrupts-enabled))
                       (let* ((job (pop-heaviest-ready!))
                              (pre-failed? (compile-job-record-failed? job)))
                         (set! active (fx1+ active))
                         (##vector-set! job-box 0 job)
                         (__runtime-mx-unlock-if-held! mx self state)
                         (cons job pre-failed?))))
                    ((and closing? (fxzero? active))
                     (__runtime-mx-unlock-if-held! mx self state)
                     #f)
                    (else
                     (let ()
                       (declare (not interrupts-enabled))
                       (##vector-set! state 0 3)
                       (__runtime-cv-wait! mx cv))
                     'retry)))))))
        (if (eq? res 'retry)
          (loop)
          res))))

  ;; Wait without popping until a ready job exists (`'ready`) or executor drains (`'done`).
  (def (wait-ready-or-closing?)
    (let loop ()
      (let* ((self (##current-thread))
             (state (##vector 0))
             (eh (##current-exception-handler))
             (res
              (##with-exception-handler
               (lambda (e)
                 (declare (not interrupts-enabled))
                 (__runtime-mx-unlock-if-held! mx self state)
                 (eh e))
               (lambda ()
                 (__runtime-mx-lock-into! mx self state)
                 (cond
                  ((or (pair? back) (pair? front))
                   (__runtime-mx-unlock-if-held! mx self state)
                   'ready)
                  ((and closing? (fxzero? active))
                   (__runtime-mx-unlock-if-held! mx self state)
                   'done)
                  (else
                   (let ()
                     (declare (not interrupts-enabled))
                     (##vector-set! state 0 3)
                     (__runtime-cv-wait! mx cv))
                   'retry))))))
        (if (eq? res 'retry)
          (loop)
          res))))

  ;; Non-blocking job claim for extra jobserver-gated workers (`index >= 1`):
  ;; returns `(cons job pre-failed?)`, `'empty`, or `#f` (closing and drained).
  (def (try-next-job-into! job-box (max-mem-mb #f))
    (let* ((self (##current-thread))
           (state (##vector 0))
           (eh (##current-exception-handler)))
      (##with-exception-handler
       (lambda (e)
         (declare (not interrupts-enabled))
         (__runtime-mx-unlock-if-held! mx self state)
         (eh e))
       (lambda ()
         (__runtime-mx-lock-into! mx self state)
         (when (pair? back)
           (set! front (append front (reverse! back)))
           (set! back []))
         (cond
          ((pair? front)
           (let ()
             (declare (not interrupts-enabled))
             (let ((job (pop-heaviest-ready! max-mem-mb)))
               (if (not job)
                 (begin
                   (__runtime-mx-unlock-if-held! mx self state)
                   'empty)
                 (let ((pre-failed? (compile-job-record-failed? job)))
                   (set! active (fx1+ active))
                   (##vector-set! job-box 0 job)
                   (__runtime-mx-unlock-if-held! mx self state)
                   (cons job pre-failed?))))))
          ((and closing? (fxzero? active))
           (__runtime-mx-unlock-if-held! mx self state)
           #f)
          (else
           (__runtime-mx-unlock-if-held! mx self state)
           'empty))))))

  ;; Uninterruptible exactly-once job completion keyed on `done-box`.
  ;; Call (broadcast!) inside the uninterruptible lock section so a
  ;; deferred interrupt exiting __runtime-mx-call-uninterruptible! cannot lose wakeup.
  (def (complete-once! job done-box success? value)
    (__runtime-mx-call-uninterruptible!
     mx
     (lambda ()
       (unless (##vector-ref done-box 0)
         (##vector-set! done-box 0 #t)
         (let* ((handle (compile-job-record-handle job))
                (dependents (compile-job-handle-dependents handle))
                (ready (filter (lambda (dep) (fx= (compile-job-record-remaining dep) 1))
                               dependents))
                (queue (append ready back)))
           (when (and (not success?) (not first-error?))
             (set! first-error? #t)
             (set! first-error value))
           (set! (compile-job-handle-completed? handle) #t)
           (set! (compile-job-handle-failed? handle) (not success?))
           (for-each
            (lambda (dep)
              (unless success? (set! (compile-job-record-failed? dep) #t))
              (set! (compile-job-record-remaining dep)
                    (fx1- (compile-job-record-remaining dep))))
            dependents)
           (set! (compile-job-handle-dependents handle) [])
           (set! back queue))
         (set! active (fx1- active))
         (broadcast!)))))

  (def (run-claimed-entry! entry done-box has-err-box err-box)
    (let ((job (car entry))
          (pre-failed? (cdr entry)))
      (with-catch
       (lambda (err)
         (##vector-set! has-err-box 0 #t)
         (##vector-set! err-box 0 err))
       (lambda ()
         (unless pre-failed?
           (with-verbose-mutex
            (displayln "... execute compile job " (compile-job-record-name job)))
           ((compile-job-record-body job)))))
      (complete-once! job done-box
                      (and (not pre-failed?) (not (##vector-ref has-err-box 0)))
                      (##vector-ref err-box 0))))

  ;; Peek estimated memory weights (MB) across ready jobs under `mx` without popping:
  ;; `peek-ready-mem-mb` returns the heaviest LPT job's estimate; `peek-min-ready-mem-mb`
  ;; returns the lightest ready job's estimate so tight memory budgets avoid head-of-line blocking.
  (def (peek-ready-mem-mb)
    (with-lock mx
      (lambda ()
        (let ((best #f) (best-w -1))
          (for-each
            (lambda (j)
              (let ((w (compile-job-record-weight j)))
                (when (or (not best) (fx> w best-w))
                  (set! best j)
                  (set! best-w w))))
            front)
          (for-each
            (lambda (j)
              (let ((w (compile-job-record-weight j)))
                (when (or (not best) (fx> w best-w))
                  (set! best j)
                  (set! best-w w))))
            back)
          (if best
            (compile-job-est-mem-mb (compile-job-record-name best) best-w)
            128)))))

  (def (peek-min-ready-mem-mb)
    (with-lock mx
      (lambda ()
        (let ((min-m #f))
          (let ((scan
                 (lambda (j)
                   (let ((m (compile-job-est-mem-mb (compile-job-record-name j)
                                                    (compile-job-record-weight j))))
                     (when (or (not min-m) (fx< m min-m))
                       (set! min-m m))))))
            (for-each scan front)
            (for-each scan back))
          (or min-m 128)))))

  ;; Every worker acquires a unified AIMD + memory-weighted + POSIX FIFO admission
  ;; reservation BEFORE claiming ready work and releases exact-once in `unwind-protect`.
  ;; When `__admission-active-slots == 0`, the first worker to arrive receives the
  ;; process's single implicit self-token (forward-progress floor, zero deadlock,
  ;; and strictly `<= 1` concurrency when the parent FIFO has 0 free tokens).
  (def (worker index)
    (let ((cap (max 1 (available-build-cores))))
      (let loop ()
        (let ((st (wait-ready-or-closing?)))
          (when (eq? st 'ready)
            (let* ((tok-max (admission-try-acquire! index cap (peek-ready-mem-mb)))
                   (mem-limit #f)
                   (admit-tok
                    (or tok-max
                        (let ((min-m (peek-min-ready-mem-mb)))
                          (let ((tok-min (admission-try-acquire! index cap min-m)))
                            (when tok-min
                              (set! mem-limit min-m))
                            tok-min)))))
              (if (not admit-tok)
                (begin
                  (thread-sleep! 0.015)
                  (loop))
                (let ((job-box (##vector #f))
                      (done-box (##vector #f))
                      (has-err-box (##vector #f))
                      (err-box (##vector #f)))
                  (let ((continue?
                         (unwind-protect
                           (let ((entry (try-next-job-into! job-box mem-limit)))
                             (cond
                              ((pair? entry)
                               (run-claimed-entry! entry done-box has-err-box err-box)
                               #t)
                              ((eq? entry 'empty)
                               #t)
                              (else #f)))
                           (begin
                             (let ((job (##vector-ref job-box 0)))
                               (when job
                                 (complete-once! job done-box #f
                                                 (if (##vector-ref has-err-box 0)
                                                   (##vector-ref err-box 0)
                                                   'compile-worker-aborted))))
                             (when admit-tok
                               (let ((t admit-tok))
                                 (set! admit-tok #f)
                                 (admission-release! t)))))))
                    (when continue?
                      (loop)))))))))))

  ;; Spawn compiler executor workers in the process `system-thread-group` so
  ;; lazy initialization from inside an ephemeral `:std/sync/nursery` or
  ;; `:std/actor/nursery` worker does not bind the shared pool to that nursery's
  ;; thread-group teardown.
  (def workers
    (let (tg (system-thread-group))
      (map (lambda (index) (make-thread (lambda () (worker index)) `(compile-worker ,index) tg))
           (iota (max 1 (available-build-cores))))))
  (for-each thread-start! workers)

  (def (close!)
    (__runtime-mx-call-uninterruptible!
     mx
     (lambda ()
       (set! closing? #t)
       (broadcast!)))
    (let ((join-has-err? #f)
          (join-err #f))
      (for-each
       (lambda (w)
         (with-catch
          (lambda (e)
            (unless join-has-err?
              (set! join-has-err? #t)
              (set! join-err e)))
          (cut join! w)))
       workers)
      (let-values (((err? err)
                    (with-lock mx (lambda () (values first-error? first-error)))))
        (cond
         (err? (raise err))
         (join-has-err? (raise join-err))))))

  (def (abort!)
    (__runtime-mx-call-uninterruptible!
     mx
     (lambda ()
       (set! closing? #t)
       (set! front [])
       (set! back [])))
    (broadcast!)
    (for-each
     (lambda (w)
       (with-catch void (cut join! w)))
     workers))

  (def (pending-count)
    (with-lock mx
      (lambda ()
        (fx+ (length front) (length back)))))

  (make-compile-executor submit! close! abort! pending-count))

(def (compile-executor-pending-count)
  (let (executor (with-lock __compile-executor-mx (lambda () __compile-executor)))
    (if executor
      ((compile-executor-pending executor))
      0)))

(def (current-or-open-compile-executor)
  (with-lock __compile-executor-mx
    (lambda ()
      (unless __compile-executor
        (set! __compile-executor (open-compile-executor)))
      __compile-executor)))

(def (add-compile-job! thunk (name (current-compile-context)) (dependencies []) (weight 0))
  (let (executor (current-or-open-compile-executor))
    ((compile-executor-submit executor) thunk name dependencies weight)))

(def (execute-pending-compile-jobs!)
  (let (executor (with-lock __compile-executor-mx (lambda () __compile-executor)))
    (when executor
      (unwind-protect
        ((compile-executor-close executor))
        (let (cleanups
              (with-lock __compile-executor-mx
                (lambda ()
                  (when (eq? __compile-executor executor)
                    (set! __compile-executor #f))
                  __compile-executor-cleanups)))
          (for-each (lambda (fn) (with-catch void fn)) cleanups))))))

(def (abort-pending-compile-jobs!)
  (let (executor (with-lock __compile-executor-mx (lambda () __compile-executor)))
    (when executor
      (unwind-protect
        ((compile-executor-abort executor))
        (let (cleanups
              (with-lock __compile-executor-mx
                (lambda ()
                  (when (eq? __compile-executor executor)
                    (set! __compile-executor #f))
                  __compile-executor-cleanups)))
          (for-each (lambda (fn) (with-catch void fn)) cleanups))))))

(def (make-compile-job thunk name)
  ;; Capture compiler parameters at submission time so pooled workers observe
  ;; the same dynamic environment as per-job threads did.
  (let ((dir (current-directory))
        (out-port (current-output-port))
        (err-port (current-error-port))
        (target (current-compilation-target))
        (output-dir (current-compile-output-dir))
        (invoke-gsc (current-compile-invoke-gsc))
        (fast-runtime (current-compile-fast-runtime))
        (gsc-options (current-compile-gsc-options))
        (keep-scm (current-compile-keep-scm))
        (verbose (current-compile-verbose))
        (optimize (current-compile-optimize))
        (debug (current-compile-debug))
        (generate-ssxi (current-compile-generate-ssxi))
        (static (current-compile-static))
        (timestamp (current-compile-timestamp))
        (decls (current-compile-decls))
        (context (current-compile-context-list #f))
        (parallel (current-compile-parallel))
        (bundle-libdir (current-compile-bundle-libdir))
        (canonical-obj? (current-compile-canonical-object?))
        (rt-prov-hook (current-rt-cutoff-provenance-hook)))
    [(lambda ()
       (parameterize ((current-directory dir)
                      (current-output-port out-port)
                      (current-error-port err-port)
                      (current-compilation-target target)
                      (current-compile-output-dir output-dir)
                      (current-compile-invoke-gsc invoke-gsc)
                      (current-compile-fast-runtime fast-runtime)
                      (current-compile-gsc-options gsc-options)
                      (current-compile-keep-scm keep-scm)
                      (current-compile-verbose verbose)
                      (current-compile-optimize optimize)
                      (current-compile-debug debug)
                      (current-compile-generate-ssxi generate-ssxi)
                      (current-compile-static static)
                      (current-compile-timestamp timestamp)
                      (current-compile-decls decls)
                      (current-compile-context context)
                      (current-compile-parallel parallel)
                      (current-compile-bundle-libdir bundle-libdir)
                      (current-compile-canonical-object? canonical-obj?)
                      (current-rt-cutoff-provenance-hook rt-prov-hook))
         (thunk)))
     name]))


(defrules go! ()
  ((_ expr)
   (spawn (lambda () expr))))

(def (join! thread)
  (with-catch
   (lambda (exn)
     (if (uncaught-exception? exn)
       (raise (uncaught-exception-reason exn))
       (raise exn)))
   (cut thread-join! thread)))
