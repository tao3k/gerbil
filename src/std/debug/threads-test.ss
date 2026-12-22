;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/sync/completion
        :std/sync/threads
        ./threads)
(export threads-test)

(def threads-test
  (test-suite "thread diagnostics"
    (test-case "inspection preserves messages and the selective receive cursor"
      (def worker
        (spawn-thread
         (lambda ()
           (let (self (current-thread))
             (thread-send self 'first)
             (thread-send self 'second)
             (let* ((first (thread-mailbox-next))
                    (count (thread-queue-length self))
                    (empty? (thread-queue-empty? self))
                    (second (thread-mailbox-next 0 #f)))
               (thread-mailbox-rewind)
               (let* ((a (thread-receive 0 #f))
                      (b (thread-receive 0 #f)))
                 [first count empty? second a b (thread-queue-empty? self)]))))))
      (check (thread-join!/error worker) => '(first 2 #f second first second #t)))

    (test-case "group traversal, filtering and stack capture"
      (let* ((parent (make-detached-thread-group 'parent))
             (child (make-thread-group 'child parent))
             (ready (make-completion))
             (worker (spawn-thread
                      (lambda ()
                        (completion-post! ready #t)
                        (+ 1 (thread-receive)))
                      'trace-worker child)))
        (try
         (completion-wait! ready)
         (check (call-with-output-string "" (cut dump-thread-group! parent <>)) => "")
         (check (call-with-output-string "" (cut dump-thread-group!* parent <> false)) => "")
         (check (call-with-output-string "" (cut dump-all-threads! <> (cut eq? <> worker))) => "")
         (let (out (call-with-output-string "" (cut dump-thread-group!* parent <>)))
           (check (string-contains out "trace-worker") ? integer?)
           (check (string-contains out " (0)") ? integer?))
         (let (trace (call-with-output-string "" (cut dump-thread-stack-trace! worker <>)))
           (check (positive? (string-length trace)) => #t))
         (thread-send worker 41)
         (check (thread-join!/error worker) => 42)
         (check (call-with-output-string "" (cut dump-thread-stack-trace! worker <>))
                => "thread inactive\n")
         (finally (thread-group-kill! parent)))))

    (test-case "queue filter selects a worker with pending mail"
      (let* ((gate (make-completion))
             (worker (spawn-thread
                      (lambda ()
                        (completion-wait! gate)
                        (thread-receive 0 #f))
                      'queued-worker (thread-thread-group ##primordial-thread))))
        (try
         (check (thread-queue-empty? worker) => #t)
         (check (thread-queue-length worker) => 0)
         (check (string-contains (call-with-output-string "" dump-all-threads/queue!)
                                 "queued-worker") => #f)
         (thread-send worker 'pending)
         (check (string-contains (call-with-output-string "" dump-all-threads/queue!)
                                 "queued-worker") ? integer?)
         (finally
          (completion-post! gate #t)
          (check (thread-join!/error worker) => 'pending)))))

    (test-case "the calling thread is omitted from dumps but can request a trace"
      (let (self (current-thread))
        (check (call-with-output-string "" (cut dump-thread! self <>)) => "")
        (check (positive? (string-length
                           (call-with-output-string "" (cut dump-thread-stack-trace! self <>))))
               => #t)))))
