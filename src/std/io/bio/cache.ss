;;; -*- Gerbil -*-
;;; © vyzo
;;; buffered io related caches
(import :std/error
        :std/interface
        :std/iter
        :std/cache
        :std/sync/spinlock)
(export #t)
(declare (not safe))

(def (expt-cache.get (len :~ fx>=0? :- :fixnum))
  => :integer
  ;; Signed codecs use 2^bits and 2^(bits-1). Embed the common powers as constants.
  (def powers (@eval (list->vector (map (lambda (n) (arithmetic-shift 1 n)) (iota 65)))))
  (if (< len (vector-length powers))
    (:- (vector-ref powers len) :integer)
    (arithmetic-shift 1 len)))

;; The signed codecs express the byte width in bits using a fixnum shift.
(def signed-byte-width? (in-range-inclusive? 1 (fxarithmetic-shift-right (##greatest-fixnum) 3)))

(defstruct (BufferCache Cache)
  ((caches         :- :vector)
   (max-cache-size :- :fixnum))
  final: #t)

(implement CacheOps BufferCache
  (size
   (lambda (self)
     (do-with-spin-lock self.lock :- :fixnum
       (for/fold (r 0) (cache (in-vector self.caches) when cache :- ObjectCache)
         (fx+ r (__cache-size cache))))))
  (flush!
   (lambda (self)
     (do-with-spin-lock self.lock
       (for (cache (in-vector self.caches) when cache :- ObjectCache)
         (__cache-flush! cache))))))

(def __buffer-cache-bucket-count (integer-length (##greatest-fixnum)))

(def __buffer-cache
  (BufferCache '/system/cache/bio/buffer (SpinLock)
               (make-vector __buffer-cache-bucket-count #f)
               DEFAULT-OBJECT-CACHE-SIZE))

(global-cache-register! __buffer-cache)

;; On a cold miss above the largest power-of-two fixnum, allocate exactly size.
(def (__buffer-cache-allocation-size (size :- :fixnum) (bucket :- :fixnum))
  (if (fx< bucket __buffer-cache-bucket-count) (fxshift 1 bucket) size))

;; Return a working buffer with capacity at least size. Its length can be larger.
;; Hot-path lookup is wait-free on cache.caches and lock-free inside ObjectCache.
(def (buffer-cache.get (size : :fixnum))
  => :u8vector
  (cond
   ((fx> size 0)
    ;; Ceiling bucket without shifting a capacity beyond the fixnum range.
    (let (bucket (integer-length (fx- size 1)))
      (using (cache __buffer-cache :- BufferCache)
        (let (ocache (and (fx< bucket (vector-length cache.caches))
                          (vector-ref cache.caches bucket)))
          (if ocache
            (:- (object-cache-get (:- ocache ObjectCache)) :u8vector)
            (make-u8vector (__buffer-cache-allocation-size size bucket)))))))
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
          (when (fx< bucket (vector-length cache.caches))
            (let (ocache
                  (or (vector-ref cache.caches bucket)
                      (do-with-spin-lock cache.lock
                        (or (vector-ref cache.caches bucket)
                            (let (oc (ObjectCache
                                      (make-symbol "system/cache/bio/buffer/" bucket-size)
                                      (SpinLock)
                                      []
                                      0
                                      cache.max-cache-size
                                      (lambda () (make-u8vector bucket-size))
                                      (lambda ((b :- :u8vector))
                                        (when (fx> (u8vector-length b) bucket-size)
                                          (u8vector-shrink! b bucket-size)))))
                              (vector-set! cache.caches bucket oc)
                              oc)))))
              (object-cache-put! (:- ocache ObjectCache) buf))))))))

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
