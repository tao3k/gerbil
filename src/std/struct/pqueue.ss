;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; heap based priority queues
(import :std/error
        :std/interface
        :std/iter/interface
        :std/iter/iterators)
(export PQueue PQueue?
        make-PQueue
        pqueue-empty? pqueue-size
        pqueue-peek pqueue-pop! pqueue-push! pqueue-contents
        pqueue-copy
        PQueueIterator PQueueIterator?
        in-pqueue)

;; so that we don't have to write ##vector-ref/set!
;; the module is statically type checked anyway.
(declare (not safe))

(defstruct PQueue ((e    : :vector)
                   (cmp  : :procedure)
                   (prio : :procedure))
  constructor: :init!
  final: #t)

;; prio: function returning a real priority for objects inserted in the queue
;; cmp: heap comparison function, defaults to < (min-heap)
(defmethod {:init! PQueue}
  (lambda (self (prio : :procedure) (cmp : :procedure := <) (isz 15))
    (unless (and (fixnum? isz) (fx>= isz 0))
      (raise-bad-argument make-PQueue "non-negative fixnum" isz))
    (let (e (make-vector (fx1+ isz)))
      (set! (heap-size e) 0)
      (struct-instance-init! self e cmp prio))))

(def (pqueue-empty? (pq : PQueue))
  => :boolean
  (fxzero? (heap-size pq.e)))

(def (pqueue-size (pq : PQueue))
  => :fixnum
  (heap-size pq.e))

(def (pqueue-peek (pq : PQueue) (default absent-obj))
  (if (fxzero? (heap-size pq.e))
    (if (eq? default absent-obj)
      (raise-context-error pqueue-peek "empty pqueue" pq)
      default)
    (heap-top pq.e)))

(def (pqueue-pop! (pq : PQueue) (default absent-obj))
  (if (fxzero? (heap-size pq.e))
    (if (eq? default absent-obj)
      (raise-context-error pqueue-pop! "Cannot pop; empty pqueue" pq)
      default)
    (let (obj (heap-top pq.e))
      (heap-pop! pq.e pq.cmp)
      obj)))

(def (pqueue-push! (pq : PQueue) obj)
  (let (e* (heap-push! pq.e pq.cmp (pq.prio obj) obj))
    (unless (eq? pq.e e*)   ; avoid store if same vector (most likely)
      (set! pq.e e*))))

(def (pqueue-copy (pq : PQueue))
  => PQueue
  (:- (##structure PQueue::t (vector-copy pq.e) pq.cmp pq.prio) PQueue))

(defstruct PQueueIterator ((pq :- PQueue))
  final: #t)

(implement Iterator PQueueIterator
  (next!
   (lambda (self)
     (pqueue-pop! self.pq '#!eof))))

(def (in-pqueue (pq : PQueue))
  => Iterator
  (Iterator (make-PQueueIterator (pqueue-copy pq))))

(implement Iterable PQueue
  (iter
   (lambda (self)
     (Iterator (make-PQueueIterator self)))))

(def (pqueue-contents (pq : PQueue))
  (let (e pq.e)
    (let loop ((i (:- (vector-ref e 0) :fixnum)) (a []))
      (if (fxzero? i)
        a
        (loop (fx- i 1) (cons (cdr (vector-ref e i)) a))))))

;; heap operations
;; the heap is stored in a resizable vector, with the heap size in the first element
;; this allows us to use 1-based indexing for array operations (cf CLR)
;; the elements of the vector are pairs, with priority as the car and the value as the cdr
(def (heap-size (e : :vector))
  => :fixnum
  (:- (vector-ref e 0) :fixnum))

(def (heap-size-set! (e : :vector) (sz : :fixnum))
  (vector-set! e 0 sz))

(def (heap-top (e : :vector))
  (cdr (vector-ref e 1)))

(def (heap-prio (e : :vector) (i : :fixnum))
  (car (vector-ref e i)))

(def (heap-parent (i : :fixnum))
  => :fixnum
  (fxquotient i 2))

(def (heap-left (i : :fixnum))
  => :fixnum
  (fx* i 2))

(def (heap-right (i : :fixnum))
  => :fixnum
  (fx+ (heap-left i) 1))

(def (heap-pop! (e : :vector) (cmp : :procedure))
  (let* ((sz (heap-size e))
         (sz-1 (fx- sz 1))
         (saved-top (vector-ref e 1)))
    (set! (heap-size e) sz-1)
    (if (fxzero? sz-1)
      (vector-set! e 1 #f)
      (let ((cur 1))
        (vector-set! e 1 (vector-ref e sz))
        (vector-set! e sz #f)
        (with-catch
         (lambda (exn)
           ;; Unwind swaps along the unique ancestor path cur -> 1 and restore e[1], e[sz], sz.
           (let undo ((j cur))
             (when (fx> j 1)
               (let ((p (heap-parent j)))
                 (heap-swap! e j p)
                 (undo p))))
           (vector-set! e sz (vector-ref e 1))
           (vector-set! e 1 saved-top)
           (set! (heap-size e) sz)
           (raise exn))
         (lambda ()
           (let lp ((i 1))
             (set! cur i)
             (let* ((l (heap-left i))
                    (r (heap-right i))
                    (xchg
                     (if (and (fx<= l sz-1)
                              (cmp (heap-prio e l)
                                   (heap-prio e i)))
                       l i))
                    (xchg
                     (if (and (fx<= r sz-1)
                              (cmp (heap-prio e r)
                                   (heap-prio e xchg)))
                       r xchg)))
               (when (not (fx= xchg i))
                 (heap-swap! e xchg i)
                 (lp xchg))))))))))

(def (heap-push! (e : :vector) (cmp : :procedure) prio obj)
  => :vector
  (let* ((orig e)
         (sz (heap-size e))
         (sz+1 (fx+ sz 1))
         (e (heap-resize! e sz+1))
         (cur sz+1))
    (vector-set! e sz+1 (cons prio obj))
    (:- (with-catch
         (lambda (exn)
           (when (eq? e orig)
             ;; Replay ancestor path in reverse (cur -> sz+1) and restore original heap size.
             (let ((steps
                    (let count ((x sz+1) (n 0))
                      (if (fx= x cur) n (count (heap-parent x) (fx+ n 1))))))
               (let undo ((k (fx- steps 1)) (pos cur))
                 (when (fx>= k 0)
                   (let ((child (fxarithmetic-shift-right sz+1 k)))
                     (heap-swap! e pos child)
                     (undo (fx- k 1) child)))))
             (vector-set! e sz+1 #f)
             (set! (heap-size e) sz))
           (raise exn))
         (lambda ()
           (let lp ((i sz+1))
             => :vector
             (set! cur i)
             (using (e :- :vector)
               (if (fx> i 1)
                 (let (parent (heap-parent i))
                   (if (cmp (heap-prio e i)
                            (heap-prio e parent))
                     (begin
                       (heap-swap! e parent i)
                       (lp parent))
                     e))
                 e)))))
        :vector)))

(def (heap-swap! (e : :vector) (i : :fixnum) (j : :fixnum))
  => :void
  (vector-swap! e i j))

(def (heap-resize! (e : :vector) (sz+1 : :fixnum))
  => :vector
  (let (len (vector-length e))
    (if (fx< sz+1 len)
      (begin
        (set! (heap-size e) sz+1)
        e)
      (let (new (make-vector (fxmax (fx+ sz+1 1) (fxquotient (fx* 3 len) 2))))
        (set! (heap-size new) sz+1)
        (##subvector-move! e 1 len new 1)
        new))))
