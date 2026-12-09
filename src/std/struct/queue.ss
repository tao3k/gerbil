;;; -*- Gerbil -*-
;;; © vyzo
;;; imperative queues
(import :std/error
        :std/interface
        :std/iter/interface
        :std/iter/iterators)
(export Queue Queue?
        make-Queue
        Queue-length
        queue-empty?
        non-empty-queue?
        enqueue!
        enqueue-front!
        dequeue!
        queue-peek
        queue->list
        QueueIterator QueueIterator?
        in-queue)

(defstruct Queue ((front  :- :list)
                  (back   :? :pair)
                  (length :- :fixnum))
  constructor: :init!
  final: #t)

(defmethod {:init! Queue}
  (lambda (self)
    (set! self.front [])
    (set! self.back #f)
    (set! self.length 0)))

(def (queue-empty? (q : Queue))
  => :boolean
  (null? q.front))

(def (non-empty-queue? (q : Queue))
  => :boolean
  (pair? q.front))

(def (enqueue! (q : Queue) v)
  => :void
  (let ((cell [v]))
    (if (null? q.front)
      (begin
        (set! q.front cell)
        (set! q.back cell)
        (set! q.length 1))
      (begin
        (set! (cdr (:- q.back :pair)) cell)
        (set! q.back cell)
        (set! q.length (fx1+ q.length))))))

(def (enqueue-front! (q : Queue) v)
  => :void
  (let ((front q.front))
    (if (null? front)
      (let ((cell [v]))
        (set! q.front cell)
        (set! q.back cell)
        (set! q.length 1))
      (begin
        (set! q.front (cons v front))
        (set! q.length (fx1+ q.length))))))

(def (dequeue! (q : Queue) (default absent-value))
  => :t
  (let ((front q.front))
    (if (pair? front)
      (let ((v (##car front))
            (next (##cdr front)))
        (set! q.front next)
        (if (null? next)
          (begin
            (set! q.back #f)
            (set! q.length 0))
          (set! q.length (fx1- q.length)))
        v)
      (if (eq? default absent-value)
        (raise-context-error dequeue! "cannot dequeue; empty queue" q)
        default))))

(def (queue-peek (q : Queue) (default absent-obj))
  => :t
  (let ((front q.front))
    (cond
     ((pair? front)
      (##car front))
     ((eq? default absent-obj)
      (raise-context-error queue-peek "cannot peek; empty queue" q))
     (else default))))

(def (queue->list (q : Queue))
  => :list
  (list-copy q.front))

(defstruct QueueIterator ((q :- Queue))
  final: #t)

(implement Iterator QueueIterator
  (next!
   (lambda (self)
     (dequeue! self.q #!eof))))

;; Traverse the existing links without copying or consuming the queue.
;; This is not a snapshot; callers must not mutate the queue during iteration.
(def (in-queue (q : Queue))
  => Iterator
  (__in-list q.front))

(implement Iterable Queue
  (iter
   (lambda (self)
     (Iterator (make-QueueIterator self)))))
