;;; -*- Gerbil -*-
;;; © vyzo
;;; cache management (per-processor 128B-padded sharded ObjectCache, zero-alloc fast path)
;;;
;;; Formally verified in verification/gambit-smp-formal/gerbil/smp-sync-and-caches/
;;; (Lean 4 unbounded capacity/ownership proofs, Quint aggressive 2M steps, CBMC --mm pso).
(import :std/interface
        :std/iter
        :std/sync/atomic
        :std/sync/spinlock)
(export #t)

(defstruct Cache
  ((name :- :symbol)
   (lock :- SpinLock)))

(interface CacheOps
  (size)  => :fixnum
  (flush!) => :void
  ;; TODO mem-usage
  )

(defcall-interface-method CacheOps flush!
  (__cache-flush! cache))

(defcall-interface-method CacheOps size
  (__cache-size cache)
  :- :fixnum)

;; The global cache -- it is a registry of all (standard) caches in the process.
;; Uses a lock-free CoW AtomicBox list for wait-free size/flush snapshots.
(defstruct (GlobalCache Cache)
  ((caches :- AtomicBox))
  final: #t)

(def __global-cache
  (GlobalCache '/sys/cache (SpinLock) (make-atomic-box [])))

(def (global-cache-size)
  => :fixnum
  (using (global __global-cache : GlobalCache)
    (for/fold (r 0) (cache (:- (atomic-box-ref global.caches) List))
      (fx+ r (__cache-size cache)))))

(def (global-cache-flush!)
  => :void
  (using (global __global-cache : GlobalCache)
    (for (cache (:- (atomic-box-ref global.caches) List))
      (__cache-flush! cache))))

(def (global-cache-register! (cache : Cache))
  => :void
  (using (global __global-cache : GlobalCache)
    (let (box global.caches)
      (let loop ()
        (let (cur (atomic-box-ref box))
          (unless (eq? (atomic-box-compare-and-swap! box cur (cons cache cur)) cur)
            (atomic-pause!)
            (loop)))))))

;; Per-processor 128B-padded sharded object cache:
;;   - Each shard holds a 128B-padded SpinLock, a preallocated fixed-capacity vector,
;;     and an exact top index (`0 <= top <= cap`), with `sum(cap) == max-size`.
;;   - Local VP hit executes in 0 B/op (zero cons/closure allocation, zero false sharing)
;;     and clears vacated vector slots immediately (zero GC retention).
;;   - Asymmetric cross-VP producer/consumer workloads balance via circular neighbor
;;     steal-on-miss and spill-on-full.
;;   - `new` and `reset!` callbacks always run completely outside all shard locks.
(def DEFAULT-OBJECT-CACHE-SIZE 128)

(def %CACHE-MISS (vector 'object-cache-miss))
(def %CACHE-BUSY (vector 'object-cache-busy))

;; 128B-padded per-VP shard: 16 slots (>= 128 bytes on 64-bit) ensure distinct
;; `%CacheShard` structs never share a 128B cache line when mutating `top`.
(defstruct %CacheShard
  ((lk    :- AtomicBox)  ; 128B-padded owner box (migration-safe per-shard lock)
   (items :- :vector)
   (top   :- :fixnum)
   (cap   :- :fixnum)
   (_p0   :- :fixnum) (_p1  :- :fixnum) (_p2  :- :fixnum) (_p3  :- :fixnum)
   (_p4   :- :fixnum) (_p5  :- :fixnum) (_p6  :- :fixnum) (_p7  :- :fixnum)
   (_p8   :- :fixnum) (_p9  :- :fixnum) (_p10 :- :fixnum) (_p11 :- :fixnum))
  final: #t)

(def (%oc-next-pow2 (n :- :fixnum))
  => :fixnum
  (let lp ((p 1 :- :fixnum))
    => :fixnum
    (if (fx>= p n) p (lp (fxarithmetic-shift-left p 1)))))

(def (%oc-prev-pow2 (n :- :fixnum))
  => :fixnum
  (let lp ((p 1 :- :fixnum))
    => :fixnum
    (let ((p2 (fxarithmetic-shift-left p 1)))
      (if (fx> p2 n) p (lp p2)))))

(def (%oc-shard-count (max-size :- :fixnum))
  => :fixnum
  (cond-expand
    (gerbil-smp
     (let ((vp (##current-vm-processor-count)))
       (if (or (fx<= vp 1) (fx<= max-size 1))
         1
         (let ((want (%oc-next-pow2 (if (fx> vp 4) vp 4)))
               (cap-pow2 (%oc-prev-pow2 max-size)))
           (if (fx< cap-pow2 want) cap-pow2 want)))))
    (else 1)))

(defstruct (ObjectCache Cache)
  ((shards   :- :vector)
   (mask     :- :fixnum)
   (max-size :- :fixnum)
   (new      :- :procedure)
   (reset!   :- :procedure))
  constructor: :init!
  final: #t)

(defmethod {:init! ObjectCache}
  (lambda (self (name : :symbol) (lock : SpinLock)
                (objects : List) (size : :fixnum) (max-size : :fixnum)
                (new : :procedure) (reset! : :procedure))
    (let* ((max-sz (if (fx> max-size 0) max-size 0))
           (ns (%oc-shard-count max-sz))
           (shards (make-vector ns #f))
           (base (fxquotient max-sz ns))
           (rem  (fxremainder max-sz ns)))
      (let lp ((i 0))
        (when (fx< i ns)
          (let ((cap (if (fx< i rem) (fx+ base 1) base)))
            (##vector-set! shards i
              (%CacheShard (make-padded-atomic-box #f)
                           (make-vector cap #f)
                           0
                           cap
                           0 0 0 0 0 0 0 0 0 0 0 0)))
          (lp (fx+ i 1))))
      ;; Seed any initial objects across shards without exceeding exact capacity.
      (let seed ((rest objects) (si 0))
        (when (pair? rest)
          (let ((sh (:- (##vector-ref shards si) %CacheShard)))
            (if (fx< sh.top sh.cap)
              (begin
                (##vector-set! sh.items sh.top (car rest))
                (set! sh.top (fx+ sh.top 1))
                (seed (cdr rest) (fxand (fx+ si 1) (fx- ns 1))))
              (when (fx< (fx+ si 1) ns)
                (seed rest (fx+ si 1)))))))
      (set! self.name name)
      (set! self.lock lock)
      (set! self.shards shards)
      (set! self.mask (fx- ns 1))
      (set! self.max-size max-sz)
      (set! self.new new)
      (set! self.reset! reset!))))

(definline (%oc-local-idx (mask :- :fixnum))
  (cond-expand
    (gerbil-smp
     (if (fx= mask 0) 0 (fxand (processor-id (current-processor)) mask)))
    (else 0)))

;; Zero-allocation interrupt-safe per-shard pop.
;; Interrupts are masked ONLY across the non-allocating acquire-CAS / vector-ref /
;; slot-clear / release-CAS window; contention backoff yields with interrupts enabled.
(def (%shard-try-pop! (sh :- %CacheShard))
  (let ((lk sh.lk) (self (current-thread)))
    (let loop ((spin 0))
      (let ((res
             (let ()
               (declare (not interrupts-enabled))
               (if (and (not (atomic-box-ref lk 'relaxed))
                        (not (atomic-box-compare-and-swap! lk #f self 'acquire)))
                 (let* ((t sh.top)
                        (obj (if (fx> t 0)
                               (let* ((nt (fx- t 1))
                                      (items sh.items)
                                      (v (##vector-ref items nt)))
                                 (##vector-set! items nt #f)
                                 (set! sh.top nt)
                                 v)
                               %CACHE-MISS)))
                   (atomic-box-compare-and-swap! lk self #f 'release)
                   obj)
                 %CACHE-BUSY))))
        (if (eq? res %CACHE-BUSY)
          (if (fx< spin 10)
            (begin
              (cond-expand
                (gerbil-smp (atomic-pause!))
                (else (##thread-yield!)))
              (loop (fx+ spin 1)))
            (begin
              (##thread-yield!)
              (loop 0)))
          res)))))

;; Zero-allocation interrupt-safe per-shard push. Returns #t if stored, #f if full.
(def (%shard-try-push! (sh :- %CacheShard) o)
  => :boolean
  (let ((lk sh.lk) (self (current-thread)))
    (let loop ((spin 0))
      => :boolean
      (let ((res
             (let ()
               (declare (not interrupts-enabled))
               (if (and (not (atomic-box-ref lk 'relaxed))
                        (not (atomic-box-compare-and-swap! lk #f self 'acquire)))
                 (let* ((t sh.top)
                        (ok? (if (fx< t sh.cap)
                               (begin
                                 (##vector-set! sh.items t o)
                                 (set! sh.top (fx+ t 1))
                                 #t)
                               #f)))
                   (atomic-box-compare-and-swap! lk self #f 'release)
                   ok?)
                 %CACHE-BUSY))))
        (if (eq? res %CACHE-BUSY)
          (if (fx< spin 10)
            (begin
              (cond-expand
                (gerbil-smp (atomic-pause!))
                (else (##thread-yield!)))
              (loop (fx+ spin 1)))
            (begin
              (##thread-yield!)
              (loop 0)))
          (:- res :boolean))))))

(def (%shard-flush! (sh :- %CacheShard))
  => :void
  (let ((lk sh.lk) (self (current-thread)))
    (let loop ((spin 0))
      (let ((done?
             (let ()
               (declare (not interrupts-enabled))
               (if (and (not (atomic-box-ref lk 'relaxed))
                        (not (atomic-box-compare-and-swap! lk #f self 'acquire)))
                 (let ((items sh.items) (t sh.top))
                   (let clr ((i 0))
                     (when (fx< i t)
                       (##vector-set! items i #f)
                       (clr (fx+ i 1))))
                   (set! sh.top 0)
                   (atomic-box-compare-and-swap! lk self #f 'release)
                   #t)
                 #f))))
        (unless done?
          (if (fx< spin 10)
            (begin
              (cond-expand
                (gerbil-smp (atomic-pause!))
                (else (##thread-yield!)))
              (loop (fx+ spin 1)))
            (begin
              (##thread-yield!)
              (loop 0)))))))
  (void))

(def (ObjectCache-size (cache : ObjectCache))
  => :fixnum
  (let* ((shards cache.shards)
         (ns (vector-length shards)))
    (let lp ((i 0 :- :fixnum) (sum 0 :- :fixnum))
      => :fixnum
      (if (fx< i ns)
        (let ((sh (:- (##vector-ref shards i) %CacheShard)))
          (lp (fx+ i 1) (fx+ sum sh.top)))
        sum))))

(def (object-cache-flush! (cache : ObjectCache))
  => :void
  (let* ((shards cache.shards)
         (ns (vector-length shards)))
    (let lp ((i 0))
      (when (fx< i ns)
        (%shard-flush! (:- (##vector-ref shards i) %CacheShard))
        (lp (fx+ i 1)))))
  (void))

(implement CacheOps ObjectCache
  (size   __ObjectCache-size)
  (flush! __object-cache-flush!))

(def (object-cache-get (cache : ObjectCache))
  (let* ((shards cache.shards)
         (mask cache.mask)
         (idx (%oc-local-idx mask))
         (local (:- (##vector-ref shards idx) %CacheShard))
         (v (%shard-try-pop! local)))
    (if (not (eq? v %CACHE-MISS))
      v
      ;; Local shard empty: probe neighbor shards to handle asymmetric P/C & VP migration.
      (let ((ns (fx+ mask 1)))
        (when (fx> ns 1)
          (atomic-fence 'acquire))
        (let probe ((k 1))
          (if (fx< k ns)
            (let ((sh (:- (##vector-ref shards (fxand (fx+ idx k) mask)) %CacheShard)))
              (if (fx> sh.top 0)
                (let ((sv (%shard-try-pop! sh)))
                  (if (not (eq? sv %CACHE-MISS))
                    sv
                    (probe (fx+ k 1))))
                (probe (fx+ k 1))))
            (cache.new)))))))

(def (object-cache-put! (cache : ObjectCache) o)
  => :void
  (when (fx> cache.max-size 0)
    (let* ((shards cache.shards)
           (mask cache.mask)
           (ns (fx+ mask 1))
           (idx (%oc-local-idx mask))
           (local (:- (##vector-ref shards idx) %CacheShard)))
      (if (fx< local.top local.cap)
        (begin
          (cache.reset! o)
          (unless (%shard-try-push! local o)
            ;; Local shard raced full; spill to first neighbor with spare capacity.
            (let spill ((k 1))
              (when (fx< k ns)
                (let ((sh (:- (##vector-ref shards (fxand (fx+ idx k) mask)) %CacheShard)))
                  (unless (and (fx< sh.top sh.cap) (%shard-try-push! sh o))
                    (spill (fx+ k 1))))))))
        ;; Local shard full; scan neighbors before calling reset!.
        (let scan ((k 1))
          (when (fx< k ns)
            (let ((sh (:- (##vector-ref shards (fxand (fx+ idx k) mask)) %CacheShard)))
              (if (fx< sh.top sh.cap)
                (begin
                  (cache.reset! o)
                  (unless (%shard-try-push! sh o)
                    (let spill2 ((j (fx+ k 1)))
                      (when (fx< j ns)
                        (let ((sh2 (:- (##vector-ref shards (fxand (fx+ idx j) mask)) %CacheShard)))
                          (unless (and (fx< sh2.top sh2.cap) (%shard-try-push! sh2 o))
                            (spill2 (fx+ j 1))))))))
                (scan (fx+ k 1)))))))))
  (void))

(defsyntax-case defobject-cache ()
  ((_ cache name klass new reset! max-size)
   (and (identifier? #'cache)
        (syntax-local-runtime-type-info? #'klass))
   (with-identifiers
       ((get    #'cache #'cache ".get")
        (put!   #'cache #'cache ".put!")
        (flush! #'cache #'cache ".flush!")
        (size   #'cache #'cache ".size"))
     #'(begin
         (def cache
           (ObjectCache 'name (SpinLock) [] 0
                        (: max-size :fixnum)
                        (: new      :procedure)
                        (: reset!   :procedure)))
         (def (get)
           => klass
           (: (object-cache-get cache) klass))
         (def (put! (o : klass))
           => :void
           (object-cache-put! cache o))
         (def (flush!)
           => :void
           (object-cache-flush! cache))
         (def (size)
           => :fixnum
           (ObjectCache-size cache))
         (global-cache-register! cache))))
  ((_ name klass new reset!)
   #'(defobject-cache name klass new reset! DEFAULT-OBJECT-CACHE-SIZE)))
