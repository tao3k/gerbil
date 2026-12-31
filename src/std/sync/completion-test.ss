;;; -*- Gerbil -*-
;;; © vyzo
;;; :std/misc/completion test

(import :std/test
        :std/sync/threads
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
    (test-case "competing success and failure complete exactly once"
      (let* ((c (make-completion))
             (workers (map (lambda (i)
                             (spawn-thread
                              (lambda ()
                                (if (even? i)
                                  (completion-try-post! c 'value)
                                  (completion-try-error! c 'failure)))))
                           (iota 32)))
             (results (map thread-join!/error workers)))
        (check (length (filter identity results)) => 1)
        (check (try (completion-wait! c) (catch (e) e))
               ? (lambda (result) (and (memq result '(value failure)) #t)))
        (check (completion-try-post! c 'later) => #f)
        (check (completion-try-error! c 'later) => #f)))
    (test-case "packed-waiter direct gen post, parked wakeup, fast-reset ABA, and abandon"
      ;; 1. Fast-reset across 200 generations with concurrent direct publisher and stale-gen rejection.
      (let ((c (make-completion 'gen-test)))
        (let loop ((i 0))
          (when (< i 200)
            (let* ((gen (completion-generation c))
                   (pub (spawn-thread
                         (lambda ()
                           (when (zero? (modulo i 20))
                             ;; Force waiter past spin threshold into parked CV path.
                             (thread-sleep! 0.002))
                           (completion-try-post-gen! c i gen)))))
              (check (completion-wait-timeout! c 5 'timeout) => i)
              (check (thread-join!/error pub) => #t)
              (completion-fast-reset! c)
              ;; Stale generation must fail CAS cleanly after fast-reset.
              (check (completion-try-post-gen! c 'stale gen) => #f)
              (loop (+ i 1))))))
      ;; 2. Timeout while parked (PARKED=1) followed by completion-try-abandon! drops late reply.
      (let* ((c (make-completion 'abandon-parked))
             (gen (completion-generation c)))
        (check (completion-wait-timeout! c 0.01 'timed-out) => 'timed-out)
        (check (completion-try-abandon! c gen) => #t)
        (check (completion-try-post-gen! c 'late gen) => #f)))
    (test-case "completion-prepare-wait! external mx/cv waiter never misses lock-free post or error"
      (let loop ((i 0))
        (when (< i 200)
          (let* ((c (make-completion 'ext-wait))
                 (err? (odd? i))
                 (pub (spawn-thread
                       (lambda ()
                         (if err?
                           (completion-error! c i)
                           (completion-post! c i))))))
            (using (c :- Completion)
              (mutex-lock! c.mx)
              (let wait ()
                (if (completion-prepare-wait! c)
                  (let ((res (if err? c.exn c.val)))
                    (mutex-unlock! c.mx)
                    (check res => i))
                  (begin
                    (mutex-unlock! c.mx c.cv)
                    (mutex-lock! c.mx)
                    (wait)))))
            (thread-join!/error pub)
            (loop (+ i 1))))))

    (test-case "interrupted publisher still wakes parked waiter if terminal state committed"
      (let ((cancel-err [pub-cancel:]))
        (let loop ((i 0))
          (when (< i 100)
            (let* ((c (make-completion 'intr-pub))
                   (waiter (spawn-thread
                            (lambda ()
                              (completion-wait-timeout! c 2 'timeout))))
                   (pub (spawn-thread
                         (lambda ()
                           (completion-try-post! c i))))
                   (canceller (spawn-thread
                               (lambda ()
                                 (with-catch void
                                   (lambda ()
                                     (thread-interrupt! pub (lambda () (raise cancel-err)))))))))
              (with-catch void (lambda () (thread-join! canceller 2)))
              (with-catch void (lambda () (thread-join! pub 2)))
              ;; If pub committed before interrupt, waiter must wake without deadlock;
              ;; if pub was cancelled before commit, post fallback now.
              (unless (completion-ready? c)
                (completion-try-post! c i))
              (check (thread-join!/error waiter 2) => i)
              (loop (+ i 1)))))))))
