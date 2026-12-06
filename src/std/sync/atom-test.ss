;;; -*- Gerbil -*-
;;; :std/misc/atom test

(import :std/list/list
        :std/iter
        :std/test
        :std/sync/atomic
        :std/sync/barrier
        :std/sync/atom)
(export atom-test)

(def atom-test
  (test-suite  "test :std/misc/atom"
    (test-case "test concurrent swap!"
      (def a (atom 0))
      (def workers (for/collect (i (in-range 100)) (spawn atom-swap! a 1+)))
      (for-each thread-join! workers)
      (check-equal? (atom-deref a) 100))
    (test-case "simple changes"
      (def a (atom 3))
      (check-equal? (atom-swap! a (cut * 2 <>)) 6)
      (check-equal? (values->list (atom-swap-values! a (cut * 2 <>))) [6 12])
      (check-equal? (atom-increment! a) 13)
      (check-equal? (atom-increment! a 3) 16)
      (check-equal? (atom-reset! a 23) 23)
      (check-equal? (atom-reset-values! a 42) (values 23 42))
      (check-equal? (atom-compare-and-set! a 42 23) #t)
      (check-equal? (atom-deref a) 23)
      (check-equal? (atom-compare-and-set! a 42 24) #f)
      (check-equal? (atom-deref a) 23)
      (def transitions [])
      (atom-add-watch! a 'record-transitions
                       (lambda (_k _a old new) (push! [new old] transitions)))
      (check-equal? (atom-swap! a (cut + 2 <>)) 25)
      (check-equal? (atom-swap! a (cut + 2 <>)) 27)
      (atom-remove-watch! a 'record-transitions)
      (check-equal? (atom-swap! a (cut + 2 <>)) 29)
      (check-equal? transitions [[27 25][25 23]])
      (def my-counter (AtomicCounter))
      (check-equal? (increment-atomic-counter! my-counter) 0)
      (check-equal? (increment-atomic-counter! my-counter) 1)
      (check-equal? (increment-atomic-counter! my-counter 4) 2)
      (check-equal? (increment-atomic-counter! my-counter) 6)
      (check-equal? (increment-atomic-counter! my-counter -1) 7)
      (def other-counter (AtomicCounter 42))
      (check-equal? (increment-atomic-counter! other-counter 3) 42)
      (check-equal? (increment-atomic-counter! other-counter) 45)
      (check-equal? (increment-atomic-counter-by-1! other-counter) 46))

    (test-case "SMP all-core lock-free Atom CAS, swap!, increment!, watch transition, and AtomicCounter"
      (let* ((w (max 4 (##current-vm-processor-count)))
             (iters 2500)
             (a (atom 0))
             (cnt (AtomicCounter 0))
             (cas-wins (AtomicCounter 0)))
        ;; 1. All-core lock-free atom-increment! + atom-swap! + AtomicCounter conservation
        (let ((ts
               (for/collect (tid (in-range w))
                 (spawn
                  (lambda ()
                    (let lp ((i 0))
                      (when (fx< i iters)
                        (if (fx= (fxand i 1) 0)
                          (atom-increment! a 1)
                          (atom-swap! a (lambda (x) (fx+ x 1))))
                        (increment-atomic-counter-by-1! cnt)
                        (lp (fx+ i 1)))))))))
          (for-each thread-join! ts)
          (check-equal? (atom-deref a) (* w iters))
          (check-equal? (atomic-counter-ref cnt) (* w iters)))

        ;; 2. All-core racing compare-and-set! (strictly 1 winner per round across 500 rounds)
        (let ((race (atom 0)))
          (let ((ts
                 (for/collect (tid (in-range w))
                   (spawn
                    (lambda ()
                      (let lp ((r 0))
                        (when (fx< r 500)
                          (when (atom-compare-and-set! race r (fx+ r 1))
                            (increment-atomic-counter-by-1! cas-wins))
                          ;; Spin until someone advances round r
                          (let wait ()
                            (when (fx<= (atom-deref race) r)
                              (thread-yield!)
                              (wait)))
                          (lp (fx+ r 1)))))))))
            (for-each thread-join! ts)
            (check-equal? (atom-deref race) 500)
            (check-equal? (atomic-counter-ref cas-wins) 500)))

        ;; 3. Validator + watcher hot-attach/detach transitions under concurrency
        (let ((wa (atom 0))
              (watch-calls (AtomicCounter 0)))
          (atom-add-watch! wa 'w1 (lambda (_k _a _o _n) (increment-atomic-counter-by-1! watch-calls)))
          (atom-validator-set! wa (lambda (v) (and (fixnum? v) (fx>= v 0))))
          (check-exception (atom-reset! wa -1) true)
          (check-equal? (atom-deref wa) 0)
          (let ((ts
                 (for/collect (_ (in-range w))
                   (spawn
                    (lambda ()
                      (let lp ((i 0))
                        (when (fx< i 200)
                          (atom-increment! wa 1)
                          (lp (fx+ i 1)))))))))
            (for-each thread-join! ts)
            (check-equal? (atom-deref wa) (* w 200))
            (check-equal? (atomic-counter-ref watch-calls) (* w 200)))
          (atom-remove-watch! wa 'w1)
          (atom-validator-set! wa #f)
          ;; Back on lock-free fast path
          (check-equal? (values->list (atom-reset-values! wa 999)) [(* w 200) 999])
          (check-equal? (atom-deref wa) 999))

        ;; 4. Multi-arg swap! and concurrent lazy-sync initialization race
        (let ((ma (atom 10)))
          ;; Removing watch from fresh atom without sync is a clean no-op
          (atom-remove-watch! ma 'nonexistent)
          (check-equal? (atom-swap! ma + 1 2 3) 16)
          (check-equal? (atom-deref ma) 16))
        (let ((la (atom 0))
              (seen (AtomicCounter 0)))
          (let ((ts
                 (for/collect (tid (in-range w))
                   (spawn
                    (lambda ()
                      (if (fx< tid (fxquotient w 2))
                        (begin
                          (atom-add-watch! la tid (lambda (_k _a _o _n) (increment-atomic-counter-by-1! seen)))
                          (let lp ((i 0))
                            (when (fx< i 100)
                              (atom-swap! la + 1 0)
                              (lp (fx+ i 1))))
                          (atom-remove-watch! la tid))
                        (let lp ((i 0))
                          (when (fx< i 100)
                            (atom-increment! la 1)
                            (lp (fx+ i 1))))))))))
            (for-each thread-join! ts)
            (check-equal? (atom-deref la) (* w 100))
            (check-equal? (fx> (atomic-counter-ref seen) 0) #t))))

    (test-case "SMP Model 30 adversarial Atom promotion: zero validator/watcher bypass & re-entrant watch"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (w (max 4 (if (fx> vm-cores 1) vm-cores build-cores))))
        ;; 1. Concurrent atom-validator-set! racing invalid atom-reset!/atom-swap!/CAS storm
        ;;    Proves monotonic fast->managed CAS promotion prevents any validator bypass!
        (for (_ (in-range 60))
          (let* ((a (atom 0))
                 (validator-installed (make-atomic-fxbox 0))
                 (violations (make-atomic-fxbox 0))
                 (bar (make-barrier (+ w 2)))
                 (writers
                  (for/collect (tid (in-range w))
                    (spawn
                     (lambda ()
                       (barrier-post! bar)
                       (barrier-wait! bar)
                       (let lp ((k 0))
                         (when (fx< k 150)
                           (with-catch void
                             (lambda ()
                               (case (fxand (fx+ tid k) 3)
                                 ((0) (atom-reset! a -999))
                                 ((1) (atom-swap! a (lambda (_v) -777)))
                                 ((2) (atom-compare-and-set! a (atom-deref a) -555))
                                 (else (atom-swap! a (lambda (v) (if (and (fixnum? v) (fx>= v 0)) (fx+ v 1) 0)))))))
                           (when (fx= (atomic-fxbox-ref validator-installed (memory-order acquire)) 1)
                             (let ((v (atom-deref a)))
                               (unless (and (fixnum? v) (fx>= v 0))
                                 (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))))
                           (lp (fx+ k 1))))))))
                 (mgr
                  (spawn
                   (lambda ()
                     (barrier-post! bar)
                     (barrier-wait! bar)
                     ;; Normalize to valid value and atomically install validator
                     (let retry ()
                       (with-catch
                        (lambda (_)
                          (atom-reset! a 0)
                          (retry))
                        (lambda ()
                          (atom-reset! a 0)
                          (atom-validator-set! a (lambda (v) (and (fixnum? v) (fx>= v 0)))))))
                     (atomic-fxbox-set! validator-installed 1 (memory-order release))))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (thread-join! mgr)
            (for-each thread-join! writers)
            (check-equal? (atomic-fxbox-ref violations (memory-order acquire)) 0)
            (let ((final-v (atom-deref a)))
              (check-equal? (and (fixnum? final-v) (fx>= final-v 0)) #t))))

        ;; 2. Concurrent atom-add-watch! racing atom-reset!/swap!/CAS: zero missed watch after add-watch! returns
        (for (_ (in-range 40))
          (let* ((a (atom 0))
                 (observed (make-atomic-fxbox 0))
                 (bar (make-barrier (+ w 1)))
                 (noise-writers
                  (for/collect (tid (in-range (- w 1)))
                    (spawn
                     (lambda ()
                       (barrier-post! bar)
                       (barrier-wait! bar)
                       (let lp ((k 0))
                         (when (fx< k 100)
                           (if (fx= (fxand (fx+ tid k) 1) 0)
                             (atom-swap! a (lambda (x) (if (and (fixnum? x) (fx>= x 0)) (fx+ x 1) 1)))
                             (let ((cur (atom-deref a)))
                               (atom-compare-and-set! a cur (if (and (fixnum? cur) (fx>= cur 0)) (fx+ cur 1) 1))))
                           (lp (fx+ k 1))))))))
                 (watcher-driver
                  (spawn
                   (lambda ()
                     (barrier-post! bar)
                     (barrier-wait! bar)
                     (atom-add-watch! a 'must-see
                       (lambda (_k _a old new)
                         (when (eqv? new -42)
                           (atomic-fxbox-fetch-add! observed 1 (memory-order relaxed)))))
                     ;; Once atom-add-watch! has returned, every subsequent reset/swap must notify!
                     (let lp ((k 0))
                       (when (fx< k 30)
                         (atom-reset! a -42)
                         (atom-reset! a k)
                         (lp (fx+ k 1))))))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (thread-join! watcher-driver)
            (for-each thread-join! noise-writers)
            (check-equal? (atomic-fxbox-ref observed (memory-order acquire)) 30)))

        ;; 3. Re-entrant watcher calling atom-deref + atom-add-watch! + atom-remove-watch! (zero deadlock!)
        (let* ((a (atom 1))
               (calls (make-atomic-fxbox 0))
               (seen-val (make-atomic-fxbox 0)))
          (atom-add-watch! a 'reentrant
            (lambda (_k atom-ref _old new)
              (atomic-fxbox-fetch-add! calls 1 (memory-order relaxed))
              (atomic-fxbox-set! seen-val (atom-deref atom-ref) (memory-order release))
              (atom-add-watch! atom-ref 'nested (lambda (_k2 _a2 _o2 _n2) (void)))
              (atom-remove-watch! atom-ref 'nested)
              (atom-remove-watch! atom-ref 'reentrant)))
          (check-equal? (atom-swap! a (lambda (x) (fx+ x 41))) 42)
          (check-equal? (atomic-fxbox-ref calls (memory-order acquire)) 1)
          (check-equal? (atomic-fxbox-ref seen-val (memory-order acquire)) 42)
          ;; Subsequent swap does not re-fire removed watcher
          (check-equal? (atom-swap! a (lambda (x) (fx+ x 1))) 43)
          (check-equal? (atomic-fxbox-ref calls (memory-order acquire)) 1))))

    (test-case "M25: checked Atom contracts on mutators and initial/current validator checks"
      (check-exception (atom -1 validator: (lambda (v) (and (fixnum? v) (fx>= v 0)))) true)
      (let ((a (atom -5)))
        (check-exception (atom-validator-set! a (lambda (v) (and (fixnum? v) (fx>= v 0)))) true)
        (check-equal? (atom-deref a) -5))
      (check-exception (atom-reset! 'not-an-atom 1) ContractViolation?)
      (check-exception (atom-reset-values! 'not-an-atom 1) ContractViolation?)
      (check-exception (atom-swap! 'not-an-atom identity) ContractViolation?)
      (check-exception (atom-swap-values! 'not-an-atom identity) ContractViolation?)
      (check-exception (atom-compare-and-set! 'not-an-atom 0 1) ContractViolation?)
      (check-exception (atom-add-watch! 'not-an-atom 'k void) ContractViolation?)
      (check-exception (atom-remove-watch! 'not-an-atom 'k) ContractViolation?)
      (check-exception (atom-increment! 'not-an-atom 1) ContractViolation?)))

    (test-case "M28: managed Atom re-entrant swap!, cross-atom ABBA freedom & validator procedure check"
      (check-exception (atom 0 validator: 'not-a-proc) ContractViolation?)
      (let ((a (atom 0)))
        (check-exception (atom-validator-set! a 'not-a-proc) ContractViolation?))
      ;; Re-entrant swap! inside managed swap-values! must not deadlock or lose nested update.
      (let* ((a (atom 0 validator: fixnum?))
             (did-nested? #f))
        (let-values (((ov nv)
                      (atom-swap-values! a
                        (lambda (x)
                          (unless did-nested?
                            (set! did-nested? #t)
                            (atom-swap! a (lambda (y) (fx+ y 10))))
                          (fx+ x 1)))))
          (check-equal? ov 10)
          (check-equal? nv 11)
          (check-equal? (atom-deref a) 11)))
      ;; Cross-atom ABBA concurrent swaps on two managed atoms must never deadlock.
      (let ((a (atom 0 validator: fixnum?))
            (b (atom 0 validator: fixnum?)))
        (let ((t1 (spawn (lambda ()
                           (for (_ (in-range 100))
                             (atom-swap! a (lambda (x) (fx+ x (fxand (atom-deref b) 1) 1)))))))
              (t2 (spawn (lambda ()
                           (for (_ (in-range 100))
                             (atom-swap! b (lambda (y)
                                             (atom-swap! a (lambda (x) x))
                                             (fx+ y 1))))))))
          (check-equal? (thread-join! t1 5.0 'deadlock) (void))
          (check-equal? (thread-join! t2 5.0 'deadlock) (void))
          (check-equal? (atom-deref b) 100))))))
