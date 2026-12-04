;;; -*- Gerbil -*-
;;; © gerbil-mcp contributors
;;; Thread-group utility tests — detached groups and recursive shutdown.

(import :std/sync/threads
        :std/sync/mutex-guard
        :std/error
        :std/test)
(export threads-test)

(def threads-test
  (test-suite "test :std/sync/threads"
    (test-case "join returns worker values and propagates original exceptions"
      (let (value [1 2 3])
        (check (eq? (thread-join!/error (spawn (lambda () value))) value) => #t))
      (for-each
        (lambda (failure)
          (check-exception (thread-join!/error
                            (spawn-thread (lambda () (raise failure))))
                           (lambda (e) (eq? e failure))))
        [(Error "worker failed") 'worker-failed #f]))

    (test-case "join translates timeouts and permits subsequent joining"
      (let ((worker (spawn (lambda () (thread-receive))))
            (timeout-value [timeout:]))
        (unwind-protect
          (begin
            (check (eq? (thread-join!/error worker 0 timeout-value) timeout-value) => #t)
            (check (thread-join!/error worker (seconds->time 0) #f) => #f)
            (check-exception (thread-join!/error worker 0) Timeout?)
            (check-exception (thread-join!/error worker (seconds->time 0)) Timeout?)
            ;; A worker can itself raise a native join timeout. That is its original
            ;; failure, not a timeout of this caller's join, so retain its identity.
            (let (failure (with-catch identity (cut thread-join! worker 0)))
              (check failure ? join-timeout-exception?)
              (check-exception
               (thread-join!/error (spawn-thread (lambda () (raise failure))))
               (lambda (e) (eq? e failure))))
            (thread-send worker 'finished)
            (check (thread-join!/error worker #f) => 'finished))
          (begin
            (thread-terminate! worker)
            (ignore-errors (thread-join! worker))))))

    (test-case "join preserves terminated-thread exceptions"
      (let (worker (spawn (lambda () (thread-receive))))
        (thread-terminate! worker)
        (check-exception (thread-join!/error worker) terminated-thread-exception?)))

    (test-case "thread group parent may be false or a thread group"
      (let* ((detached (make-thread-group 'detached #f))
             (child (make-thread-group 'child detached)))
        (check (thread-group? detached) => #t)
        (check (thread-group-parent detached) => #f)
        (check (thread-group-parent child) => detached)))

    (test-case "detached recursive thread group"
      (let* ((parent (make-detached-thread-group 'parent))
             (child (make-thread-group 'child parent))
             (parent-thread
              (make-thread (lambda () (thread-sleep! 60))
                           'parent-thread parent))
             (child-thread
              (make-thread (lambda () (thread-sleep! 60))
                           'child-thread child)))
        (try
         (check (thread-group-parent parent) => #f)
         (thread-start! parent-thread)
         (thread-start! child-thread)
         (let (threads (thread-group->thread-list* parent))
           (check (and (memq parent-thread threads) #t) => #t)
           (check (and (memq child-thread threads) #t) => #t))
         (thread-group-kill! parent)
         (check (thread-state-abnormally-terminated?
                 (thread-state parent-thread))
                => #t)
         (check (thread-state-abnormally-terminated?
                 (thread-state child-thread))
                => #t)
         (finally
          (thread-group-kill! parent)))))

    (test-case "Pillar 2 owned-mutex async ##thread-intr! unwind and abandoned-mutex self-healing"
      ;; 1. Fire-and-forget async ##thread-intr! inside with-owned-mutex-wait unwinds
      ;;    through POLL-free %mx-unlock-if-owned! leaving mx cleanly unlocked (not-abandoned)
      (let ((mx (make-mutex 'pillar2-intr-unwind))
            (held? #f))
        (let ((doomed
               (spawn-thread
                (lambda ()
                  (with-owned-mutex-wait mx
                    (set! held? #t)
                    (let spin () (thread-sleep! 0.05) (spin)))))))
          (let wait-held ()
            (unless held? (thread-yield!) (wait-held)))
          (##thread-intr! doomed #t (lambda () (raise 'async-abort)))
          (with-catch void (lambda () (thread-join! doomed 5)))
          (check (mutex-state mx) => 'not-abandoned)
          (check (with-owned-mutex-wait mx 'clean-after-unwind) => 'clean-after-unwind)))

      ;; 2. Hard thread-terminate! while holding mx genuinely abandons it; both
      ;;    with-owned-mutex-wait and with-owned-mutex-timed self-heal transparently
      (for-each
       (lambda (timed?)
         (let ((mx (make-mutex 'pillar2-abandon-heal))
               (held? #f)
               (ran? #f))
           (let ((doomed
                  (spawn-thread
                   (lambda ()
                     (with-owned-mutex-wait mx
                       (set! held? #t)
                       (let spin () (thread-sleep! 0.05) (spin)))))))
             (let wait-held ()
               (unless held? (thread-yield!) (wait-held)))
             (thread-terminate! doomed)
             (with-catch void (lambda () (thread-join! doomed 5)))
             (check (mutex-state mx) => 'abandoned)
             (let ((res (if timed?
                          (with-owned-mutex-timed mx (seconds->time (+ (##current-time-point) 2.0))
                            (set! ran? #t)
                            'timed-healed)
                          (with-owned-mutex-wait mx
                            (set! ran? #t)
                            'healed))))
               (check res => (if timed? 'timed-healed 'healed))
               (check ran? => #t)
               (check (mutex-state mx) => 'not-abandoned)))))
       '(#f #t))

      ;; 3. SMP parked-waiter abort storm: mix async ##thread-intr! and hard
      ;;    thread-terminate! against waiters in %cv-wait-relock! while survivors complete
      (let ((mx (make-mutex 'pillar2-wait-abort))
            (cv (make-condition-variable 'pillar2-wait-abort-cv))
            (go? #f)
            (completed 0))
        (let ((intr-victims
               (map (lambda (_)
                      (spawn-thread
                       (lambda ()
                         (with-owned-mutex-wait mx
                           (let loop ()
                             (unless go?
                               (%cv-wait-relock! mx cv (seconds->time (+ (##current-time-point) 2.0)))
                               (loop)))))))
                    (iota 4)))
              (term-victims
               (map (lambda (_)
                      (spawn-thread
                       (lambda ()
                         (with-owned-mutex-wait mx
                           (let loop ()
                             (unless go?
                               (%cv-wait-relock! mx cv (seconds->time (+ (##current-time-point) 2.0)))
                               (loop)))))))
                    (iota 4)))
              (survivors
               (map (lambda (_)
                      (spawn-thread
                       (lambda ()
                         (with-owned-mutex-wait mx
                           (let loop ()
                             (unless go?
                               (%cv-wait-relock! mx cv (seconds->time (+ (##current-time-point) 5.0)))
                               (loop)))
                           (set! completed (fx+ completed 1))))))
                    (iota 4))))
          (thread-sleep! 0.02)
          (for-each (lambda (th)
                      (with-catch void (lambda () (##thread-intr! th #t (lambda () (raise 'aborted))))))
                    intr-victims)
          (for-each (lambda (th)
                      (with-catch void (lambda () (thread-terminate! th))))
                    term-victims)
          (for-each (lambda (th) (with-catch void (lambda () (thread-join! th 5))))
                    (append intr-victims term-victims))
          (with-owned-mutex-wait mx
            (set! go? #t)
            (%cv-broadcast! cv))
          (for-each (lambda (th) (thread-join!/error th 5)) survivors)
          (check completed => 4)
          (check (mutex-state mx) => 'not-abandoned))))))
