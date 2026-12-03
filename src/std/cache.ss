;;; -*- Gerbil -*-
;;; © vyzo
;;; cache management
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

;; The global cache -- it is a registry of all (standard) caches in the process
(defstruct (GlobalCache Cache)
  ((caches   :- :list))
  final: #t)

(def __global-cache
  (GlobalCache '/sys/cache (SpinLock) []))

(def (global-cache-size)
  => :fixnum
  ;; Snapshot the immutable registry list under global.lock, then iterate
  ;; without holding the outer spinlock across child cache locks / dispatch.
  (let ((caches
         (using (global __global-cache : GlobalCache)
           (do-with-spin-lock global.lock :- :list
             global.caches))))
    (for/fold (r 0) (cache caches)
      (fx+ r (__cache-size cache)))))

(def (global-cache-flush!)
  => :void
  (let ((caches
         (using (global __global-cache : GlobalCache)
           (do-with-spin-lock global.lock :- :list
             global.caches))))
    (for (cache caches)
      (__cache-flush! cache))))

(def (global-cache-register! (cache : Cache))
  => :void
  (let ((cell (cons cache [])))
    (using (global __global-cache : GlobalCache)
      (do-with-spin-lock global.lock
        (##set-cdr! cell global.caches)
        (set! global.caches cell)))))

;; object caches
(def DEFAULT-OBJECT-CACHE-SIZE 128)

(defstruct (ObjectCache Cache)
  ((objects  :- :list)
   (size     :- :fixnum)
   (max-size :- :fixnum)
   (new      :- :procedure)
   (reset!   :- :procedure))
  final: #t)

(def (object-cache-size (cache : ObjectCache))
  => :fixnum
  (:- (struct-atomic-ref ObjectCache cache size acquire) :fixnum))

;; Zero-___POLL, zero-allocation spinlock critical sections for ObjectCache.
;; All atomic slot updates use release ordering paired with lock-free acquire
;; pre-checks/size reads, eliminating C23 data races and async interrupt leaks.
(def (%object-cache-flush-locked! cache)
  (declare (not safe) (not interrupts-enabled))
  (using (cache :- ObjectCache)
    (let ((lk cache.lock))
      (spin-lock! lk)
      (struct-atomic-set! ObjectCache cache objects [] release)
      (struct-atomic-set! ObjectCache cache size 0 release)
      (spin-unlock! lk))))

(def (object-cache-flush! (cache : ObjectCache))
  => :void
  (%object-cache-flush-locked! cache)
  (void))

(implement CacheOps ObjectCache
  (size   __object-cache-size)
  (flush! __object-cache-flush!))

(def (%object-cache-pop-locked! cache)
  (declare (not safe) (not interrupts-enabled))
  (using (cache :- ObjectCache)
    (let ((lk cache.lock))
      (spin-lock! lk)
      (let ((objs (struct-atomic-ref ObjectCache cache objects acquire)))
        (if (##null? objs)
          (begin
            (spin-unlock! lk)
            absent-obj)
          (let ((obj (##car objs))
                (sz (:- (struct-atomic-ref ObjectCache cache size acquire) :fixnum)))
            (struct-atomic-set! ObjectCache cache objects (##cdr objs) release)
            (struct-atomic-set! ObjectCache cache size (##fx- sz 1) release)
            (spin-unlock! lk)
            obj))))))

(def (object-cache-try-get (cache : ObjectCache))
  (if (##null? (struct-atomic-ref ObjectCache cache objects acquire))
    absent-obj
    (%object-cache-pop-locked! cache)))

(def (object-cache-get (cache : ObjectCache))
  (let (cached (object-cache-try-get cache))
    (if (eq? cached absent-obj)
      (cache.new)
      cached)))

(def (%object-cache-push-locked! cache cell)
  (declare (not safe) (not interrupts-enabled))
  (using (cache :- ObjectCache)
    (let ((lk cache.lock))
      (spin-lock! lk)
      (let ((sz (:- (struct-atomic-ref ObjectCache cache size acquire) :fixnum)))
        (when (##fx< sz cache.max-size)
          (##set-cdr! cell (struct-atomic-ref ObjectCache cache objects acquire))
          (struct-atomic-set! ObjectCache cache objects cell release)
          (struct-atomic-set! ObjectCache cache size (##fx+ sz 1) release)))
      (spin-unlock! lk))))

(def (object-cache-put! (cache : ObjectCache) o)
  => :void
  (when (fx< (:- (struct-atomic-ref ObjectCache cache size acquire) :fixnum)
             cache.max-size)
    (cache.reset! o)
    (%object-cache-push-locked! cache (cons o [])))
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
           (object-cache-size cache))
         (global-cache-register! cache))))
  ((_ cache name klass new reset!)
   #'(defobject-cache cache name klass new reset! DEFAULT-OBJECT-CACHE-SIZE))
  ((_ name klass new reset!)
   #'(defobject-cache name name klass new reset! DEFAULT-OBJECT-CACHE-SIZE)))
