;;; -*- Gerbil -*-
;;; The parts of table.ss for the js target, which it includes.

;; there are no type tags or pointers to hash in js
(def (eq-hash obj)
  (cond
   ((fixnum? obj)
    (fxand obj (macro-max-fixnum32)))
   ((symbolic? obj)
    (symbolic-hash obj))
   (else
    (__eq-hash obj))))

(def (procedure-hash obj)
  (__eq-hash obj))

;; a js Map compares keys by identity, which is eq?, so it handles both memory
;; allocated and immediate keys. Keys are held strongly, regardless of flags,
;; because a WeakMap can be neither iterated nor keyed with immediates.
(defrule (__js-map)
  (##inline-host-expression "new Map()"))
(defrule (__js-map-ref map key default)
  (##inline-host-expression "(@1@.has(@2@) ? @1@.get(@2@) : @3@)" map key default))
(defrule (__js-map-set! map key value)
  (##inline-host-statement "@1@.set(@2@, @3@);" map key value))

(def (__gc-table-new size flags)
  (__js-map))

(def (gc-table-ref tab key default)
  (__js-map-ref (&gc-table-gcht tab) key default))

(def (gc-table-set! tab key value)
  (__js-map-set! (&gc-table-gcht tab) key value))

(def (gc-table-update! tab key update default)
  (gc-table-set! tab key (update (gc-table-ref tab key default))))

(def (gc-table-delete! tab key)
  (##inline-host-statement "@1@.delete(@2@);" (&gc-table-gcht tab) key))

(def (gc-table-for-each tab proc)
  ;; iterate over a snapshot of the keys, as proc may modify the table
  (let* ((keys (##inline-host-expression "Array.from(@1@.keys())" (&gc-table-gcht tab)))
         (len (vector-length keys)))
    (let loop ((i 0))
      (when (fx< i len)
        (let* ((key (vector-ref keys i))
               (value (gc-table-ref tab key (macro-absent-obj))))
          (unless (eq? value (macro-absent-obj))
            (proc key value)))
        (loop (fx+ i 1))))))

(def (gc-table-new tab (size-hint #f))
  (make-gc-table size-hint (##structure-type tab) 0 (and (&gc-table-lock tab) #t)))

(def (gc-table-clear! tab)
  (set! (&gc-table-gcht tab) (__js-map)))

(def (gc-table-length tab)
  (##inline-host-expression "@1@.size" (&gc-table-gcht tab)))

;; a WeakMap, so that we don't leak hashed objects; it can't be keyed with
;; js primitives, which go to a separate map.
(def __object-eq-hash
  (##inline-host-expression "new WeakMap()"))
(def __primitive-eq-hash
  (##inline-host-expression "new Map()"))

(def (__object->eq-hash obj)
  (let* ((tab (if (##inline-host-expression
                   "((typeof @1@ === 'object' && @1@ !== null) || typeof @1@ === 'function')"
                   obj)
                __object-eq-hash
                __primitive-eq-hash))
         (val (__js-map-ref tab obj #f)))
    (or val
        (let (h __object-eq-hash-next)
          (set! __object-eq-hash-next (or (##fx+? h 1) 0))
          (__js-map-set! tab obj h)
          h))))
