;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; double ended queues
(import :std/error
        :std/interface
        :std/iter/interface
        :std/iter/iterators)
(export DequeOf Deque Deque?
        make-Deque
        deque-length
        deque-empty?
        push-front! pop-front! peek-front
        push-back! pop-back! peek-back
        deque->list
        in-deque-front in-deque-back
        DequeFrontIterator DequeFrontIterator?
        DequeBackIterator DequeBackIterator?
        in-deque-front! in-deque-back!)
(declare
  (fixnum)
  (not safe))

(deftype @Node Node)
(defstruct Node
  (e
   (prev :- (Maybe @Node))
   (next :- (Maybe @Node)))
  final: #t)

(deftemplate {T} DequeOf
  (struct ()
    ((front  :- (Maybe Node))
     (back   :- (Maybe Node))
     (length : :fixnum))
    constructor: :init!
    final: #t))

(definstance Deque (DequeOf :t))

(defmethod {:init! DequeOf::template}
  (lambda (self)
    (set! self.length 0)))

(def {T} (deque-length (dq : (DequeOf T)))
  => :fixnum
  dq.length)

(def {T} (deque-empty? (dq : (DequeOf T)))
  => :boolean
  (zero? dq.length))

(def {T} (push-front! (dq : (DequeOf T))
                      (v  : T))
  => :void
  (let* ((end dq.front) (new (Node v #f end)))
    (if end
      (set! end.prev new)
      (set! dq.back new))
    (set! dq.front new)
    (set! dq.length (fx1+ dq.length))))

(def {T} (push-back! (dq : (DequeOf T))
                     (v  : T))
  => :void
  (let* ((end dq.back) (new (Node v end #f)))
    (if end
      (set! end.next new)
      (set! dq.front new))
    (set! dq.back new)
    (set! dq.length (fx1+ dq.length))))

(def (unlink-front! (dq  :- DequeOf::template)
                     (end :- Node))
  (let (adjacent end.next)
    (set! dq.front adjacent)
    (if adjacent
      (set! adjacent.prev #f)
      (set! dq.back #f))
    (set! dq.length (fx1- dq.length))
    end.e))

(def (unlink-back! (dq  :- DequeOf::template)
                     (end :- Node))
  (let (adjacent end.prev)
    (set! dq.back adjacent)
    (if adjacent
      (set! adjacent.next #f)
      (set! dq.front #f))
    (set! dq.length (fx1- dq.length))
    end.e))

(def* {T D} pop-front!
  (((dq : (DequeOf T)))
   => (:- T)
   (let (end dq.front)
     (if end (unlink-front! dq end)
       (raise-context-error pop-front! "Cannot pop; empty deque" dq))))
  (((dq : (DequeOf T)) (default : D))
   => (:- (U T D))
   (let (end dq.front)
     (if end (unlink-front! dq end) default))))

(def* {T D} pop-back!
  (((dq : (DequeOf T)))
   => (:- T)
   (let (end dq.back)
     (if end (unlink-back! dq end)
       (raise-context-error pop-back! "Cannot pop; empty deque" dq))))
  (((dq : (DequeOf T)) (default : D))
   => (:- (U T D))
   (let (end dq.back)
     (if end (unlink-back! dq end) default))))

(def* {T D} peek-front
  (((dq : (DequeOf T)))
   => (:- T)
   (let (end dq.front)
     (if end end.e
       (raise-context-error peek-front "Cannot peek; empty deque" dq))))
  (((dq : (DequeOf T)) (default : D))
   => (:- (U T D))
   (let (end dq.front)
     (if end end.e default))))

(def* {T D} peek-back
  (((dq : (DequeOf T)))
   => (:- T)
   (let (end dq.back)
     (if end end.e
       (raise-context-error peek-back "Cannot peek; empty deque" dq))))
  (((dq : (DequeOf T)) (default : D))
   => (:- (U T D))
   (let (end dq.back)
     (if end end.e default))))

(def {T} (deque->list (dq : (DequeOf T)))
  => (:- (List T))
  (let lp ((n dq.back :- (Maybe Node)) (r []))
    (if n
      (lp n.prev (cons n.e r))
      r)))

;; Only the snapshot iterators consume this private copy.
(def {T} (deque-copy (dq : (DequeOf T)))
  => Deque
  (let (new (make-Deque))
    (let lp ((n dq.front :- (Maybe Node)))
      (when n
        (push-back! new n.e)
        (lp n.next)))
    new))

(defstruct DequeFrontIterator ((dq :- DequeOf::template))
  final: #t)

(defstruct DequeBackIterator ((dq :- DequeOf::template))
  final: #t)

(implement Iterator DequeFrontIterator
  (next!
   (lambda (self)
     (if (deque-empty? self.dq)
       #!eof
       (pop-front! self.dq)))))

(implement Iterator DequeBackIterator
  (next!
   (lambda (self)
     (if (deque-empty? self.dq)
       #!eof
       (pop-back! self.dq)))))

(def {T} (in-deque-front (dq : (DequeOf T)))
  => Iterator
  (Iterator (make-DequeFrontIterator (deque-copy dq))))

(def {T} (in-deque-back (dq : (DequeOf T)))
  => Iterator
  (Iterator (make-DequeBackIterator (deque-copy dq))))

(def {T} (in-deque-front! (dq : (DequeOf T)))
  => Iterator
  (Iterator (make-DequeFrontIterator dq)))

(def {T} (in-deque-back! (dq : (DequeOf T)))
  => Iterator
  (Iterator (make-DequeBackIterator dq)))

(implement Iterable DequeOf::template
  (iter
   (lambda (self)
     (in-deque-front! self))))
