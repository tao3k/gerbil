;; -*- Gerbil -*-
;;;; Utilities pertaining to using Vectors

(export
  vector-least-index
  maybe-subvector
  subvector-for-each
  subvector-for-each/index
  subvector-reverse-for-each
  subvector-reverse-for-each/index
  subvector->list
  cons->vector
  vector-filter
  ;; the /index variants implement srfi-43 API (there without /index)
  vector-fold/index
  vector-fold-right/index
  vector-map/index
  vector-map!/index
  vector-for-each/index
  vector-count/index)

(import
  :std/iter ;; NB: fails if you try to import just (for in-range)
  (only-in :std/list/list-builder with-list-builder)
  (only-in :std/number/misc least-integer))

;;; Assuming a sorted vector, a predicate on vector elements that is "increasing",
;;; i.e. if true, true on all subsequent elements, and optionally
;;; a start (inclusive, defaults to 0) and an end (exclusive, defaults to vector length),
;;; return the least index of a vector element in the interval [start, end)
;;; that satisfies the predicate, or the end if none does.
(def {T} (vector-least-index (pred?  : (Fn (T) :t))
                             (vector : (Vector T))
                             start: (start : :fixnum := 0)
                             end: (end :? :fixnum := #f))
  (least-integer (lambda (i) (pred? (vector-ref vector i))) start (or end (vector-length vector))))

;;; Copy a vector if necessary: return the same if no change in start and end requested.
(def {T} (maybe-subvector (vector : (Vector T))
                          (start  : :fixnum := 0)
                          (end    :? :fixnum := #f))
  => (:- (Vector T))
  (let* ((len (vector-length vector))
         (end (or end len)))
    (if (and (eqv? start 0) (eqv? end len))
      vector
      (subvector vector start end))))

(def {T} (subvector-for-each (function : (Fn (T) :t))
                             (vector   : (Vector T))
                             start: (start : :fixnum := 0)
                             end: (end :? :fixnum := #f))
  => :void
  (for ((i (in-range start (or end (vector-length vector)) 1)))
    (function (vector-ref vector i))))

(def {T} (subvector-for-each/index (function : (Fn (:fixnum T) :t))
                                   (vector   : (Vector T))
                                   start: (start : :fixnum := 0)
                                   end: (end :? :fixnum := #f))
  => :void
  (for ((i (in-range start (or end (vector-length vector)) 1)))
    (function i (vector-ref vector i))))

(def {T} (subvector-reverse-for-each (function : (Fn (T) :t))
                                     (vector   : (Vector T))
                                     start: (start : :fixnum := 0)
                                     end: (end :? :fixnum := #f))
  => :void
  (let ((end (or end (vector-length vector))))
    (for ((i (in-range (- end 1) (- start 1) -1)))
      (function (vector-ref vector i)))))

(def {T} (subvector-reverse-for-each/index (function : (Fn (:fixnum T) :t))
                                           (vector   : (Vector T))
                                           start: (start : :fixnum := 0)
                                           end: (end :? :fixnum := #f))
  => :void
  (let (end (or end (vector-length vector)))
    (for ((i (in-range (- end 1) (- start 1) -1)))
      (function i (vector-ref vector i)))))

(def {T} (subvector->list (vector : (Vector T))
                          start: (start : :fixnum := 0)
                          end: (end :? :fixnum := #f))
  => (:- (List T))
  (with-list-builder (c!) (subvector-for-each c! vector start: start end: end)))

(def (cons->vector (x : :pair))
  (vector (car x) (cdr x)))

;;;; Given a vector, an index and a function, update the element of the vector at given index
;;;; by invoking the function on its previous value
;;(def (vector-update! vector index fun)
;;  (vector-set! vector index (fun (vector-ref vector index))))

;; Filter entries of a vector to those that satisfy the predicate
(def {T} (vector-filter (pred? : (Fn (T) :t))
                        (v     : (Vector T))
                        start: (start : :fixnum := 0)
                        end: (end :? :fixnum := #f))
  => (:- (Vector T))
  (list->vector
   (with-list-builder (c)
     (for (i (in-range start (or end (vector-length v)) 1))
       (let (e (vector-ref v i))
         (when (pred? e) (c e)))))))


;;; These functions below are renamed from srfi-43 with /index at the end

;++ This should be implemented more efficiently.  It shouldn't cons a
;++ closure, and the cons cells used in the loops when using this could
;++ be reused.
(def (vectors-ref (vectors :^ (List :vector))
                  (i       :- :fixnum))
  => List
  (map (lambda (v) (vector-ref v i)) vectors))

;; Check the additional vectors once while finding the common bound.
(def (%smallest-length (vector-list    :^ (List :vector))
                       (default-length : :fixnum))
  => (:- :fixnum)
  (let loop ((rest vector-list) (len default-length))
    (if (null? rest)
      len
      (loop (cdr rest) (min (vector-length (car rest)) len)))))

(def (%vector-fold1 (kons : :procedure)
                    knil
                    (vec  : :vector))
  (let (len (vector-length vec))
    (let loop ((i 0) (acc knil))
      (if (< i len)
        (loop (+ i 1) (kons i acc (vector-ref vec i)))
        acc))))

(def (%vector-fold2+ (kons    : :procedure)
                     knil
                     (len     : :fixnum)
                     (vectors :^ (List :vector)))
  (let loop ((i 0) (acc knil))
    (if (< i len)
      (loop (+ i 1) (apply kons i acc (vectors-ref vectors i)))
      acc)))

(def (%vector-map1! (f      : :procedure)
                    (target : :vector)
                    (vec    : :vector)
                    (len    : :fixnum))
  (let loop ((i len :- :fixnum))
    (if (> i 0)
      (let (j (- i 1))
        (vector-set! target j (f j (vector-ref vec j)))
        (loop j))
      target)))

(def (%vector-map2+! (f       : :procedure)
                     (target  : :vector)
                     (vectors :^ (List :vector))
                     (len     : :fixnum))
  (let loop ((i len :- :fixnum))
    (if (> i 0)
      (let (j (- i 1))
        (vector-set! target j (apply f j (vectors-ref vectors j)))
        (loop j))
      target)))

;;; (VECTOR-FOLD <kons> <initial-knil> <vector> ...) -> knil
;;;     (KONS <knil> <elt> ...) -> knil' ; N vectors -> N+1 args
;;;   The fundamental vector iterator.  KONS is iterated over each
;;;   index in all of the vectors in parallel, stopping at the end of
;;;   the shortest; KONS is applied to an argument list of (list I
;;;   STATE (vector-ref VEC I) ...), where STATE is the current state
;;;   value -- the state value begins with KNIL and becomes whatever
;;;   KONS returned at the respective iteration --, and I is the
;;;   current index in the iteration.  The iteration is strictly left-
;;;   to-right.
;;;     (vector-fold KONS KNIL (vector E_1 E_2 ... E_N))
;;;       <=>
;;;     (KONS (... (KONS (KONS KNIL E_1) E_2) ... E_N-1) E_N)
(def {R I A T ...} (vector-fold/index (kons    : (Fn (:fixnum (U I R) A T ...) R))
                                      (knil    : I)
                                      (vec     : (Vector A))
                                      (vectors :^ (Vector T)) ...)
  => (:- (U I R))
  (if (null? vectors)
    (%vector-fold1 kons knil vec)
    (%vector-fold2+ kons knil
                    (%smallest-length vectors (vector-length vec))
                    (cons vec vectors))))

;;; (VECTOR-FOLD-RIGHT <kons> <initial-knil> <vector> ...) -> knil
;;;     (KONS <knil> <elt> ...) -> knil' ; N vectors => N+1 args
;;;   The fundamental vector recursor.  Iterates in parallel across
;;;   VECTOR ... right to left, applying KONS to the elements and the
;;;   current state value; the state value becomes what KONS returns
;;;   at each next iteration.  KNIL is the initial state value.
;;;     (vector-fold-right KONS KNIL (vector E_1 E_2 ... E_N))
;;;       <=>
;;;     (KONS (... (KONS (KONS KNIL E_N) E_N-1) ... E_2) E_1)
;;;
;;; Not implemented in terms of a more primitive operations that might
;;; called %VECTOR-FOLD-RIGHT due to the fact that it wouldn't be very
;;; useful elsewhere.
(def {R I A T ...} (vector-fold-right/index (kons    : (Fn (:fixnum (U I R) A T ...) R))
                                            (knil    : I)
                                            (vec     : (Vector A))
                                            (vectors :^ (Vector T)) ...)
  => (:- (U I R))
  (if (null? vectors)
    (let loop ((i (vector-length vec) :- :fixnum) (acc knil))
      (if (> i 0)
        (let (j (- i 1))
          (loop j (kons j acc (vector-ref vec j))))
        acc))
    (let ((vecs (cons vec vectors))
          (len (%smallest-length vectors (vector-length vec))))
      (let loop ((i len :- :fixnum) (acc knil))
        (if (> i 0)
          (let (j (- i 1))
            (loop j (apply kons j acc (vectors-ref vecs j))))
          acc)))))

;;; (VECTOR-MAP <f> <vector> ...) -> vector
;;;     (F <elt> ...) -> value ; N vectors -> N args
;;;   Constructs a new vector of the shortest length of the vector
;;;   arguments.  Each element at index I of the new vector is mapped
;;;   from the old vectors by (F I (vector-ref VECTOR I) ...).  The
;;;   dynamic order of application of F is unspecified.
(def {R A T ...} (vector-map/index (f       : (Fn (:fixnum A T ...) R))
                                   (vec     : (Vector A))
                                   (vectors :^ (Vector T)) ...)
  => (:- (Vector R))
  (if (null? vectors)
    (let ((len (vector-length vec)))
      (%vector-map1! f (make-vector len) vec len))
    (let ((len (%smallest-length vectors (vector-length vec))))
      (%vector-map2+! f (make-vector len) (cons vec vectors)
                      len))))

;;; (VECTOR-MAP! <f> <vector> ...) -> unspecified
;;;     (F <elt> ...) -> element' ; N vectors -> N args
;;;   Similar to VECTOR-MAP, but rather than mapping the new elements
;;;   into a new vector, the new mapped elements are destructively
;;;   inserted into the first vector.  Again, the dynamic order of
;;;   application of F is unspecified, so it is dangerous for F to
;;;   manipulate the first VECTOR.
(def {A T ...} (vector-map!/index (f       : (Fn (:fixnum A T ...) A))
                                  (vec     : (Vector A))
                                  (vectors :^ (Vector T)) ...)
  => :void
  (if (null? vectors)
    (%vector-map1! f vec vec (vector-length vec))
    (%vector-map2+! f vec (cons vec vectors)
                    (%smallest-length vectors (vector-length vec))))
  (void))

;;; (VECTOR-FOR-EACH <f> <vector> ...) -> unspecified
;;;     (F <elt> ...) ; N vectors -> N args
;;;   Simple vector iterator: applies F to each index in the range [0,
;;;   LENGTH), where LENGTH is the length of the smallest vector
;;;   argument passed, and the respective element at that index.  In
;;;   contrast with VECTOR-MAP, F is reliably applied to each
;;;   subsequent elements, starting at index 0 from left to right, in
;;;   the vectors.
(def {A T ...} (vector-for-each/index (f       : (Fn (:fixnum A T ...) :t))
                                      (vec     : (Vector A))
                                      (vectors :^ (Vector T)) ...)
  => :void
  (if (null? vectors)
    (let (len (vector-length vec))
      (let loop ((i 0))
        (when (< i len)
          (f i (vector-ref vec i))
          (loop (+ i 1)))))
    (let ((vecs (cons vec vectors))
          (len (%smallest-length vectors (vector-length vec))))
      (let loop ((i 0))
        (when (< i len)
          (apply f i (vectors-ref vecs i))
          (loop (+ i 1)))))))

;;; (VECTOR-COUNT <predicate?> <vector> ...)
;;;       -> exact, nonnegative integer
;;;     (PREDICATE? <index> <value> ...) ; N vectors -> N+1 args
;;;   PREDICATE? is applied element-wise to the elements of VECTOR ...,
;;;   and a count is tallied of the number of elements for which a
;;;   true value is produced by PREDICATE?.  This count is returned.
(def {A T ...} (vector-count/index (pred?   : (Fn (:fixnum A T ...) :t))
                                   (vec     : (Vector A))
                                   (vectors :^ (Vector T)) ...)
  => (:- :fixnum)
  (if (null? vectors)
    (%vector-fold1 (lambda (index count elt)
                     (if (pred? index elt) (+ count 1) count))
                   0 vec)
    (%vector-fold2+ (lambda (index count . elts)
                      (if (apply pred? index elts) (+ count 1) count))
                    0 (%smallest-length vectors (vector-length vec))
                    (cons vec vectors))))
