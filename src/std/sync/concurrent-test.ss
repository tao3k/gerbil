;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; :std/sync/concurrent test

(import :std/test
        :std/error
        :std/iter
        :std/sync/atomic
        :std/sync/threads
        ./concurrent)
(export concurrent-test)

(definstance IntStack (LFStackOf :fixnum))
(definstance IntQueue (LFQueueOf :fixnum))
(definstance IntDeque (WSDequeOf :fixnum))
(definstance SymIntTable (ConcurrentTableOf :symbol :fixnum))

(def concurrent-test
  (test-suite "test :std/sync/concurrent"
    (test-case "LFStack multi-producer multi-consumer exact conservation"
      (def st (make-lf-stack))
      (check (lf-stack? st) => #t)
      (check (lf-stack-empty? st) => #t)
      (check (lf-stack-try-pop! st 'empty) => 'empty)
      (def n-threads 4)
      (def per-thread 1000)
      (def total (fx* n-threads per-thread))
      (def producers
        (for/collect (t (in-range n-threads))
          (spawn-thread
           (lambda ()
             (let ((base (fx* t per-thread)))
               (for (i (in-range per-thread))
                 (lf-stack-push! st (fx+ base i))))))))
      (for-each thread-join!/error producers)
      (check (lf-stack-empty? st) => #f)
      (def seen (make-vector total 0))
      (def consumers
        (for/collect (_ (in-range n-threads))
          (spawn-thread
           (lambda ()
             (let loop ()
               (let ((v (lf-stack-try-pop! st 'empty)))
                 (unless (eq? v 'empty)
                   (vector-set! seen v (fx+ (vector-ref seen v) 1))
                   (loop))))))))
      (for-each thread-join!/error consumers)
      (check (lf-stack-empty? st) => #t)
      (let ((all-once? #t))
        (for (i (in-range total))
          (unless (fx= (vector-ref seen i) 1)
            (set! all-once? #f)))
        (check all-once? => #t)))

    (test-case "LFQueue FIFO, sentinel values (#f/#!eof/#!void), and MPMC conservation"
      (def q (make-lf-queue))
      (check (lf-queue? q) => #t)
      (check (lf-queue-empty? q) => #t)
      (check (lf-queue-try-dequeue! q 'empty) => 'empty)
      (lf-queue-enqueue! q #f)
      (lf-queue-enqueue! q #!eof)
      (lf-queue-enqueue! q (void))
      (check (lf-queue-try-dequeue! q 'empty) => #f)
      (check (lf-queue-try-dequeue! q 'empty) => #!eof)
      (check (lf-queue-try-dequeue! q 'empty) => (void))
      (check (lf-queue-empty? q) => #t)

      (def n-prod 4)
      (def n-cons 4)
      (def per-prod 1500)
      (def total (fx* n-prod per-prod))
      (def seen (make-vector total 0))
      (def popped (make-atomic-fxbox 0))
      (def producers
        (for/collect (p (in-range n-prod))
          (spawn-thread
           (lambda ()
             (let ((base (fx* p per-prod)))
               (for (i (in-range per-prod))
                 (lf-queue-enqueue! q (fx+ base i))))))))
      (def consumers
        (for/collect (_ (in-range n-cons))
          (spawn-thread
           (lambda ()
             (let loop ()
               (let ((v (lf-queue-try-dequeue! q 'empty)))
                 (cond
                  ((not (eq? v 'empty))
                   (vector-set! seen v (fx+ (vector-ref seen v) 1))
                   (atomic-fxbox+/fetch! popped 1 'relaxed)
                   (loop))
                  ((fx< (atomic-fxbox-ref popped 'acquire) total)
                   (thread-yield!)
                   (loop)))))))))
      (for-each thread-join!/error producers)
      (for-each thread-join!/error consumers)
      (check (lf-queue-empty? q) => #t)
      (let ((all-once? #t))
        (for (i (in-range total))
          (unless (fx= (vector-ref seen i) 1)
            (set! all-once? #f)))
        (check all-once? => #t)))

    (test-case "WSDeque dynamic growth and owner-pop vs multi-thief stealing"
      (def d (make-ws-deque 16))
      (check (ws-deque? d) => #t)
      (check (ws-deque-size d) => 0)
      (check (ws-deque-try-pop! d 'empty) => 'empty)
      (check (ws-deque-try-steal! d 'empty) => 'empty)

      (def n 2000)
      (def seen (make-vector n 0))
      (def remaining (make-atomic-fxbox n))
      (def thieves
        (for/collect (_ (in-range 4))
          (spawn-thread
           (lambda ()
             (let loop ()
               (let ((v (ws-deque-try-steal! d 'empty)))
                 (cond
                  ((not (eq? v 'empty))
                   (vector-set! seen v (fx+ (vector-ref seen v) 1))
                   (atomic-fxbox-/fetch! remaining 1 'release)
                   (loop))
                  ((fx> (atomic-fxbox-ref remaining 'acquire) 0)
                   (thread-yield!)
                   (loop)))))))))
      ;; Owner pushes n items (forcing multiple ring growths) and interleaves local pops.
      (for (i (in-range n))
        (ws-deque-push! d i)
        (when (fx= (fxand i 7) 0)
          (let ((v (ws-deque-try-pop! d 'empty)))
            (unless (eq? v 'empty)
              (vector-set! seen v (fx+ (vector-ref seen v) 1))
              (atomic-fxbox-/fetch! remaining 1 'release)))))
      (let drain ()
        (let ((v (ws-deque-try-pop! d 'empty)))
          (unless (eq? v 'empty)
            (vector-set! seen v (fx+ (vector-ref seen v) 1))
            (atomic-fxbox-/fetch! remaining 1 'release)
            (drain))))
      (for-each thread-join!/error thieves)
      (check (ws-deque-size d) => 0)
      (let ((all-once? #t))
        (for (i (in-range n))
          (unless (fx= (vector-ref seen i) 1)
            (set! all-once? #f)))
        (check all-once? => #t)))

    (test-case "ConcurrentTable wait-free reads and concurrent updates/deletes"
      (def tbl (make-concurrent-table 32))
      (check (concurrent-table? tbl) => #t)
      (check (concurrent-table-size tbl) => 0)
      (check (concurrent-table-ref tbl 'missing 'none) => 'none)

      (def workers
        (for/collect (w (in-range 4))
          (spawn-thread
           (lambda ()
             (for (k (in-range 200))
               (concurrent-table-update! tbl k (lambda (v) (fx+ v 1)) 0))))))
      (for-each thread-join!/error workers)
      (check (concurrent-table-size tbl) => 200)
      (let ((all-four? #t))
        (for (k (in-range 200))
          (unless (fx= (concurrent-table-ref tbl k 0) 4)
            (set! all-four? #f)))
        (check all-four? => #t))
      (check (length (concurrent-table->list tbl)) => 200)
      (for (k (in-range 100))
        (check (concurrent-table-delete! tbl k) => #t))
      (check (concurrent-table-delete! tbl 0) => #f)
      (check (concurrent-table-size tbl) => 100))

    (test-case "typed deftemplate containers enforce element contracts"
      (def st (IntStack))
      (lf-stack-push! st 10)
      (check-exception (lf-stack-push! st 'bad) contract-violation-error?)
      (check (lf-stack-try-pop! st 'empty) => 10)

      (def q (IntQueue))
      (lf-queue-enqueue! q 20)
      (check-exception (lf-queue-enqueue! q "bad") contract-violation-error?)
      (check (lf-queue-try-dequeue! q 'empty) => 20)

      (def d (IntDeque 16))
      (ws-deque-push! d 30)
      (check-exception (ws-deque-push! d 'bad) contract-violation-error?)
      (check (ws-deque-try-pop! d 'empty) => 30)

      (def tbl (SymIntTable 16))
      (concurrent-table-set! tbl 'k 42)
      (check-exception (concurrent-table-set! tbl "bad-key" 1) contract-violation-error?)
      (check-exception (concurrent-table-set! tbl 'k "bad-val") contract-violation-error?)
      (check (concurrent-table-ref tbl 'k 0) => 42))))
