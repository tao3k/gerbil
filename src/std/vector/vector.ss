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
  :std/error
  (only-in :std/number/misc least-integer))

(defrule (%subvector-end where vec start end)
  (let* ((len (vector-length vec))
         (e (or end len)))
    (unless (and (fx>= start 0) (fx<= start e) (fx<= e len))
      (raise-bad-argument where "0 <= start <= end <= vector-length" start e len))
    e))

;;; Assuming a sorted vector, a predicate on vector elements that is "increasing",
;;; i.e. if true, true on all subsequent elements, and optionally
;;; a start (inclusive, defaults to 0) and an end (exclusive, defaults to vector length),
;;; return the least index of a vector element in the interval [start, end)
;;; that satisfies the predicate, or the end if none does.
(def (vector-least-index (pred? : :procedure)
                         (vector : :vector)
                         start: (start : :fixnum := 0)
                         end: (end :? :fixnum := #f))
  (let ((e (%subvector-end vector-least-index vector start end)))
    (least-integer (lambda (i) (pred? (##vector-ref vector i))) start e)))

;;; Copy a vector if necessary: return the same if no change in start and end requested.
(def (maybe-subvector (vector : :vector)
                      (start : :fixnum := 0)
                      (end :? :fixnum := #f))
  (let* ((len (vector-length vector))
         (e (%subvector-end maybe-subvector vector start end)))
    (if (and (fx= start 0) (fx= e len))
      vector
      (subvector vector start e))))

(def (subvector-for-each (function : :procedure)
                         (vector : :vector)
                         start: (start : :fixnum := 0)
                         end: (end :? :fixnum := #f))
  (let ((e (%subvector-end subvector-for-each vector start end)))
    (let loop ((i start))
      (when (fx< i e)
        (function (##vector-ref vector i))
        (loop (fx+ i 1))))))

(def (subvector-for-each/index (function : :procedure)
                               (vector : :vector)
                               start: (start : :fixnum := 0)
                               end: (end :? :fixnum := #f))
  (let ((e (%subvector-end subvector-for-each/index vector start end)))
    (let loop ((i start))
      (when (fx< i e)
        (function i (##vector-ref vector i))
        (loop (fx+ i 1))))))

(def (subvector-reverse-for-each (function : :procedure)
                                 (vector : :vector)
                                 start: (start : :fixnum := 0)
                                 end: (end :? :fixnum := #f))
  (let ((e (%subvector-end subvector-reverse-for-each vector start end)))
    (let loop ((i (fx- e 1)))
      (when (fx>= i start)
        (function (##vector-ref vector i))
        (loop (fx- i 1))))))

(def (subvector-reverse-for-each/index (function : :procedure)
                                       (vector : :vector)
                                       start: (start : :fixnum := 0)
                                       end: (end :? :fixnum := #f))
  (let ((e (%subvector-end subvector-reverse-for-each/index vector start end)))
    (let loop ((i (fx- e 1)))
      (when (fx>= i start)
        (function i (##vector-ref vector i))
        (loop (fx- i 1))))))

(def (subvector->list (vector : :vector)
                      start: (start : :fixnum := 0)
                      end: (end :? :fixnum := #f))
  (let ((e (%subvector-end subvector->list vector start end)))
    (let loop ((i (fx- e 1)) (acc []))
      (if (fx>= i start)
        (loop (fx- i 1) (cons (##vector-ref vector i) acc))
        acc))))

(def (cons->vector (x : :pair))
  (vector (car x) (cdr x)))

;; Filter entries of a vector to those that satisfy the predicate
(def (vector-filter (pred? : :procedure)
                    (v : :vector)
                    start: (start : :fixnum := 0)
                    end: (end :? :fixnum := #f))
  (let ((e (%subvector-end vector-filter v start end)))
    (let loop ((i start) (acc []) (n 0))
      (if (fx< i e)
        (let ((elt (##vector-ref v i)))
          (if (pred? elt)
            (loop (fx+ i 1) (cons elt acc) (fx+ n 1))
            (loop (fx+ i 1) acc n)))
        (let ((out (make-vector n)))
          (let fill ((xs acc) (k (fx- n 1)))
            (when (pair? xs)
              (##vector-set! out k (##car xs))
              (fill (##cdr xs) (fx- k 1))))
          out)))))


;;; These functions below are renamed from srfi-43 with /index at the end

(def (vectors-ref (vectors : :list) (i : :fixnum))
  (let loop ((vs vectors))
    (if (null? vs)
      []
      (cons (vector-ref (##car vs) i) (loop (##cdr vs))))))

(def (%smallest-length (vector-list : :list) (default-length : :fixnum))
  => :fixnum
  (if (null? vector-list)
    default-length
    (%smallest-length (##cdr vector-list)
                      (fxmin (vector-length (: (##car vector-list) :vector))
                             default-length))))

(def (%vector-fold1 (i : :fixnum) (kons : :procedure) knil (len : :fixnum) (vec : :vector))
  (if (fx= i len)
    knil
    (%vector-fold1 (fx+ i 1)
                   kons (kons i knil (##vector-ref vec i))
                   len vec)))

(def (%vector-fold2 (i : :fixnum) (kons : :procedure) knil (len : :fixnum)
                    (v1 : :vector) (v2 : :vector))
  (if (fx= i len)
    knil
    (%vector-fold2 (fx+ i 1)
                   kons (kons i knil (##vector-ref v1 i) (##vector-ref v2 i))
                   len v1 v2)))

(def (%vector-fold2+ (i : :fixnum) (kons : :procedure) knil (len : :fixnum) (vectors : :list))
  (if (fx= i len)
    knil
    (%vector-fold2+ (fx+ i 1)
                    kons (apply kons i knil (vectors-ref vectors i))
                    len vectors)))

(def (%vector-map1! (f : :procedure) (target : :vector) (vec : :vector) (i : :fixnum))
  (if (fx= i 0)
    target
    (let (j (fx- i 1))
      (##vector-set! target j (f j (##vector-ref vec j)))
      (%vector-map1! f target vec j))))

(def (%vector-map2! (f : :procedure) (target : :vector) (v1 : :vector) (v2 : :vector) (i : :fixnum))
  (if (fx= i 0)
    target
    (let (j (fx- i 1))
      (##vector-set! target j (f j (##vector-ref v1 j) (##vector-ref v2 j)))
      (%vector-map2! f target v1 v2 j))))

(def (%vector-map2+! (f : :procedure) (target : :vector) (vectors : :list) (i : :fixnum))
  (if (fx= i 0)
    target
    (let (j (fx- i 1))
      (##vector-set! target j (apply f j (vectors-ref vectors j)))
      (%vector-map2+! f target vectors j))))

(def (vector-fold/index (kons : :procedure) knil (vec : :vector) . vectors)
  (cond
   ((null? vectors)
    (%vector-fold1 0 kons knil (vector-length vec) vec))
   ((null? (##cdr vectors))
    (let* ((v2 (: (##car vectors) :vector))
           (len (fxmin (vector-length vec) (vector-length v2))))
      (%vector-fold2 0 kons knil len vec v2)))
   (else
    (%vector-fold2+ 0 kons knil
                    (%smallest-length vectors (vector-length vec))
                    (cons vec vectors)))))

(def (vector-fold-right/index (kons : :procedure) knil (vec : :vector) . vectors)
  (cond
   ((null? vectors)
    (let lp1 ((i (fx- (vector-length vec) 1))
              (acc knil))
      (if (fx< i 0)
        acc
        (lp1 (fx- i 1) (kons i acc (##vector-ref vec i))))))
   ((null? (##cdr vectors))
    (let* ((v2 (: (##car vectors) :vector))
           (len (fxmin (vector-length vec) (vector-length v2))))
      (let lp2 ((i (fx- len 1)) (acc knil))
        (if (fx< i 0)
          acc
          (lp2 (fx- i 1) (kons i acc (##vector-ref vec i) (##vector-ref v2 i)))))))
   (else
    (let ((len (%smallest-length vectors (vector-length vec)))
          (all (cons vec vectors)))
      (let lp2+ ((i (fx- len 1)) (acc knil))
        (if (fx< i 0)
          acc
          (lp2+ (fx- i 1) (apply kons i acc (vectors-ref all i)))))))))

(def (vector-map/index (f : :procedure) (vec : :vector) . vectors)
  (cond
   ((null? vectors)
    (let ((len (vector-length vec)))
      (%vector-map1! f (make-vector len) vec len)))
   ((null? (##cdr vectors))
    (let* ((v2 (: (##car vectors) :vector))
           (len (fxmin (vector-length vec) (vector-length v2))))
      (%vector-map2! f (make-vector len) vec v2 len)))
   (else
    (let ((len (%smallest-length vectors (vector-length vec))))
      (%vector-map2+! f (make-vector len) (cons vec vectors) len)))))

(def (vector-map!/index (f : :procedure) (vec : :vector) . vectors)
  (cond
   ((null? vectors)
    (%vector-map1! f vec vec (vector-length vec)))
   ((null? (##cdr vectors))
    (let* ((v2 (: (##car vectors) :vector))
           (len (fxmin (vector-length vec) (vector-length v2))))
      (%vector-map2! f vec vec v2 len)))
   (else
    (%vector-map2+! f vec (cons vec vectors)
                    (%smallest-length vectors (vector-length vec)))))
  (void))

(define vector-for-each/index
  (letrec ((for-each1
            (lambda (f vec i len)
              (when (fx< i len)
                (f i (##vector-ref vec i))
                (for-each1 f vec (fx+ i 1) len))))
           (for-each2
            (lambda (f v1 v2 i len)
              (when (fx< i len)
                (f i (##vector-ref v1 i) (##vector-ref v2 i))
                (for-each2 f v1 v2 (fx+ i 1) len))))
           (for-each2+
            (lambda (f vecs i len)
              (when (fx< i len)
                (apply f i (vectors-ref vecs i))
                (for-each2+ f vecs (fx+ i 1) len)))))
    (lambda ((f : :procedure) (vec : :vector) . vectors)
      (cond
       ((null? vectors)
        (for-each1 f vec 0 (vector-length vec)))
       ((null? (##cdr vectors))
        (let* ((v2 (: (##car vectors) :vector))
               (len (fxmin (vector-length vec) (vector-length v2))))
          (for-each2 f vec v2 0 len)))
       (else
        (for-each2+ f (cons vec vectors) 0
                    (%smallest-length vectors (vector-length vec))))))))

(def (vector-count/index (pred? : :procedure) (vec : :vector) . vectors)
  (cond
   ((null? vectors)
    (let ((len (vector-length vec)))
      (let lp1 ((i 0) (cnt 0))
        (if (fx= i len)
          cnt
          (lp1 (fx+ i 1) (if (pred? i (##vector-ref vec i)) (fx+ cnt 1) cnt))))))
   ((null? (##cdr vectors))
    (let* ((v2 (: (##car vectors) :vector))
           (len (fxmin (vector-length vec) (vector-length v2))))
      (let lp2 ((i 0) (cnt 0))
        (if (fx= i len)
          cnt
          (lp2 (fx+ i 1)
               (if (pred? i (##vector-ref vec i) (##vector-ref v2 i))
                 (fx+ cnt 1)
                 cnt))))))
   (else
    (let ((len (%smallest-length vectors (vector-length vec)))
          (all (cons vec vectors)))
      (let lp2+ ((i 0) (cnt 0))
        (if (fx= i len)
          cnt
          (lp2+ (fx+ i 1)
                (if (apply pred? i (vectors-ref all i))
                  (fx+ cnt 1)
                  cnt))))))))
