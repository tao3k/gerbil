;;; -*- Gerbil -*-
;;; © vyzo
;;; serialization interned representation
(import :gerbil/runtime/util
        :std/interface
        :std/cache
        :std/sync/atomic
        :std/sync/mutex-guard
        :std/sync/spinlock
        :std/io/interface
        :std/io/bio/api)
(export #t)

;; Immutable singly-linked bucket node for wait-free symbol/keyword lookup.
;; Never mutated after construction; readers traverse `next` safely across
;; concurrent prepends, 2x geometric CoW resizes, and `CacheOps::flush!`.
(defstruct %SymNode
  ((sym  :- :t)
   (repr :- :t)
   (next :- :t))
  final: #t)

;; Immutable-geometry bucket table snapshot published via release/acquire on
;; `InternedReprCache.root`. Buckets only accept atomic release prepends of
;; fresh `%SymNode`s while active; resize and `flush!` always allocate a brand
;; new `%SymBucketTable` without mutating any previous snapshot.
(defstruct %SymBucketTable
  ((buckets :- :vector)
   (mask    :- :fixnum)
   (count   :- :fixnum))
  final: #t)

(def +initial-sym-bucket-count+ 256)

(def (%make-sym-bucket-table (cap :- :fixnum))
  => %SymBucketTable
  (%SymBucketTable (make-vector cap #f) (fx- cap 1) 0))

(defstruct (InternedReprCache Cache)
  ((root :- %SymBucketTable)
   (mx   :- :mutex))
  final: #t)

;; Per-symbol serialized representations. Each slot transitions monotonically
;; from `#f` to an immutable `:u8vector` via release/acquire atomic CAS so
;; concurrent readers on weak-memory CPUs (ARM64) never observe torn bytes.
(defstruct interned-symbolic-repr
  ((format        :- :u8vector)
   (format/quote  :- :u8vector)
   (format/string :- :u8vector))
  final: #t)

(def (%interned-cache-size (self :- InternedReprCache))
  => :fixnum
  (let ((tab (struct-atomic-ref InternedReprCache self root acquire)))
    (:- (struct-atomic-ref %SymBucketTable tab count acquire) :fixnum)))

(def (%interned-cache-flush! (self :- InternedReprCache))
  => :void
  (with-owned-mutex-wait self.mx
    (let ((fresh (%make-sym-bucket-table +initial-sym-bucket-count+)))
      (struct-atomic-set! InternedReprCache self root fresh release)))
  (void))

(implement CacheOps InternedReprCache
  (size   %interned-cache-size)
  (flush! %interned-cache-flush!))

(def __interned-symbolic-repr
  (InternedReprCache 'sys/serde/interned
                     (SpinLock)
                     (%make-sym-bucket-table +initial-sym-bucket-count+)
                     (make-mutex 'sys/serde/interned)))

(global-cache-register! __interned-symbolic-repr)

;; Wait-free hot-path lookup: zero SpinLock/Mutex, zero allocation, acquire
;; loads paired with writer release stores (Model 32 `cow_interned_cache.qnt`).
(def (%sym-cache-ref (cache :- InternedReprCache) obj)
  (declare (not safe))
  (let* ((tab (struct-atomic-ref InternedReprCache cache root acquire))
         (buckets (%SymBucketTable-buckets tab))
         (idx (##fxand (##symbol-hash obj) (%SymBucketTable-mask tab))))
    (let loop ((node (__atomic-slot-load buckets idx (__memory-order-code acquire))))
      (if node
        (if (##eq? (%SymNode-sym node) obj)
          (%SymNode-repr node)
          (loop (%SymNode-next node)))
        #f))))

;; Cold-path locked lookup inside `cache.mx` (plain vector reads safe because
;; this thread owns all mutations to `tab`).
(def (%sym-table-find-locked (tab :- %SymBucketTable) obj)
  (declare (not safe))
  (let* ((buckets (%SymBucketTable-buckets tab))
         (idx (##fxand (##symbol-hash obj) (%SymBucketTable-mask tab))))
    (let loop ((node (##vector-ref buckets idx)))
      (if node
        (if (##eq? (%SymNode-sym node) obj)
          (%SymNode-repr node)
          (loop (%SymNode-next node)))
        #f))))

;; Cold-path 2x geometric CoW resize: builds and populates a brand-new
;; `%SymBucketTable` (with fresh immutable `%SymNode` chains) BEFORE release-
;; publishing it to `cache.root`, leaving the old snapshot untouched for any
;; concurrent wait-free readers still traversing it.
(def (%sym-table-grow-and-insert! (cache :- InternedReprCache)
                                  (old-tab :- %SymBucketTable)
                                  obj
                                  (repr :- interned-symbolic-repr))
  (declare (not safe))
  (let* ((old-buckets (%SymBucketTable-buckets old-tab))
         (old-len (##vector-length old-buckets))
         (new-len (##fx* old-len 2))
         (new-mask (##fx- new-len 1))
         (new-buckets (make-vector new-len #f))
         (copied 0))
    (let bucket-lp ((i 0))
      (when (##fx< i old-len)
        (let node-lp ((node (##vector-ref old-buckets i)))
          (when node
            (let* ((sym (%SymNode-sym node))
                   (r (%SymNode-repr node))
                   (nidx (##fxand (##symbol-hash sym) new-mask)))
              (##vector-set! new-buckets nidx
                             (%SymNode sym r (##vector-ref new-buckets nidx)))
              (set! copied (##fx+ copied 1))
              (node-lp (%SymNode-next node)))))
        (bucket-lp (##fx+ i 1))))
    (let ((nidx (##fxand (##symbol-hash obj) new-mask)))
      (##vector-set! new-buckets nidx
                     (%SymNode obj repr (##vector-ref new-buckets nidx))))
    (let ((new-tab (%SymBucketTable new-buckets new-mask (##fx+ copied 1))))
      (struct-atomic-set! InternedReprCache cache root new-tab release))
    repr))

;; Insert `obj -> repr` under owned `cache.mx`. Returns the canonical
;; `interned-symbolic-repr` for `obj` (either an existing peer-inserted entry
;; or the newly published `repr`).
(def (%sym-cache-get-or-insert! (cache :- InternedReprCache)
                                obj
                                (new-repr :- interned-symbolic-repr))
  (with-owned-mutex-wait cache.mx
    (let ((tab (struct-atomic-ref InternedReprCache cache root acquire)))
      (cond
       ((%sym-table-find-locked tab obj)
        => identity)
       (else
        (let* ((buckets (%SymBucketTable-buckets tab))
               (cap (vector-length buckets))
               (cnt (:- (struct-atomic-ref %SymBucketTable tab count acquire) :fixnum)))
          (if (fx>= cnt cap)
            (%sym-table-grow-and-insert! cache tab obj new-repr)
            (let* ((idx (fxand (##symbol-hash obj) (%SymBucketTable-mask tab)))
                   (head (vector-ref buckets idx))
                   (node (%SymNode obj new-repr head)))
              (__atomic-slot-exchange! buckets idx node (__memory-order-code release))
              (struct-atomic-fx-set! %SymBucketTable tab count (fx+ cnt 1) release)
              new-repr))))))))

;; Specialized wait-free slot readers & release-CAS slot publishers.
;; Keeps all MOP atomic operations encapsulated inside `:std/serde/interned`.
(defrule (def-interned-slot-ops get-name put-name slot bytes-id init-expr)
  (begin
    (def (get-name obj)
      (let ((repr (%sym-cache-ref __interned-symbolic-repr obj)))
        (and repr
             (struct-atomic-ref interned-symbolic-repr repr slot acquire))))
    (def (put-name obj (bytes-id :- :u8vector))
      (let ((repr (%sym-cache-ref __interned-symbolic-repr obj)))
        (if repr
          (begin
            (struct-atomic-cas! interned-symbolic-repr repr slot #f bytes-id acquire-release)
            bytes-id)
          (let* ((cand init-expr)
                 (canon (%sym-cache-get-or-insert! __interned-symbolic-repr obj cand)))
            (unless (eq? canon cand)
              (struct-atomic-cas! interned-symbolic-repr canon slot #f bytes-id acquire-release))
            bytes-id))))))

(def-interned-slot-ops %interned-repr-get-format %interned-repr-put-format!
  format bytes (interned-symbolic-repr bytes #f #f))
(def-interned-slot-ops %interned-repr-get-format/quote %interned-repr-put-format/quote!
  format/quote bytes (interned-symbolic-repr #f bytes #f))
(def-interned-slot-ops %interned-repr-get-format/string %interned-repr-put-format/string!
  format/string bytes (interned-symbolic-repr #f #f bytes))

(defsyntax-case do-write-interned-symbolic ()
  ((_ writer obj write-method slot)
   (with-identifiers ((writer.write       #'writer #'writer ".write")
                      (buffer             '$buffer)
                      (buffer.write-method #'buffer #'buffer "." #'write-method)
                      (get-slot           #'slot "%interned-repr-get-" #'slot)
                      (put-slot!          #'slot "%interned-repr-put-" #'slot "!"))
     #'(cond
        ((get-slot obj)
         => (lambda ((bytes :- :u8vector))
              => :fixnum
              (writer.write bytes)))
        (else
         (using (buffer (open-buffered-writer #f very-small-buffer-size)
                        :- BufferedWriter)
           (buffer.write-method obj)
           (let ((bytes (get-memory-output-u8vector buffer)))
             (put-slot! obj bytes)
             (writer.write bytes))))))))
