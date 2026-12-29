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

;; Lock-free SRFI-230 Treiber-stack object cache: zero spinlock contention on
;; get/put/flush, and new/reset! callbacks run completely outside critical sections.
(def DEFAULT-OBJECT-CACHE-SIZE 128)

(defstruct (ObjectCache Cache)
  ((head     :- AtomicBox)
   (count    :- AtomicFxBox)
   (max-size :- :fixnum)
   (new      :- :procedure)
   (reset!   :- :procedure))
  constructor: :init!
  final: #t)

(defmethod {:init! ObjectCache}
  (lambda (self (name : :symbol) (lock : SpinLock)
                (objects : List) (size : :fixnum) (max-size : :fixnum)
                (new : :procedure) (reset! : :procedure))
    (set! self.name name)
    (set! self.lock lock)
    (set! self.head (make-atomic-box objects))
    (set! self.count (make-atomic-fxbox size))
    (set! self.max-size max-size)
    (set! self.new new)
    (set! self.reset! reset!)))

(def (ObjectCache-size (cache : ObjectCache))
  => :fixnum
  (fxmax 0 (atomic-fxbox-ref cache.count)))

(def (object-cache-flush! (cache : ObjectCache))
  => :void
  (let (old (atomic-box-swap! cache.head []))
    (when (pair? old)
      (let (n (length (:- old List)))
        (atomic-fxbox-/fetch! cache.count n))))
  (void))

(implement CacheOps ObjectCache
  (size   __ObjectCache-size)
  (flush! __object-cache-flush!))

(def (object-cache-get (cache : ObjectCache))
  (let (box cache.head)
    (let loop ()
      (let (cur (atomic-box-ref box))
        (if (pair? cur)
          (let (next (cdr cur))
            (if (eq? (atomic-box-compare-and-swap! box cur next) cur)
              (begin
                (atomic-fxbox-/fetch! cache.count 1)
                (car cur))
              (begin
                (atomic-pause!)
                (loop))))
          (cache.new))))))

(def (object-cache-put! (cache : ObjectCache) o)
  => :void
  (let ((cbox cache.count)
        (max-sz cache.max-size))
    (when (fx< (atomic-fxbox-ref cbox) max-sz)
      ;; Reserve a slot before running reset! / pushing so count never exceeds max-size.
      (let reserve ()
        (let (n (atomic-fxbox-ref cbox))
          (when (fx< n max-sz)
            (if (fx= (atomic-fxbox-compare-and-swap! cbox n (fx1+ n)) n)
              (let (pushed? #f)
                (unwind-protect
                  (begin
                    (cache.reset! o)
                    (let ((hbox cache.head)
                          (node (cons o [])))
                      (let push ()
                        (let (cur (atomic-box-ref hbox))
                          (set-cdr! node cur)
                          (if (eq? (atomic-box-compare-and-swap! hbox cur node) cur)
                            (set! pushed? #t)
                            (begin
                              (atomic-pause!)
                              (push)))))))
                  (unless pushed?
                    (atomic-fxbox-/fetch! cbox 1))))
              (begin
                (atomic-pause!)
                (reserve))))))))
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
