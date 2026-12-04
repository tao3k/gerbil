;;; -*- Gerbil -*-
;;; © vyzo
;;; buffered io related caches
(import :gerbil/runtime/util
        :std/error
        :std/interface
        :std/iter
        :std/cache
        :std/sync/spinlock)
(export #t)
(declare (not safe))

(defstruct (ExptCache Cache)
  ((expts :- :vector))
  final: #t)

(implement CacheOps ExptCache
  (size
   (lambda (self)
     (do-with-spin-lock self.lock :- :fixnum
       (let (expts self.expts)
         (for/fold (r 0) (i (in-range (vector-length expts)))
           (if (immediate? (__atomic-slot-load expts i (__memory-order-code relaxed)))
             r
             (fx+ r 1)))))))
  (flush!
   (lambda (self)
     (do-with-spin-lock self.lock
       (let (expts self.expts)
         (for (i (in-range (vector-length expts)))
           (let (e (__atomic-slot-load expts i (__memory-order-code relaxed)))
             (unless (immediate? e)
               (__atomic-slot-exchange! expts i #f (__memory-order-code release))))))))))

(def __expt-cache
  (ExptCache '/system/cache/bio/expt (SpinLock) (make-vector 64 #f)))

(global-cache-register! __expt-cache)

(def (expt-cache.get (len :- :fixnum))
  => :integer
  (using (cache __expt-cache :- ExptCache)
    (let (expts cache.expts)
      (if (and (fx> len 0) (fx<= len (vector-length expts)))
        (let* ((index (fx- len 1))
               (cached (__atomic-slot-load expts index (__memory-order-code acquire))))
          (if cached
            (:- cached :integer)
            (let (e (expt 2 len))
              (do-with-spin-lock cache.lock :- :integer
                (let (cur (__atomic-slot-load expts index (__memory-order-code relaxed)))
                  (if cur
                    (:- cur :integer)
                    (begin
                      (__atomic-slot-exchange! expts index e (__memory-order-code release))
                      e)))))))
        (expt 2 len)))))

(def BUFFER-CACHE-SHARDS     16)
(def BUFFER-CACHE-SHARD-MASK 15)

;; 256-byte (32-word) cache-line-isolated fixed-array buffer shard layout:
;;   shard[0]     = inline atomic spinlock owner (#f or owning thread; reuses
;;                  gerbil/runtime/util __inline-lock-slow! safepoint slow path)
;;   shard[1]     = atomic fixnum top (0..cap, acquire/release paired)
;;   shard[2]     = immutable fixnum cap
;;   shard[3]     = immutable preallocated u8vector slots vector (length cap)
;;   shard[4]     = immutable fixnum bucket-size
;;   shard[5..31] = 216-byte trailing cache-line isolation padding (>1.6x 128B
;;                  Apple Silicon L2 cache line, eliminating inter-shard false
;;                  sharing even across GC compaction).
;; Zero heap allocation on both buffer-cache.put! and buffer-cache.get hits.
(defrule (+SHARD-LOCK+)  0)
(defrule (+SHARD-TOP+)   1)
(defrule (+SHARD-CAP+)   2)
(defrule (+SHARD-SLOTS+) 3)
(defrule (+SHARD-BSIZE+) 4)
(defrule (+SHARD-WORDS+) 32)

(def (%make-buffer-shard (cap :- :fixnum) (bucket-size :- :fixnum))
  (let ((slots (make-vector cap #f))
        (shard (make-vector (+SHARD-WORDS+) #f)))
    (##vector-set! shard (+SHARD-TOP+) 0)
    (##vector-set! shard (+SHARD-CAP+) cap)
    (##vector-set! shard (+SHARD-SLOTS+) slots)
    (##vector-set! shard (+SHARD-BSIZE+) bucket-size)
    shard))

(def (%buffer-shard-size (shard :- :vector))
  => :fixnum
  (:- (__atomic-fx-load shard (+SHARD-TOP+) (__memory-order-code acquire)) :fixnum))

;; Zero-___POLL, zero-allocation locked pop/push/flush helpers (verified by Layer 1 Rule 3n).
(def (%buffer-shard-try-pop-locked! shard)
  (declare (not safe) (not interrupts-enabled))
  (let ((self (##current-thread)))
    (unless (##not (__atomic-slot-cas! shard (+SHARD-LOCK+) #f self (__memory-order-code acquire)))
      (__inline-lock-slow! shard #f 10))
    (let ((top (:- (__atomic-fx-load shard (+SHARD-TOP+) (__memory-order-code relaxed)) :fixnum)))
      (if (##fx= top 0)
        (begin
          (__atomic-slot-cas! shard (+SHARD-LOCK+) self #f (__memory-order-code release))
          absent-obj)
        (let* ((new-top (##fx- top 1))
               (slots (##vector-ref shard (+SHARD-SLOTS+)))
               (buf (##vector-ref slots new-top)))
          (##vector-set! slots new-top #f)
          (__atomic-fx-store! shard (+SHARD-TOP+) new-top (__memory-order-code release))
          (__atomic-slot-cas! shard (+SHARD-LOCK+) self #f (__memory-order-code release))
          buf)))))

(def (%buffer-shard-push-locked! shard buf)
  (declare (not safe) (not interrupts-enabled))
  (let ((self (##current-thread)))
    (unless (##not (__atomic-slot-cas! shard (+SHARD-LOCK+) #f self (__memory-order-code acquire)))
      (__inline-lock-slow! shard #f 10))
    (let ((top (:- (__atomic-fx-load shard (+SHARD-TOP+) (__memory-order-code relaxed)) :fixnum))
          (cap (:- (##vector-ref shard (+SHARD-CAP+)) :fixnum)))
      (when (##fx< top cap)
        (let ((slots (##vector-ref shard (+SHARD-SLOTS+))))
          (##vector-set! slots top buf)
          (__atomic-fx-store! shard (+SHARD-TOP+) (##fx+ top 1) (__memory-order-code release)))))
    (__atomic-slot-cas! shard (+SHARD-LOCK+) self #f (__memory-order-code release))
    #!void))

(def (%buffer-shard-flush-locked! shard)
  (declare (not safe) (not interrupts-enabled))
  (let ((self (##current-thread)))
    (unless (##not (__atomic-slot-cas! shard (+SHARD-LOCK+) #f self (__memory-order-code acquire)))
      (__inline-lock-slow! shard #f 10))
    (let ((top (:- (__atomic-fx-load shard (+SHARD-TOP+) (__memory-order-code relaxed)) :fixnum))
          (slots (##vector-ref shard (+SHARD-SLOTS+))))
      (let clear ((i 0))
        (when (##fx< i top)
          (##vector-set! slots i #f)
          (clear (##fx+ i 1))))
      (__atomic-fx-store! shard (+SHARD-TOP+) 0 (__memory-order-code release)))
    (__atomic-slot-cas! shard (+SHARD-LOCK+) self #f (__memory-order-code release))
    #!void))

(definline (%buffer-shard-try-get (shard :- :vector))
  (if (##fx= (:- (__atomic-fx-load shard (+SHARD-TOP+) (__memory-order-code acquire)) :fixnum) 0)
    absent-obj
    (%buffer-shard-try-pop-locked! shard)))

(definline (%buffer-shard-put! (shard :- :vector) (buf :- :u8vector) (size :- :fixnum))
  (when (##fx< (:- (__atomic-fx-load shard (+SHARD-TOP+) (__memory-order-code acquire)) :fixnum)
               (:- (##vector-ref shard (+SHARD-CAP+)) :fixnum))
    (let ((bsize (:- (##vector-ref shard (+SHARD-BSIZE+)) :fixnum)))
      (when (##fx> size bsize)
        (u8vector-shrink! buf bsize)))
    (%buffer-shard-push-locked! shard buf)))

(defstruct (BufferCache Cache)
  ((caches         :- :vector)
   (max-cache-size :- :fixnum))
  final: #t)

(implement CacheOps BufferCache
  (size
   (lambda (self)
     (let (caches self.caches)
       (for/fold (r 0) (i (in-range (vector-length caches)))
         (let (shards (__atomic-slot-load caches i (__memory-order-code acquire)))
           (if shards
             (let (sv (:- shards :vector))
               (for/fold (r r) (s (in-range (vector-length sv)))
                 (let (sh (__atomic-slot-load sv s (__memory-order-code acquire)))
                   (if sh
                     (fx+ r (%buffer-shard-size (:- sh :vector)))
                     r))))
             r))))))
  (flush!
   (lambda (self)
     (let (caches self.caches)
       (for (i (in-range (vector-length caches)))
         (let (shards (__atomic-slot-load caches i (__memory-order-code acquire)))
           (when shards
             (let (sv (:- shards :vector))
               (for (s (in-range (vector-length sv)))
                 (let (sh (__atomic-slot-load sv s (__memory-order-code acquire)))
                   (when sh
                     (let ((shard (:- sh :vector)))
                       (when (fx> (%buffer-shard-size shard) 0)
                         (%buffer-shard-flush-locked! shard))))))))))))))

(def __buffer-cache
  (BufferCache '/system/cache/bio/buffer (SpinLock)
               (make-vector 64 #f)
               DEFAULT-OBJECT-CACHE-SIZE))

(global-cache-register! __buffer-cache)

(def (buffer-cache.get (size : :fixnum))
  => :u8vector
  (cond
   ((fx> size 0)
    ;; Ceiling bucket without shifting a capacity beyond the fixnum range.
    (let (bucket (integer-length (fx- size 1)))
      (using (cache __buffer-cache :- BufferCache)
        (let (caches cache.caches)
          (cond
           ((and (fx< bucket (vector-length caches))
                 (__atomic-slot-load caches bucket (__memory-order-code acquire)))
            => (lambda ((shards :- :vector))
                 => :u8vector
                 (let* ((start (fxand (##current-processor-id) BUFFER-CACHE-SHARD-MASK))
                        (local (__atomic-slot-load shards start (__memory-order-code acquire)))
                        (hit (if local
                               (%buffer-shard-try-get (:- local :vector))
                               absent-obj)))
                   (if (not (eq? hit absent-obj))
                     (:- hit :u8vector)
                     ;; Local shard missed or empty: steal from sibling shards before
                     ;; allocating to preserve reuse across green-thread migrations.
                     (let loop ((off 1))
                       => :u8vector
                       (if (fx< off BUFFER-CACHE-SHARDS)
                         (let* ((idx (fxand (fx+ start off) BUFFER-CACHE-SHARD-MASK))
                                (sh (__atomic-slot-load shards idx (__memory-order-code acquire))))
                           (if sh
                             (let (got (%buffer-shard-try-get (:- sh :vector)))
                               (if (eq? got absent-obj)
                                 (loop (fx+ off 1))
                                 (:- got :u8vector)))
                             (loop (fx+ off 1))))
                         (make-u8vector (if (fx< bucket 60) (fxshift 1 bucket) size))))))))
           (else
            (make-u8vector size)))))))
   ((fxzero? size)
    #u8())
   (else
    (raise-bad-argument buffer-cache.get "nonnegative fixnum" size))))

(def (buffer-cache.put! (buf : :u8vector))
  => :void
  (let (size (u8vector-length buf))
    (unless (fxzero? size)
      ;; Only cache buffers that can hold the bucket's full capacity.
      (let* ((bucket (fx- (integer-length size) 1))
             (bucket-size (fxshift 1 bucket)))
        (using (cache __buffer-cache :- BufferCache)
          (let (caches cache.caches)
            (when (fx< bucket (vector-length caches))
              (let* ((shards
                      (:- (or (__atomic-slot-load caches bucket (__memory-order-code acquire))
                              (do-with-spin-lock cache.lock
                                (or (__atomic-slot-load caches bucket (__memory-order-code relaxed))
                                    (let (sv (make-vector BUFFER-CACHE-SHARDS #f))
                                      (__atomic-slot-exchange! caches bucket sv (__memory-order-code release))
                                      sv))))
                          :vector))
                     (shard-idx (fxand (##current-processor-id) BUFFER-CACHE-SHARD-MASK))
                     (shard
                      (:- (or (__atomic-slot-load shards shard-idx (__memory-order-code acquire))
                              (do-with-spin-lock cache.lock
                                (or (__atomic-slot-load shards shard-idx (__memory-order-code relaxed))
                                    (let (sh (%make-buffer-shard
                                              (fxmax 16 (fxquotient cache.max-cache-size 4))
                                              bucket-size))
                                      (__atomic-slot-exchange! shards shard-idx sh (__memory-order-code release))
                                      sh))))
                          :vector)))
                (%buffer-shard-put! shard buf size)))))))))

(def very-small-buffer-size 256)
(def small-buffer-size      1024)
(def default-buffer-size    32768)

(def (get-u8vector-buffer buffer-or-size)
  => :u8vector
  (cond
   ((fixnum? buffer-or-size)
    (buffer-cache.get buffer-or-size))
   ((u8vector? buffer-or-size)
    buffer-or-size)
   (else
    (raise-bad-argument make-u8vector-buffer "fixnum or u8vector" buffer-or-size))))
