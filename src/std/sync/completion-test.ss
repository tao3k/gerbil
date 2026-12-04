;;; -*- Gerbil -*-
;;; © vyzo
;;; :std/misc/completion test

(import :std/test
        :std/error
        :std/iter
        :std/sync/atomic
        ./completion)
(export completion-test)

(def completion-test
  (test-suite "test :std/misc/completion"
    (test-case "test completion wait"
      (def c (make-completion))
      (def thr (spawn completion-post! c 'done))
      (check (completion-wait! c) => 'done))
    (test-case "test completion error"
      (def c (make-completion 'error-test))
      (def thr (spawn completion-error! c 'fail))
      (check-exception (completion-wait! c) (cut eq? <> 'fail)))
    (test-case "SMP all-core racing completion-post!/error! & multi-round reset"
      (def n (max 4 (##current-vm-processor-count)))
      (def c (make-completion 'smp-race))
      (for (round (in-range 25))
        (let* ((waiters
                (for/collect (_ (in-range n))
                  (spawn (lambda ()
                           (with-catch
                            (lambda (e) (cons 'err e))
                            (lambda () (cons 'val (completion-wait! c))))))))
               (posters
                (for/collect (i (in-range n))
                  (let ((id i))
                    (spawn (lambda ()
                             (with-catch
                              (lambda (e)
                                (if (ContextError? e) 'lost (raise e)))
                              (lambda ()
                                (if (fx= (fxand id 1) 0)
                                  (completion-post! c (cons round id))
                                  (completion-error! c (cons 'boom id)))
                                'won))))))))
          (let* ((p-res (map thread-join! posters))
                 (wins (length (filter (lambda (x) (eq? x 'won)) p-res)))
                 (losses (length (filter (lambda (x) (eq? x 'lost)) p-res))))
            ;; Exactly ONE racing poster wins; all other n-1 posters receive ContextError!
            (check wins => 1)
            (check losses => (fx- n 1)))
          (let* ((res (map thread-join! waiters))
                 (first (car res)))
            ;; Every waiter MUST observe the exact same winning outcome (single-winner release/acquire!)
            (for-each (lambda (r) (check r => first)) res))
          (check (completion-ready? c) => #t)
          (completion-reset! c)
          (check (completion-ready? c) => #f))))

    (test-case "Lock-free try-post!/try-error!, timeout wait, abandon ABA safety & termination cleanup"
      ;; 1. Uncontended lock-free try-post! & try-error! (zero mutex)
      (def c1 (make-completion 'try-post))
      (check (completion-try-post! c1 42) => #t)
      (check (completion-try-post! c1 99) => #f)
      (check (completion-try-error! c1 'err) => #f)
      (check (completion-ready? c1) => #t)
      (check (completion-wait! c1) => 42)
      (check (completion-wait! c1 0.01) => 42)
      (%completion-fast-reset! c1)
      (check (completion-ready? c1) => #f)
      (check (completion-try-error! c1 'boom) => #t)
      (check-exception (completion-wait! c1) (cut eq? <> 'boom))

      ;; 2. Relative and absolute time timeouts
      (def c2 (make-completion 'timeout-test))
      (check-exception (completion-wait! c2 0) Timeout?)
      (check-exception (completion-wait! c2 0.02) Timeout?)
      (check-exception (completion-wait! c2 (seconds->time (+ (##current-time-point) 0.02))) Timeout?)
      ;; Must still resolve cleanly after timed-out waiters exit
      (check (completion-try-post! c2 'late-ok) => #t)
      (check (completion-wait! c2 1.0) => 'late-ok)

      ;; 3. All-core race between completion-try-abandon! and completion-try-post! (exact-1-winner)
      (def n (max 4 (##current-vm-processor-count)))
      (for (r (in-range 30))
        (let ((c (make-completion 'abandon-race))
              (abandoned (make-atomic-fxbox 0))
              (posted (make-atomic-fxbox 0)))
          (let ((ts
                 (for/collect (i (in-range n))
                   (let ((id i))
                     (spawn (lambda ()
                              (if (fx= (fxand id 1) 0)
                                (when (completion-try-abandon! c)
                                  (atomic-fxbox-fetch-add! abandoned 1 (memory-order relaxed)))
                                (when (completion-try-post! c id)
                                  (atomic-fxbox-fetch-add! posted 1 (memory-order relaxed))))))))))
            (for-each thread-join! ts)
            (let ((a (atomic-fxbox-ref abandoned (memory-order acquire)))
                  (p (atomic-fxbox-ref posted (memory-order acquire))))
              ;; Exactly ONE operation wins (either 1 abandon OR 1 post, never both!)
              (check (fx+ a p) => 1)
              (if (fx= a 1)
                (begin
                  (check (completion-ready? c) => #f)
                  (check (completion-try-post! c 'too-late) => #f)
                  (check-exception (completion-wait! c) ContextError?))
                (check (fixnum? (completion-wait! c)) => #t))))))

      ;; 4. Waiter terminated mid-wait must decrement Dekker waiters cleanly without leaking
      (def c3 (make-completion 'term-wait))
      (let ((wt (spawn (lambda () (completion-wait! c3)))))
        (thread-sleep! 0.01)
        (thread-terminate! wt)
        (ignore-errors (thread-join! wt))
        (check (completion-try-post! c3 'after-term) => #t)
        (check (completion-wait! c3) => 'after-term)))

    (test-case "Property: abandon wakes parked waiters & async-abort waiter conservation"
      ;; Dynamic sizing from active VM processors (`-:pN`), falling back to official
      ;; `GERBIL_BUILD_CORES` on a single-VP VM, with a 4-core CI floor and 2x oversubscription.
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (pcount (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nwait (fx* pcount 2)))
        ;; 1. completion-try-abandon! MUST wake all parked infinite waiters immediately (Bug 2A)
        (for (_ (in-range 10))
          (let* ((c (make-completion 'abandon-wake))
                 (waiters
                  (for/collect (_ (in-range nwait))
                    (spawn (lambda ()
                             (with-catch
                              (lambda (e) (if (ContextError? e) 'abandoned e))
                              (lambda () (completion-wait! c) 'unexpected)))))))
            (thread-sleep! 0.005)
            (check (completion-try-abandon! c) => #t)
            (for-each (lambda (t) (check (thread-join! t 5.0 'hung) => 'abandoned))
                      waiters)
            (check (using (c :- Completion) c.waiters) => 0)))
        ;; 2. Async-aborting waiters inside %completion-wait-deadline! & completion-wait!
        ;; must NEVER leak Completion.waiters (Bug 2B/2C)
        (let* ((c (make-completion 'abort-conservation))
               (dl (+ (##current-time-point) 10.0))
               (waiters
                (for/collect (i (in-range nwait))
                  (let ((use-dl? (fx= (fxand i 1) 0)))
                    (spawn (lambda ()
                             (with-catch (lambda (_) 'aborted)
                               (lambda ()
                                 (if use-dl?
                                   (%completion-wait-deadline! c dl 'timeout)
                                   (completion-wait! c))))))))))
          (thread-sleep! 0.005)
          (for-each (lambda (t) (ignore-errors (##thread-intr! t #t (lambda () (raise 'aborted)))))
                    waiters)
          (for-each (lambda (t) (check (thread-join! t 5.0 'hung) => 'aborted))
                    waiters)
          (check (using (c :- Completion) c.waiters) => 0)
          (check (completion-try-post! c 'clean-after-abort) => #t)
          (check (completion-wait! c) => 'clean-after-abort)
          (%completion-fast-reset! c)
          (check (completion-ready? c) => #f))))

    (test-case "M21: concurrent completion-reset! vs completion-try-post! preserves value & avoids state=1 livelock"
      (let* ((rounds 200))
        (for (r (in-range rounds))
          (let* ((c (make-completion 'm21-reset-race))
                 (posted-val (cons 'ok r))
                 (t-reset (spawn (lambda () (completion-reset! c))))
                 (t-post  (spawn (lambda () (completion-try-post! c posted-val)))))
            (thread-join! t-reset 5.0)
            (let ((won? (thread-join! t-post 5.0)))
              (when (and won? (completion-ready? c))
                (let ((v (completion-wait! c)))
                  (check (eq? v posted-val) => #t)))))))
      ;; Async-interrupt storm during completion-try-post! must never leave state==1 livelock
      (for (r (in-range 50))
        (let* ((c (make-completion 'm21-intr-post))
               (p (spawn (lambda ()
                           (with-catch (lambda (_) 'aborted)
                             (lambda () (completion-try-post! c r)))))))
          (ignore-errors (##thread-intr! p #t (lambda () (raise 'aborted))))
          (ignore-errors (thread-join! p 5.0))
          ;; Must be either PENDING (0) or POSTED (2), NEVER permanently stuck at CLAIMED (1)
          (let ((st (using (c :- Completion) c.state)))
            (check (or (fx= st 0) (fx= st 2)) => #t))
          (completion-try-post! c 'fallback)
          (let ((v (completion-wait! c)))
            (check (or (eqv? v r) (eq? v 'fallback)) => #t)))))
    (test-case "M27: concurrent completion-try-post! never drops on transient CLAIMED"
      (for (r (in-range 100))
        (let* ((c (make-completion 'm27-race))
               (wins (vector 0))
               (mx (make-mutex 'm27-wins))
               (threads
                (map (lambda (i)
                       (spawn (lambda ()
                                (when (completion-try-post! c i)
                                  (with-lock mx (lambda () (vector-set! wins 0 (fx+ (vector-ref wins 0) 1))))))))
                     '(0 1 2 3))))
          (for-each (lambda (t) (thread-join! t 5.0)) threads)
          (check (vector-ref wins 0) => 1)
          (check (fixnum? (completion-wait! c)) => #t))))))
