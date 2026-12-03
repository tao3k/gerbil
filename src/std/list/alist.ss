;; -*- Gerbil -*-
;;; © fare@tunes.org
;;;; List utilities
(import :std/error)
(export
  alist?
  plist->alist
  acons
  asetq asetv aset asetq! asetv! aset! assq-set! assv-set! assoc-set!
  aremq aremv arem aremq! aremv! arem!)

;; This function checks if the list is a proper association-list.
;; ie it has the form [[key1 . val1] [key2 . val2]]
(def (alist? obj)
  (match obj
    ([] #t)
    ([[key . val] . rest]
     (alist? rest))
    (else #f)))

;; This function transform a property list (k1 v1 k2 v2 ...) into
;; an association list ((k1 . v1) (k2 . v2) ...).
(def (plist->alist plist)
  (let loop ((p plist) (acc []))
    (match p
      ([k v . rest] (loop rest (cons (cons k v) acc)))
      ([] (reverse! acc))
      (else
       (raise-bad-argument plist->alist "proper plist" plist)))))

;; Scan-first functional update: zero garbage allocation on key miss,
;; and reuses existing [k . v] cells on hit.
(defrule (define-aset aset cmp)
  (def (aset lst key val)
    (let scan ((cur lst))
      (match cur
        ([[k . _] . tail]
         (if (cmp k key)
           (let copy ((p lst) (rhd []))
             (if (eq? p cur)
               (foldl cons [[key . val] . tail] rhd)
               (copy (##cdr p) (cons (##car p) rhd))))
           (scan tail)))
        (else
         [[key . val] . lst])))))

(def (acons k v acc) [[k . v] . acc])

(define-aset asetq eq?)
(define-aset asetv eqv?)
(define-aset aset equal?)

;; Note how the current implementation ensures that the cons cell whose car
;; holds the value for a given key will never change, though there is
;; currently no assgetq-cell function to get to it.
;; Also, we privilege recently added keys by pushing them to the front of the
;; alist rather than to its end.
(defrule (define-aset! aset! cmp)
  (def (aset! lst key val)
    (unless (pair? lst)
      (raise-bad-argument aset! "non empty alist" lst key val))
    (let lp ((l lst))
      (match l
        ([kv . r]
         (unless (pair? kv)
           (raise-bad-argument aset! "alist" lst key val))
         (if (cmp key (##car kv))
           (set-cdr! kv val)
           (lp r)))
        ([] (match lst ([k1v1 . r] (set-car! lst [key . val]) (set-cdr! lst [k1v1 . r]))))
        (_ (raise-bad-argument aset! "alist" lst key val))))))

(define-aset! asetq! eq?) (define (assq-set! k l v) (asetq! l k v))
(define-aset! asetv! eqv?) (define (assv-set! k l v) (asetv! l k v))
(define-aset! aset! equal?) (define (assoc-set! k l v) (aset! l k v))

(defrule (define-arem arem cmp)
  (def (arem key lst)
    (let scan ((cur lst))
      (match cur
        ([[k . _] . tail]
         (if (cmp key k)
           (let copy ((p lst) (rhd []))
             (if (eq? p cur)
               (foldl cons tail rhd)
               (copy (##cdr p) (cons (##car p) rhd))))
           (scan tail)))
        ([] lst)
        (_ (raise-bad-argument arem "alist" lst key))))))

(define-arem aremq eq?)
(define-arem aremv eqv?)
(define-arem arem equal?)

(defrule (define-arem! arem! cmp)
  (def (arem! key lst)
    (def (invalid)
      (raise-bad-argument arem! "alist" lst key))
    (let lp ((p lst) (prev #f))
      (match p
        ([k1v1 . r]
         (unless (pair? k1v1) (invalid))
         (if (cmp key (##car k1v1))
           (if prev
             (set-cdr! prev r)
             (match r
               ([k2v2 . rr]
                (unless (pair? k2v2) (invalid))
                (set-car! p k2v2)
                (set-cdr! p rr))
               ([] (raise-bad-argument arem! "key: cannot remove last key from alist" lst key))
               (_ (invalid))))
           (lp r p)))
        ([] (void)) ; key not found: NOP
        (_ (invalid))))))

(define-arem! aremq! eq?)
(define-arem! aremv! eqv?)
(define-arem! arem! equal?)
