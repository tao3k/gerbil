;;; -*- Gerbil -*-
;;; © fare, vyzo
;;; hash table utilities

(export
  let-hash
  equal-hash?
  hash=?
  hash-empty?
  hash-ref/else
  hash-ensure-ref
  invert-hash
  invert-hash/fold
  invert-hash<-vector
  invert-hash<-vector/fold
  hash-restrict-keys
  hash-value-map
  hash-key-value-map
  hash-filter
  hash-remove
  hash-remove-value
  hash-ensure-removed!
  hash-ensure-modify!
  (rename: hash-merge-right hash-merge/override)
  (rename: hash-merge-right! hash-merge/override!)
  hash->list/sort
  (rename: hash-put! hash-get-set!)
  hash-ref-set!)

(import
  :std/iter)

;; the hash deconstructor macro
;; usage: (let-hash a-hash body ...)
;; rebinds %%ref so that identifiers starting with a dot are looked up in the hash:
;;  .x  -> (hash-ref a-hash 'x)  ; strong accessor
;;  .?x -> (hash-get a-hash 'x)  ; weak accessor
;;  .$x -> (hash-get a-hash "x") ; string weak accessor
;;  ..x -> (%%ref .x)            ; escape
(defsyntax-case let-hash ()
  ((macro expr body ...)
   (with-syntax ((@ref (stx-identifier #'macro '%%ref)))
     #'(let (ht expr)
         (let-syntax
             ((var-ref
               (syntax-rules ()
                 ((_ id) (@ref id)))))
           (let-syntax
               ((@ref
                 (lambda (stx)
                   (syntax-case stx ()
                     ((_ id)
                      (let (str (symbol->string (stx-e #'id)))
                        (def (str->symbol start)
                          (string->symbol (substring str start (string-length str))))
                        (def (substr start)
                          (substring str start (string-length str)))
                        (if (eq? (string-ref str 0) #\.) ; hash accessor?
                          (cond
                           ((eq? (string-ref str 1) #\.) ; escape
                            (with-syntax ((sym (str->symbol 1)))
                              #'(var-ref sym)))
                           ((eq? (string-ref str 1) #\?) ; weak
                            (with-syntax ((sym (str->symbol 2)))
                              #'(hash-get ht 'sym)))
                           ((eq? (string-ref str 1) #\$) ; string weak
                            (with-syntax ((sub (substr 2)))
                              #'(hash-get ht 'sub)))
                           (else
                            (with-syntax ((sym (str->symbol 1)))
                              #'(hash-ref ht 'sym))))
                          #'(var-ref id))))))))
             body ...))))))

(def (equal-hash? a b)
  => :boolean
  (and (hash-table? a)
       (hash-table? b)
       (hash=? a b)))

(def {K V L W} (hash=? (a : (Table K V))
                       (b : (Table L W)))
  => (:- :boolean)
  (and (eq? (##structure-type a) (##structure-type b))
       (fx= (a.length) (b.length))
       (let/cc return
         (a.for-each
          (lambda (k v)
            ;; Identical concrete classes guarantee the same key contract.
            (let (bv (&Table::template-ref b k absent-value))
              (when (eq? bv absent-value)
                (return #f))
              (unless (if (hash-table? v) (equal-hash? v bv) (equal? v bv))
                (return #f)))))
         #t)))

(def {K V} (hash-empty? (h : (Table K V)))
  => :boolean
  (fxzero? (h.length)))

;; Compute the fallback only on a miss, without modifying the table.
(def {K V D} (hash-ref/else (h        : (Table K V))
                            (key      : K)
                            (fallback : (Fn () D)))
  => (:- (U V D))
  (let (val (h.ref key absent-value))
    (if (eq? val absent-value) (fallback) val)))

;; Insert the default on a miss and return the stored value.
(def {K V} (hash-ensure-ref (h       : (Table K V))
                            (key     : K)
                            (default : (Fn () V)))
  => (:- V)
  (let (val (h.ref key absent-value))
    (if (eq? val absent-value)
      (let (val (default))
        (h.set! key val)
        val)
      val)))

;; Preserve ordinary HashTable comparison semantics. A named table's
;; storage may not accept the transformed keys or values.
(def {K V} (new-result-table (from : (Table K V)))
  => HashTable
  (if (HashTable? from) (hash-new from) (make-hash-table)))

;; Keep one key per value. For duplicate values the traversal order decides.
(def {K V L W} (invert-hash (from   : (Table K V))
                            to: (to : (Table L W) := (new-result-table from)))
  => (:- (Table L W))
  (from.for-each (lambda (k v) (to.set! v k)))
  to)

;; Group keys by value, folding into any existing entries in the destination.
(def {K V L W} (invert-hash/fold (from       : (Table K V))
                                 to: (to     : (Table L W) := (new-result-table from))
                                 nil: (nil [])
                                 cons: (cons : (Fn (:t :t) :t) := cons))
  => (:- (Table L W))
  (from.for-each (lambda (k v) (to.set! v (cons k (to.ref v nil)))))
  to)

;; Map each projected key to its last index in [start, end).
(def {K W} (invert-hash<-vector (from         : :vector)
                                start: (start : :fixnum := 0)
                                end: (end     : :fixnum := (vector-length from))
                                to: (to       : (Table K W) := (make-hash-table size: (- end start)))
                                key: (key     : :procedure := identity))
  => (:- (Table K W))
  (for (i (in-range start end))
    (to.set! (key (vector-ref from i)) i))
  to)

;; Fold indices for each projected key in increasing index order.
(def {K W} (invert-hash<-vector/fold (from         : :vector)
                                     start: (start : :fixnum := 0)
                                     end: (end     : :fixnum := (vector-length from))
                                     to: (to       : (Table K W) := (make-hash-table size: (- end start)))
                                     key: (key     : :procedure := identity)
                                     nil: (nil [])
                                     cons: (cons   : (Fn (:fixnum :t) :t) := cons))
  => (:- (Table K W))
  (for (i (in-range start end))
    (def k (key (vector-ref from i)))
    (to.set! k (cons i (to.ref k nil))))
  to)

;; Select existing bindings into a fresh table of the same kind.
(def {K V} (hash-restrict-keys (from : (Table K V))
                               (keys :^ (List K)))
  => (:- (Table K V))
  (let (to (hash-new from))
    (for-each
     (lambda (k)
       (let (v (from.ref k absent-value))
         (unless (eq? v absent-value) (to.set! k v))))
     keys)
    to))

;; Transform values directly into the destination.
(def {K V L W} (hash-value-map (h      : (Table K V))
                               (f      : (Fn (V) W))
                               to: (to : (Table L W) := (make-hash-table)))
  => (:- (Table L W))
  (h.for-each (lambda (k v) (to.set! k (f v))))
  to)

;; Transform entries, omitting any for which f returns #f.
(def {K V L W} (hash-key-value-map (f    : (Fn (K V) (Maybe (Pair L W))))
                                   (from : (Table K V))
                                   (to   : (Table L W) := (new-result-table from)))
  => (:- (Table L W))
  (from.for-each
   (lambda (k v)
     (match (f k v)
       ([k1 . v1] (to.set! k1 v1))
       (#f (void)))))
  to)

;; Keep entries that satisfy pred.
(def {K V} (hash-filter (from : (Table K V))
                        (pred : (Fn (K V) :t))
                        (to   : (Table K V) := (hash-new from)))
  => (:- (Table K V))
  (from.for-each (lambda (k v) (when (pred k v) (to.set! k v))))
  to)

;; Keep entries that do not satisfy pred.
(def {K V} (hash-remove (from : (Table K V))
                        (pred : (Fn (K V) :t))
                        (to   : (Table K V) := (hash-new from)))
  => (:- (Table K V))
  (from.for-each (lambda (k v) (unless (pred k v) (to.set! k v))))
  to)

(def {K V} (hash-remove-value (from  : (Table K V))
                              (value #f)
                              (to    : (Table K V) := (hash-new from)))
  => (:- (Table K V))
  (hash-remove from (lambda (_ v) (equal? v value)) to))

;; The second value distinguishes a stored #f from a missing key.
(def {K V} (hash-ensure-removed! (table : (Table K V))
                                 (key   : K))
  => (:- (Values (Maybe V) :boolean))
  (let (val (table.ref key absent-value))
    (if (eq? val absent-value)
      (values #f #f)
      (begin
        (table.delete! key)
        (values val #t)))))

;; Initialize a missing binding before applying the update.
(def {K V} (hash-ensure-modify! (table    : (Table K V))
                                (key      : K)
                                (default  : (Fn () V))
                                (function : (Fn (V) V)))
  => (:- V)
  (let (new-val (function (hash-ensure-ref table key default)))
    (table.set! key new-val)
    new-val))

(def {K V} (hash->list/sort (h    : (Table K V))
                            (pred : (Fn (K K) :t)))
  => (:- (AList K V))
  (list-sort (lambda (x y) (pred (car x) (car y)))
             (hash->list h)))

;; Allow hash-ref as a place, ignoring the optional lookup default.
(def hash-ref-set!
  (case-lambda
    ((h k v) (hash-put! h k v))
    ((h k _d v) (hash-put! h k v))))
