;;; -*- Gerbil -*-
;;; © vyzo
;;; Gerbil hash tables: raw tables
prelude: "../core"
package: gerbil/runtime
namespace: #f

(import "gambit" "util")
(export #t)
(declare (not safe))

;; this is defined as a raw gambit type, as we don't have MOP yet -- it needs tables!
(def __table::t.id 'gerbil#__table::t)

(def __table::t
  (##structure ##type-type  ; type
               __table::t.id ; id
               'raw-table    ; name
               26 ; flags: extensible | concrete | nongenerative
               #f ; super
               '#(table 1 #f
                  count 0 #f
                  free 0 #f
                  hash 0 #f
                  test 0 #f
                  seed 0 #f
                  lock 0 #f)))

(def (raw-table? obj)
  (and (##structure? obj)
       (##structure-instance-of? obj __table::t.id)))

(def (&raw-table-table tab)
  (##unchecked-structure-ref tab 1 __table::t 'raw-table-table))
(def (&raw-table-count tab)
  (##unchecked-structure-ref tab 2 __table::t 'raw-table-count))
(def (&raw-table-free tab)
  (##unchecked-structure-ref tab 3 __table::t 'raw-table-free))
(def (&raw-table-hash tab)
  (##unchecked-structure-ref tab 4 __table::t 'raw-table-hash))
(def (&raw-table-test tab)
  (##unchecked-structure-ref tab 5 __table::t 'raw-table-test))
(def (&raw-table-seed tab)
  (##unchecked-structure-ref tab 6 __table::t 'raw-table-seed))
(def (&raw-table-lock tab)
  (##unchecked-structure-ref tab 7 __table::t 'raw-table-lock))

(def (&raw-table-table-set! tab val)
  (##unchecked-structure-set! tab val 1 __table::t 'raw-table-table-set!))
(def (&raw-table-count-set! tab val)
  (##unchecked-structure-set! tab val 2 __table::t 'raw-table-count-set!))
(def (&raw-table-free-set! tab val)
  (##unchecked-structure-set! tab val 3 __table::t 'raw-table-free-set!))
(def (&raw-table-hash-set! tab val)
  (##unchecked-structure-set! tab val 4 __table::t 'raw-table-hash-set!))
(def (&raw-table-test-set! tab val)
  (##unchecked-structure-set! tab val 5 __table::t 'raw-table-test-set!))
(def (&raw-table-seed-set! tab val)
  (##unchecked-structure-set! tab val 6 __table::t 'raw-table-seed-set!))
(def (&raw-table-lock-set! tab val)
  (##unchecked-structure-set! tab val 7 __table::t 'raw-table-lock-set!))

;; generic raw tables
(def (raw-table-size-hint->size size-hint)
  (if (and (fixnum? size-hint) (fx> size-hint 0))
    ;; Make it a power of 2 so quadratic probing covers the table; multiply by 4
    ;; to avoid rehashing. Compute with bounded fixnum shifts (never bignum expt!).
    (let ((bits (integer-length size-hint))
          (max-bits (fx- (##fxlength (##greatest-fixnum)) 3)))
      (when (fx> bits max-bits)
        (error "hash table size hint exceeds fixnum range" size-hint))
      (fxarithmetic-shift-left
       (if (fx< bits 1) 2 (fxarithmetic-shift-left 1 bits))
       2))
    16))

;; Coerce a lock argument to an actual lock object:
;;   #f → no lock, #t → fresh inline lock, existing lock → pass through.
(def (ensure-lock lock)
  (cond
   ((eq? lock #t) (__make-inline-lock))
   (else lock)))

(def (make-raw-table size-hint hash test (seed 0) (lock #f))
  (let* ((size (raw-table-size-hint->size size-hint))
         (table (make-vector size (macro-unused-obj))))
    (##structure __table::t table 0 (fxquotient size 2) hash test seed (ensure-lock lock))))

(def (make-raw-table/lock size-hint hash test (seed 0))
  (make-raw-table size-hint hash test seed #t))

(defrule (do-raw-table-lock tab expr)
  (let (lock (&raw-table-lock tab))
    (__do-inline-lock! lock expr)))

(def (raw-table-length tab)
  (&raw-table-count tab))

(def (raw-table-length/lock tab)
  (do-raw-table-lock tab
    (raw-table-length tab)))

(def (raw-table-ref tab key default)
  (let ((table (&raw-table-table tab))
        (seed (&raw-table-seed tab))
        (hash (&raw-table-hash tab))
        (test (&raw-table-test tab)))
    (__table-ref table seed hash test key default)))

(def (raw-table-ref/lock tab key default)
  (do-raw-table-lock tab
    (raw-table-ref tab key default)))

(def (raw-table-set! tab key value)
  (when (fx< (&raw-table-free tab)
             (fxarithmetic-shift-right (vector-length (&raw-table-table tab)) 2))
    (__raw-table-rehash! tab))
  (__raw-table-set! tab key value))

(def (raw-table-set!/lock tab key value)
  (do-raw-table-lock tab
    (raw-table-set! tab key value)))

(def (raw-table-update! tab key update default)
  (when (fx< (&raw-table-free tab)
             (fxarithmetic-shift-right (vector-length (&raw-table-table tab)) 2))
    (__raw-table-rehash! tab))
  (__raw-table-update! tab key update default))

(def (raw-table-update!/lock tab key update default)
  (do-raw-table-lock tab
    (raw-table-update! tab key update default)))

(def (raw-table-delete! tab key)
  (let ((table (&raw-table-table tab))
        (seed (&raw-table-seed tab))
        (hash (&raw-table-hash tab))
        (test (&raw-table-test tab)))
    (__table-del! table seed hash test key
                  (lambda ()
                    (set! (&raw-table-count tab) (fx- (&raw-table-count tab) 1))))))

(def (raw-table-delete!/lock tab key)
  (do-raw-table-lock tab
    (raw-table-delete! tab key)))

(def (raw-table-for-each tab proc)
  (let* ((table (&raw-table-table tab))
         (size  (vector-length table)))
    (let loop ((i 0))
      (when (fx< i size)
        (let (key (vector-ref table i))
          (when (and (not (eq? key (macro-unused-obj)))
                     (not (eq? key (macro-deleted-obj))))
            (let (value (vector-ref table (fx+ i 1)))
              (proc key value))))
        (loop (fx+ i 2))))))

(def (raw-table-for-each/lock tab proc)
  (do-raw-table-lock tab
    (raw-table-for-each tab proc)))

(def (raw-table-copy tab)
  (let (new-tab (##structure-copy tab))
    (set! (&raw-table-table new-tab)
      (vector-copy (&raw-table-table tab)))
    (set! (&raw-table-lock new-tab)
      (ensure-lock (and (&raw-table-lock tab) #t)))
    new-tab))

(def (raw-table-copy/lock tab)
  (do-raw-table-lock tab
    (raw-table-copy tab)))

(def (raw-table-new tab (size-hint #f))
  (make-raw-table (if (eq? size-hint #t)
                    (vector-length (&raw-table-table tab))
                    size-hint)
                  (&raw-table-hash tab)
                  (&raw-table-test tab)
                  (&raw-table-seed tab)
                  (and (&raw-table-lock tab) #t)))

(def (raw-table-clear! tab)
  (vector-fill! (&raw-table-table tab) (macro-unused-obj))
  (set! (&raw-table-count tab) 0)
  (set! (&raw-table-free tab)
    (fxquotient (vector-length (&raw-table-table tab)) 2)))

(def (raw-table-clear!/lock tab)
  (do-raw-table-lock tab
    (raw-table-clear! tab)))

(def (__raw-table-set! tab key value)
  (let ((table (&raw-table-table tab))
        (seed (&raw-table-seed tab))
        (hash (&raw-table-hash tab))
        (test (&raw-table-test tab)))
    (__table-set! table seed hash test key value
                  (lambda () ; insert
                    (set! (&raw-table-free tab) (fx- (&raw-table-free tab) 1))
                    (set! (&raw-table-count tab) (fx+ (&raw-table-count tab) 1)))
                  (lambda () ; ressurect
                    (set! (&raw-table-count tab) (fx+ (&raw-table-count tab) 1))))))

(def (__raw-table-update! tab key update default)
  (let ((table (&raw-table-table tab))
        (seed (&raw-table-seed tab))
        (hash (&raw-table-hash tab))
        (test (&raw-table-test tab)))
    (__table-update! tab table seed hash test key update default
                  (lambda () ; insert
                    (set! (&raw-table-free tab) (fx- (&raw-table-free tab) 1))
                    (set! (&raw-table-count tab) (fx+ (&raw-table-count tab) 1)))
                  (lambda () ; ressurect
                    (set! (&raw-table-count tab) (fx+ (&raw-table-count tab) 1)))
                  raw-table-set!)))

(def (__raw-table-rehash! tab)
  (let* ((old-table (&raw-table-table tab))
         (old-size (vector-length old-table))
         (new-size
          (if (fx< (&raw-table-count tab) (fxquotient old-size 4))
            old-size
            (fx* 2 old-size)))
         (new-table
          (make-vector new-size (macro-unused-obj)))
         (seed (&raw-table-seed tab))
         (hash (&raw-table-hash tab))
         (test (&raw-table-test tab))
         (new-count 0)
         (new-free (fxquotient new-size 2)))
    ;; Populate new-table completely before swapping into tab so exceptions
    ;; in a custom hash/test preserve tab intact and no observer can see an
    ;; empty or half-rehashed backing vector.
    (let lp ((i 0))
      (when (fx< i old-size)
        (let (key (vector-ref old-table i))
          (when (and (not (eq? key (macro-unused-obj)))
                     (not (eq? key (macro-deleted-obj))))
            (let (value (vector-ref old-table (fx+ i 1)))
              (__table-set! new-table seed hash test key value
                            (lambda ()
                              (set! new-free (fx- new-free 1))
                              (set! new-count (fx+ new-count 1)))
                            (lambda ()
                              (set! new-count (fx+ new-count 1)))))))
        (lp (fx+ i 2))))
    (set! (&raw-table-table tab) new-table)
    (set! (&raw-table-count tab) new-count)
    (set! (&raw-table-free tab) new-free)))

;;; specialized tables
(def (eq-hash obj)
  (let (t (##type obj))
    (cond
     ((fx= (fxand t #b1) 0)
      ;; immediate
      (fxand
       (##type-cast obj (macro-type-fixnum))
       (macro-max-fixnum32)))
     ((symbolic? obj)
      (symbolic-hash obj))
     ((procedure? obj)
      (procedure-hash obj))
     (else
      (fxand (__eq-hash obj)
             (macro-max-fixnum32))))))

(def (procedure-hash obj)
  (let (h (if (##closure? obj)
            ;; avoid collisions for closures from the same parent
            ;; they point to the same label, and this is particularly
            ;; eggregious for interpreted procedures
            (__eq-hash obj)
            ;; top level procedure, use the pointer directly
            (##type-cast obj 0)))
    (fxand h (macro-max-fixnum32))))

(def (__eq-hash obj)
  (__object->eq-hash obj))

(def (eqv-hash obj)
  (define (combine a b)
    (fxand
     (fx* (fx+ a (fxarithmetic-shift-left b 1))
          331804471)
     (macro-max-fixnum32)))

  (define (hash obj)
    (macro-number-dispatch obj
      (eq-hash obj) ;; obj = not a number
      (fxand obj (macro-max-fixnum32)) ;; obj = fixnum
      (modulo obj 331804481) ;; obj = bignum
      (combine (hash (macro-ratnum-numerator obj)) ;; obj = ratnum
               (hash (macro-ratnum-denominator obj)))
      (combine (##u16vector-ref obj 0) ;; obj = flonum
               (combine (##u16vector-ref obj 1)
                        (combine (##u16vector-ref obj 2)
                                 (##u16vector-ref obj 3))))
      (combine (hash (macro-cpxnum-real obj)) ;; obj = cpxnum
               (hash (macro-cpxnum-imag obj)))))

  (hash obj))

(def (symbolic? obj)
  (or (symbol? obj) (keyword? obj)))

(def (symbolic-hash obj)
  (##symbol-hash obj))

(def (string-hash obj)
  (##string=?-hash obj))

(def (immediate-hash obj)
  (##type-cast obj (macro-type-fixnum)))

(defsyntax (deftable stx)
  (syntax-case stx ()
    ((_ name hash eq)
     #'(deftable name hash eq hash))
    ((_ name hash eq fast-hash)
     (with-syntax ((make        (stx-identifier #'name "make-" #'name))
                   (make/lock   (stx-identifier #'name "make-" #'name "/lock"))
                   (ref         (stx-identifier #'name #'name "-ref"))
                   (ref/lock    (stx-identifier #'name #'name "-ref/lock"))
                   (__set       (stx-identifier #'name "__" #'name "-set!"))
                   (set         (stx-identifier #'name #'name "-set!"))
                   (set/lock    (stx-identifier #'name #'name "-set!/lock"))
                   (__update    (stx-identifier #'name "__" #'name "-update!"))
                   (update      (stx-identifier #'name #'name "-update!"))
                   (update/lock (stx-identifier #'name #'name "-update!/lock"))
                   (delete      (stx-identifier #'name #'name "-delete!"))
                   (delete/lock (stx-identifier #'name #'name "-delete!/lock")))
       #'(begin
           (def (make (size-hint #f) (seed 0))
             (make-raw-table size-hint hash eq seed))
           (def (make/lock (size-hint #f) (seed 0))
             (make-raw-table/lock size-hint hash eq seed))
           (def (ref tab key default)
             (let ((table (&raw-table-table tab))
                   (seed (&raw-table-seed tab)))
               (__table-ref table seed fast-hash eq key default)))
           (def (ref/lock tab key default)
             (do-raw-table-lock tab
                (ref tab key default)))
           (def (__set tab key value)
             (let ((table (&raw-table-table tab))
                   (seed (&raw-table-seed tab)))
               (__table-set! table seed fast-hash eq key value
                             (lambda ()      ; insert
                               (set! (&raw-table-free tab) (fx- (&raw-table-free tab) 1))
                               (set! (&raw-table-count tab) (fx+ (&raw-table-count tab) 1)))
                             (lambda ()      ; ressurect
                               (set! (&raw-table-count tab) (fx+ (&raw-table-count tab) 1))))))
           (def (set tab key value)
             (when (fx< (&raw-table-free tab)
                        (fxarithmetic-shift-right (vector-length (&raw-table-table tab)) 2))
               (__raw-table-rehash! tab))
             (__set tab key value))
           (def (set/lock tab key value)
             (do-raw-table-lock tab
               (set tab key value)))
           (def (__update tab key update default)
             (let ((table (&raw-table-table tab))
                   (seed (&raw-table-seed tab)))
               (__table-update! tab table seed fast-hash eq key update default
                                (lambda ()   ; insert
                                  (set! (&raw-table-free tab) (fx- (&raw-table-free tab) 1))
                                  (set! (&raw-table-count tab) (fx+ (&raw-table-count tab) 1)))
                                (lambda ()   ; ressurect
                                  (set! (&raw-table-count tab) (fx+ (&raw-table-count tab) 1)))
                                set)))
           (def (update tab key update default)
             (when (fx< (&raw-table-free tab)
                        (fxarithmetic-shift-right (vector-length (&raw-table-table tab)) 2))
               (__raw-table-rehash! tab))
             (__update tab key update default))
           (def (update/lock tab key update default)
             (do-raw-table-lock tab
               (update tab key update default)))
           (def (delete tab key)
             (let ((table (&raw-table-table tab))
                   (seed (&raw-table-seed tab)))
               (__table-del! table seed fast-hash eq key
                             (lambda ()
                               (set! (&raw-table-count tab) (fx- (&raw-table-count tab) 1))))))
           (def (delete/lock tab key)
             (do-raw-table-lock tab
               (delete tab key))))))))

;; eq-table
(deftable eq-table
  eq-hash eq?)
;; eqv-table
(deftable eqv-table
  eqv-hash eqv?)
;;; symbolic-table: symbols or keywords (inlines Gambit ##symbol-hash directly)
(deftable symbolic-table
  symbolic-hash eq? ##symbol-hash)
;;; string-table: strings (inlines Gambit ##string=?-hash directly)
(deftable string-table
  string-hash ##string=? ##string=?-hash)
;;; immediate-table: non mem allocated objects
(deftable immediate-table
  immediate-hash eq?)

;;; table implementation; open addressing, power-of-2 bitmask quadratic probing
;;; Invariant (`inv_BitmaskProbeMatchesModuloOracle`): `table` length `size` is
;;; always a power of 2 >= 8, so:
;;;   start = ((h << 1) & (size - 2)) == ((h mod (size/2)) << 1)
;;;   probe_i = (probe_{i-1} + 2*i) & (size - 1) == (start + i*(i+1)) mod size
(def unused-obj
  (values (macro-unused-obj)))

(defrules probe-step ()
  ((_ probe i mask)
   (fxand (fx+ probe (fxarithmetic-shift-left i 1)) mask)))

(defrules __table-ref ()
  ((_ table seed hash test key default-value)
   (let* ((h     (fxxor (hash key) seed))
          (size  (vector-length table))
          (mask  (fx- size 1))
          (start (fxand (fxarithmetic-shift-left h 1) (fx- size 2))))
     (let loop ((probe start) (i 1))
       (let (k (vector-ref table probe))
         (cond
          ((eq? k (macro-unused-obj))
           default-value)
          ((eq? k (macro-deleted-obj))
           (loop (probe-step probe i mask) (fx+ i 1)))
          ((test key k)
           (vector-ref table (fx+ probe 1)))
          (else
           (loop (probe-step probe i mask) (fx+ i 1)))))))))

(defrules __table-set! ()
  ((_ table seed hash test key value inserted ressurected)
   (let* ((h     (fxxor (hash key) seed))
          (size  (vector-length table))
          (mask  (fx- size 1))
          (start (fxand (fxarithmetic-shift-left h 1) (fx- size 2))))
     (let loop ((probe start) (i 1) (deleted #f))
       (let (k (vector-ref table probe))
         (cond
          ((eq? k (macro-unused-obj))
           (if deleted
             (begin
               (vector-set! table deleted key)
               (vector-set! table (fx+ deleted 1) value)
               (ressurected))
             (begin
               (vector-set! table probe key)
               (vector-set! table (fx+ probe 1) value)
               (inserted))))
          ((eq? k (macro-deleted-obj))
           (loop (probe-step probe i mask) (fx+ i 1) (or deleted probe)))
          ((test key k)
           (vector-set! table probe key)
           (vector-set! table (fx+ probe 1) value))
          (else
           (loop (probe-step probe i mask) (fx+ i 1) deleted))))))))

(defrules __table-update! ()
  ((_ tab table seed hash test key update default inserted ressurected fallback-set!)
   (let* ((h     (fxxor (hash key) seed))
          (size  (vector-length table))
          (mask  (fx- size 1))
          (start (fxand (fxarithmetic-shift-left h 1) (fx- size 2)))
          (saved-count (&raw-table-count tab))
          (saved-free  (&raw-table-free tab)))
     (let loop ((probe start) (i 1) (deleted #f))
       (let (k (vector-ref table probe))
         (cond
          ((eq? k (macro-unused-obj))
           (let (val (update default))
             (cond
              ((not (and (eq? table (&raw-table-table tab))
                         (fx= saved-count (&raw-table-count tab))
                         (fx= saved-free (&raw-table-free tab))
                         (eq? (vector-ref table probe) (macro-unused-obj))
                         (or (not deleted)
                             (eq? (vector-ref table deleted) (macro-deleted-obj)))))
               (fallback-set! tab key val))
              (deleted
               (vector-set! table deleted key)
               (vector-set! table (fx+ deleted 1) val)
               (ressurected))
              (else
               (vector-set! table probe key)
               (vector-set! table (fx+ probe 1) val)
               (inserted)))))
          ((eq? k (macro-deleted-obj))
           (loop (probe-step probe i mask) (fx+ i 1) (or deleted probe)))
          ((test key k)
           (let (val (update (vector-ref table (fx+ probe 1))))
             (if (and (eq? table (&raw-table-table tab))
                      (fx= saved-count (&raw-table-count tab))
                      (fx= saved-free (&raw-table-free tab))
                      (eq? (vector-ref table probe) k))
               (begin
                 (vector-set! table probe key)
                 (vector-set! table (fx+ probe 1) val))
               (fallback-set! tab key val))))
          (else
           (loop (probe-step probe i mask) (fx+ i 1) deleted))))))))

(defrules __table-del! ()
  ((_ table seed hash test key deleted)
   (let* ((h     (fxxor (hash key) seed))
          (size  (vector-length table))
          (mask  (fx- size 1))
          (start (fxand (fxarithmetic-shift-left h 1) (fx- size 2))))
     (let loop ((probe start) (i 1))
       (let (k (vector-ref table probe))
         (cond
          ((eq? k (macro-unused-obj))
           (void))
          ((eq? k (macro-deleted-obj))
           (loop (probe-step probe i mask) (fx+ i 1)))
          ((test key k)
           (vector-set! table probe (macro-deleted-obj))
           (vector-set! table (fx+ probe 1) (macro-absent-obj))
           (deleted))
          (else
           (loop (probe-step probe i mask) (fx+ i 1)))))))))

;;; gc tables -- specialized eq? tables that use gambit's gchts directly
;;; Note: we keep two separate tables, a gcht for memory allocated objects
;;  and an immediate-table for immediate objects, as gcht don't seem to work with
;;  mixed keys. The immediate table is lazily allocated
(def __gc-table::t.id 'gerbil#__gc-table::t)

(def __gc-table::t
  (##structure ##type-type              ; type
               __gc-table::t.id         ; id
               'gc-table                ; name
               26       ; flags: extensible | concrete | nongenerative
               #f       ; super
               '#(gcht 5 #f immediate 5 #f lock 5 #f)))

(def __gc-table-loads '#f64(.45 .6363961030678927 .9))

(def (&gc-table-gcht tab)
  (##unchecked-structure-ref tab 1 __gc-table::t 'gc-table-gcht))
(def (&gc-table-immediate tab)
  (##unchecked-structure-ref tab 2 __gc-table::t 'gc-table-immediate))
(def (&gc-table-lock tab)
  (##unchecked-structure-ref tab 3 __gc-table::t 'gc-table-lock))
(def (&gc-table-gcht-set! tab val)
  (##unchecked-structure-set! tab val 1 __gc-table::t 'gc-table-gcht-set!))
(def (&gc-table-immediate-set! tab val)
  (##unchecked-structure-set! tab val 2 __gc-table::t 'gc-table-immediate-set!))
(def (&gc-table-lock-set! tab val)
  (##unchecked-structure-set! tab val 3 __gc-table::t 'gc-table-lock-set!))

(def (make-gc-table size-hint (klass __gc-table::t) (flags 0) (lock #f))
  (let (gcht (__gc-table-new (if (fixnum? size-hint) size-hint 16) flags))
    (##structure klass gcht #f (ensure-lock lock))))

(def (make-gc-table/lock size-hint (klass __gc-table::t) (flags 0))
  (make-gc-table size-hint klass flags (__make-inline-lock)))

(defrule (do-gc-table-lock tab expr)
  (__do-inline-lock! (&gc-table-lock tab) expr))

(defrule (+gc-table-slot-gcht+) 1)
(defrule (+gc-table-slot-immediate+) 2)

;; Verify named slot macros against __gc-table::t's runtime field descriptor vector.
(let ((fields (##type-fields __gc-table::t)))
  (unless (and (eq? (vector-ref fields (fx* (fx- (+gc-table-slot-gcht+) 1) 3)) 'gcht)
               (eq? (vector-ref fields (fx* (fx- (+gc-table-slot-immediate+) 1) 3)) 'immediate))
    (error "gc-table slot offset mismatch" fields)))

(def (__gc-table-gcht-acquire tab)
  (__atomic-struct-ref tab (+gc-table-slot-gcht+) (__memory-order-code acquire)))

(def (__gc-table-immediate-acquire tab)
  (__atomic-struct-ref tab (+gc-table-slot-immediate+) (__memory-order-code acquire)))

(def (__gc-table-immediate tab)
  (let ((cur (__gc-table-immediate-acquire tab)))
    (if cur
      cur
      (let* ((cand (make-immediate-table #f 0))
             (prev (__atomic-struct-cas! tab (+gc-table-slot-immediate+) #f cand (__memory-order-code acquire-release))))
        (if prev prev cand)))))

(def (__gc-table-new size flags)
  (let* ((flags
          (fxand flags (fxnot (macro-gc-hash-table-flag-need-rehash))))
         (flags
          (fxior flags (macro-gc-hash-table-flag-mem-alloc-keys)))
         (gcht
          (##gc-hash-table-allocate size flags __gc-table-loads)))
    gcht))

(def (__gc-table-e tab)
  (declare (not interrupts-enabled))
  (let loop ()
    (let ((gcht (__gc-table-gcht-acquire tab)))
      (if (fx= 0
               (fxand
                (macro-gc-hash-table-flags gcht)
                (macro-gc-hash-table-flag-need-rehash)))
        gcht
        (begin
          (__gc-table-rehash! tab gcht)
          (loop))))))

(def (__gc-table-rehash! tab (old-table (__gc-table-gcht-acquire tab)))
  (let* ((new-table (##gc-hash-table-resize! old-table __gc-table-loads))
         (gcht (##gc-hash-table-rehash! old-table new-table)))
    (__atomic-struct-cas! tab (+gc-table-slot-gcht+) old-table gcht (__memory-order-code acquire-release))
    (__gc-table-gcht-acquire tab)))

(def (gc-table-ref tab key default)
  (declare (not interrupts-enabled))
  (cond
   ((##mem-allocated? key)
    (let (gcht (__gc-table-e tab))
      (let (value (##gc-hash-table-ref gcht key))
        (if (eq? value (macro-unused-obj))
          default
          value))))
   ((__gc-table-immediate-acquire tab)
    => (lambda (immediate)
         (immediate-table-ref immediate key default)))
   (else default)))

(def (gc-table-ref/lock tab key default)
  (do-gc-table-lock tab
    (gc-table-ref tab key default)))

(def (gc-table-set! tab key value)
  (declare (not interrupts-enabled))
  (if (##mem-allocated? key)
    (let (gcht (__gc-table-e tab))
      (when (##gc-hash-table-set! gcht key value)
        (__gc-table-rehash! tab)
        (gc-table-set! tab key value)))
    (immediate-table-set! (__gc-table-immediate tab) key value)))

(def (gc-table-set/lock! tab key value)
  (do-gc-table-lock tab
    (gc-table-set! tab key value)))

(def (gc-table-update! tab key update default)
  (if (##mem-allocated? key)
    (let (value (gc-table-ref tab key default))
      (gc-table-set! tab key (update value)))
    (immediate-table-update! (__gc-table-immediate tab) key update default)))

(def (gc-table-update!/lock tab key update default)
  (do-gc-table-lock tab
    (gc-table-update! tab key update default)))

(def (gc-table-delete! tab key)
  (declare (not interrupts-enabled))
  (cond
   ((##mem-allocated? key)
    (let (gcht (__gc-table-e tab))
      (when (##gc-hash-table-set! gcht key (macro-absent-obj))
        (__gc-table-rehash! tab)
        (gc-table-delete! tab key))))
   ((__gc-table-immediate-acquire tab)
    => (lambda (immediate)
         (immediate-table-delete! immediate key)))))

(def (gc-table-delete!/lock tab key)
  (do-gc-table-lock tab
    (gc-table-delete! tab key)))

(def (gc-table-for-each tab proc)
  (declare (not interrupts-enabled))
  ;; mem allocated first
  (let (gcht (__gc-table-e tab))
    (##gc-hash-table-for-each proc gcht))
  ;; immediates next
  (cond
   ((__gc-table-immediate-acquire tab) =>
    (lambda (immediate)
      (raw-table-for-each immediate proc)))))

(def (gc-table-for-each/lock tab proc)
  (do-gc-table-lock tab
    (gc-table-for-each tab proc)))

(def (table-new tab (size-hint #f))
  (unless (table? tab)
    (error "table-new: expected table" tab))
  (def loads (macro-table-loads tab))
  (make-table
   size: (or size-hint 16)
   init: (macro-table-init tab)
   weak-keys: (fx< 0 (fxand (macro-table-flags tab) (macro-gc-hash-table-flag-weak-keys)))
   weak-values: (fx< 0 (fxand (macro-table-flags tab) (macro-gc-hash-table-flag-weak-vals)))
   test: (macro-table-test tab)
   hash: (macro-table-hash tab)
   min-load: (##f64vector-ref loads 0)
   max-load: (##f64vector-ref loads 2)))

(def (gc-table-new tab (size-hint #f))
  (make-gc-table (if (eq? size-hint #t)
                   (macro-gc-hash-table-count (__gc-table-e tab))
                   size-hint)
                 (##structure-type tab)
                 (macro-gc-hash-table-flags (__gc-table-gcht-acquire tab))
                 (and (&gc-table-lock tab) #t)))

(def (gc-table-copy tab)
  (let ((result (gc-table-new tab #t)))
    (gc-table-for-each tab (lambda (k v) (gc-table-set! result k v)))
    result))

(def (gc-table-copy/lock tab)
  (do-gc-table-lock tab
    (gc-table-copy tab)))

(def (gc-table-clear! tab)
  (let* ((gcht (__gc-table-e tab))
         (new-table
          (__gc-table-new 16 (macro-gc-hash-table-flags gcht))))
    (__atomic-struct-set! tab (+gc-table-slot-gcht+) new-table (__memory-order-code release))
    (__atomic-struct-set! tab (+gc-table-slot-immediate+) #f (__memory-order-code release))))

(def (gc-table-clear!/lock tab)
  (do-gc-table-lock tab
    (gc-table-clear! tab)))

(def (gc-table-length tab)
  (let (gcht (__gc-table-e tab))
    (fx+ (macro-gc-hash-table-count gcht)
         (cond
          ((__gc-table-immediate-acquire tab) => &raw-table-count)
          (else 0)))))

(def (gc-table-length/lock tab)
  (do-gc-table-lock tab
    (gc-table-length tab)))

;;; object->eq-hash
(def __object-eq-hash-lock (__make-inline-lock))
(def __object-eq-hash-next 0)
(def __object-eq-hash
  (make-gc-table 1024 __gc-table::t (macro-gc-hash-table-flag-weak-keys)))

(def (__object->eq-hash/global obj)
  (declare (not interrupts-enabled))
  ;; Serialize both lookup and insert under __object-eq-hash-lock: gc-table-ref
  ;; may trigger __gc-table-rehash! after GC, which is unsafe without the lock.
  (__do-inline-lock! __object-eq-hash-lock
    (let (val (gc-table-ref __object-eq-hash obj #f))
      (if val
        val
        (let (h (fxand __object-eq-hash-next (macro-max-fixnum32)))
          (set! __object-eq-hash-next (or (##fx+? __object-eq-hash-next 1) 0))
          (gc-table-set! __object-eq-hash obj h)
          h)))))

(cond-expand
 (gerbil-smp
  (extern ##current-processor-id)
  (def __object-eq-hash-shards 64)
  (def __object-eq-hash-caches
    (make-vector __object-eq-hash-shards #f))
  ;; Pad each per-processor inline lock to 256 bytes (32 words on 64-bit,
  ;; >1.6x Apple Silicon 128B L2 cache line) to eliminate inter-core false sharing.
  (def __object-eq-hash-cache-locks
    (let (v (make-vector __object-eq-hash-shards #f))
      (let lp ((i 0))
        (when (fx< i __object-eq-hash-shards)
          (vector-set! v i (make-vector 32 #f))
          (lp (fx+ i 1))))
      v))

  (def (__object->eq-hash obj)
    (declare (not interrupts-enabled))
    (let* ((pid (fxand (##current-processor-id) 63))
           (lk (vector-ref __object-eq-hash-cache-locks pid))
           (hit
            (__do-inline-lock! lk
              (let (cache (__atomic-slot-load __object-eq-hash-caches pid (__memory-order-code acquire)))
                (if cache
                  (gc-table-ref cache obj #f)
                  #f)))))
      (if hit
        hit
        (let (h (__object->eq-hash/global obj))
          (__do-inline-lock! lk
            (let (cache
                  (or (__atomic-slot-load __object-eq-hash-caches pid (__memory-order-code acquire))
                      (let (c (make-gc-table 256 __gc-table::t
                                             (macro-gc-hash-table-flag-weak-keys)))
                        (__atomic-slot-exchange! __object-eq-hash-caches pid c (__memory-order-code release))
                        c)))
              (gc-table-set! cache obj h)))
          h)))))
 (else
  (def (__object->eq-hash obj)
    (__object->eq-hash/global obj))))
