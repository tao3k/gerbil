;;; -*- Gerbil -*-
;;; © vyzo
;;; :std/misc/queue test

(import (only-in :std/error ContextError?)
        :std/struct/queue
        :std/iter
        :std/test)
(export queue-test)

(definstance SymbolQueue (QueueOf :symbol))

(def queue-test
  (test-suite "test :std/misc/queue"
    (test-case "a named instance checks elements at entry and inherits iteration"
      (let ((q (make-SymbolQueue))
            (any (make-Queue)))
        ;; Exercise the checked first-class entry as well as direct calls.
        (for-each (lambda (insert!)
                    (check-exception (insert! q 42) contract-violation-error?)
                    (check (queue-empty? q) => #t)
                    (insert! any 42))
                  [enqueue! enqueue-front!])
        (check-exception ((car [SymbolQueue-front-set!]) q [42]) contract-violation-error?)
        (check (queue->list any) => [42 42])
        (for-each (lambda (get)
                    (check-exception (get q) ContextError?)
                    (check (get q #f) => #f)
                    (check (eq? (get q absent-value) absent-value) => #t)
                    (check (get q 17) => 17))
                  [queue-peek dequeue!])
        (enqueue! q 'middle)
        (enqueue-front! q 'first)
        (enqueue! q 'last)
        (check (queue-length q) => 3)
        (check (queue-peek q) => 'first)
        (check (for/collect (x (in-queue q)) x) => '(first middle last))
        (check (for/collect (x q) x) => '(first middle last))
        (check (queue-empty? q) => #t)))

    (test-case "remove the first match or all matches in place"
      (let ((q (SymbolQueue)) (visited []))
        (for-each (cut enqueue! q <>) '(a b b c b))
        (check (queue-remove! q (lambda (item)
                                  (set! visited (cons item visited))
                                  (eq? item 'b))) => #t)
        (check (reverse visited) => '(a b))
        (check (queue->list q) => '(a b c b))
        (check (queue-remove! q (cut eq? <> 'x)) => #f)
        (check (queue-remove! q (cut eq? <> 'a)) => #t)
        (check (queue-remove-all! q (cut eq? <> 'b)) => 2)
        (enqueue! q 'c)
        (check (queue->list q) => '(c c))
        (check (queue-remove-all! q (cut eq? <> 'c)) => 2)
        (check (queue-length q) => 0)
        (check (queue-remove! q values) => #f)
        (check (queue-remove-all! q values) => 0)
        (enqueue! q 'last)
        (check (dequeue! q) => 'last)))

    (test-case "remove-all leaves the queue consistent if the predicate raises"
      (let (q (Queue))
        (for-each (cut enqueue! q <>) '(a b c))
        (check (with-catch identity
                 (lambda ()
                   (queue-remove-all! q (lambda (item)
                                          (if (eq? item 'b) (raise 'stop) #t)))))
               => 'stop)
        (check (queue-length q) => 2)
        (enqueue! q 'd)
        (check (queue->list q) => '(b c d))))

    (test-case "test queue ops"
      (def q (make-Queue))
      (check (queue-empty? q) => #t)
      (enqueue! q 1)
      (enqueue! q 2)
      (enqueue! q 3)
      (check (Queue-length q) => 3)
      (check (queue->list q) => '(1 2 3))
      (check (dequeue! q) => 1)
      (check (Queue-length q) => 2)
      (check (queue->list q) => '(2 3))
      (check (dequeue! q) => 2)
      (check (Queue-length q) => 1)
      (check (queue->list q) => '(3))
      (enqueue! q 4)
      (check (Queue-length q) => 2)
      (check (queue->list q) => '(3 4))
      (check (dequeue! q) => 3)
      (check (Queue-length q) => 1)
      (check (queue->list q) => '(4))
      (check (dequeue! q) => 4)
      (check (queue-empty? q) => #t)
      (check (Queue-length q) => 0)
      (check (queue->list q) => '()))

    (test-case "Iterable Queue"
      (def q (make-Queue))
      (enqueue! q 'a)
      (enqueue! q 'b)
      (enqueue! q 'c)
      ;; iterating over the queue itself is destructive
      (check (for/collect (x q) x) => '(a b c))
      (check (queue-empty? q) => #t)
      ;; in-queue traverses existing links without consuming the queue
      (enqueue! q 'a)
      (enqueue! q 'b)
      (enqueue! q 'c)
      (check (for/collect (x (in-queue q)) x) => '(a b c))
      ;; queue is intact after iteration
      (check (Queue-length q) => 3)
      (check (dequeue! q) => 'a)
      ;; Independent cursors do not change each other or the queue.
      (let ((first (in-queue q)) (second (in-queue q)))
        (check (Iterator-next! first) => 'b)
        (check (for/collect (x second) x) => '(b c))
        (check (Iterator-next! first) => 'c)
        (check (Iterator-next! first) => #!eof)
        (check (Iterator-next! first) => #!eof)
        (check (queue->list q) => '(b c)))
      (enqueue! q 'd)
      (check (for/collect (x (in-queue q)) x) => '(b c d))
      (check (Queue-length q) => 3)
      ;; empty queue
      (check (for/collect (x (in-queue (make-Queue))) x) => '()))))
