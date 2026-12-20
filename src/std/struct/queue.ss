;;; -*- Gerbil -*-
;;; © vyzo
;;; imperative queues
(import :std/error
        :std/interface
        :std/iter/interface
        :std/iter/iterators)
(export QueueOf Queue Queue?
        make-Queue
        Queue-length
        queue-length
        queue-empty?
        non-empty-queue?
        enqueue!
        enqueue-front!
        dequeue!
        queue-peek
        queue-remove!
        queue-remove-all!
        queue->list
        QueueIterator QueueIterator?
        in-queue)

(deftemplate {T} QueueOf
  (struct ()
    ((front  : (List T))
     (back   : (Maybe (Pair T (List T))))
     (length : :fixnum))
    constructor: :init!
    final: #t))

(definstance Queue (QueueOf :t))

(defmethod {:init! QueueOf::template}
  (lambda (self)
    (set! self.front [])
    (set! self.length 0)))

(def {T} (queue-length (q : (QueueOf T)))
  => :fixnum
  q.length)

(def {T} (queue-empty? (q : (QueueOf T)))
  => :boolean
  (null? q.front))

(def {T} (non-empty-queue? (q : (QueueOf T)))
  => :boolean
  (pair? q.front))

(def {T} (enqueue! (q : (QueueOf T))
                   (v : T))
  => :void
  (let* ((back q.back) (cell [v]))
    (set! q.back cell)
    (if back (set! (cdr back) cell) (set! q.front cell))
    (set! q.length (fx1+ q.length))))

(def {T} (enqueue-front! (q : (QueueOf T))
                         (v : T))
  => :void
  (let (front (cons v q.front))
    (unless (pair? q.front)
      (set! q.back front))
    (set! q.front front)
    (set! q.length (fx1+ q.length))))

(def (dequeue-cell! (q :- QueueOf::template))
  (let (front q.front)
    (and (pair? front)
         (let (rest (cdr front))
           (set! q.front rest)
           (when (null? rest)
             (set! q.back #f))
           (set! q.length (fx1- q.length))
           front))))

(def* {T D} dequeue!
  (((q : (QueueOf T)))
   => (:- T)
   (cond ((dequeue-cell! q) => car)
         (else (raise-context-error dequeue! "cannot dequeue; empty queue" q))))
  (((q : (QueueOf T)) (default : D))
   => (:- (U T D))
   (cond ((dequeue-cell! q) => car)
         (else default))))

(def* {T D} queue-peek
  (((q : (QueueOf T)))
   => (:- T)
   (let (front q.front)
     (if (pair? front) (car front)
       (raise-context-error queue-peek "cannot peek; empty queue" q))))
  (((q : (QueueOf T)) (default : D))
   => (:- (U T D))
   (let (front q.front)
     (if (pair? front) (car front) default))))

(def (unlink-cell! (q :- QueueOf::template) prev next)
  (if prev (set-cdr! prev next) (set! q.front next))
  (when (null? next) (set! q.back prev))
  (set! q.length (fx1- q.length)))

(def {T} (queue-remove! (q       : (QueueOf T))
                        (remove? : (Fn (T) :t)))
  => :boolean
  (let loop ((prev #f) (cell q.front))
    (and (pair? cell)
         (let (next (cdr cell))
           (if (remove? (car cell))
             (begin (unlink-cell! q prev next) #t)
             (loop cell next))))))

(def {T} (queue-remove-all! (q       : (QueueOf T))
                            (remove? : (Fn (T) :t)))
  => :fixnum
  (let (length q.length)
    (let loop ((prev #f) (cell q.front))
      (when (pair? cell)
        (let (next (cdr cell))
          (if (remove? (car cell))
            (begin (unlink-cell! q prev next) (loop prev next))
            (loop cell next)))))
    (fx- length q.length)))

(def {T} (queue->list (q : (QueueOf T)))
  => (:- (List T))
  (list-copy q.front))

(defstruct QueueIterator ((q :- QueueOf::template))
  final: #t)

(implement Iterator QueueIterator
  (next!
   (lambda (self)
     (if (queue-empty? self.q)
       #!eof
       (dequeue! self.q)))))

;; Traverse the existing links without copying or consuming the queue.
;; This is not a snapshot; callers must not mutate the queue during iteration.
(def {T} (in-queue (q : (QueueOf T)))
  => Iterator
  (__in-list q.front))

(implement Iterable QueueOf::template
  (iter
   (lambda (self)
     (Iterator (make-QueueIterator self)))))
