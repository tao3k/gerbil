;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Sharded ObjectCache and GlobalCache concurrency, ownership, and capacity tests
(import :std/cache
        :std/error
        :std/iter
        :std/sync/atomic
        :std/sync/spinlock
        :std/test)
(export cache-test)

(defstruct TestItem
  ((id    :- :fixnum)
   (in-use :- AtomicFxBox)
   (resets :- AtomicFxBox))
  final: #t)

(def (make-test-item (id :- :fixnum))
  => TestItem
  (TestItem id (make-atomic-fxbox 0) (make-atomic-fxbox 0)))

(def cache-test
  (test-suite "ObjectCache and GlobalCache"
    (test-case "exact capacity bounds across edge max-size values and initial seeding"
      (for (cap '(0 1 2 3 5 7 8 15 16 64))
        (let* ((created (make-atomic-fxbox 0))
               (seeded  (map make-test-item (iota (fx+ cap 4))))
               (oc (ObjectCache 'test/cap (SpinLock) seeded (length seeded) cap
                                (lambda ()
                                  (make-test-item (atomic-fxbox-fetch-add! created 1 'relaxed)))
                                (lambda ((it :- TestItem))
                                  (atomic-fxbox-fetch-add! it.resets 1 'relaxed)))))
          (check (ObjectCache-size oc) => cap)
          ;; Pop all seeded items; next pop must invoke `new`.
          (let (popped (for/collect (_ (in-range cap)) (object-cache-get oc)))
            (check (ObjectCache-size oc) => 0)
            (check (atomic-fxbox-ref created 'relaxed) => 0)
            (let (fresh (object-cache-get oc))
              (check (atomic-fxbox-ref created 'relaxed) => 1)
              ;; Push more than `cap` items back; size must never exceed `cap`.
              (for (it (cons fresh popped))
                (object-cache-put! oc it))
              (for (extra (map make-test-item (iota 16)))
                (object-cache-put! oc extra))
              (check (ObjectCache-size oc) => cap)
              (object-cache-flush! oc)
              (check (ObjectCache-size oc) => 0))))))

    (test-case "exception in reset! leaves shard unlocked and cache usable"
      (let* ((fail? #t)
             (oc (ObjectCache 'test/reset-exn (SpinLock) [] 0 8
                              (lambda () (make-test-item 1))
                              (lambda (_)
                                (when fail?
                                  (error "reset failed"))))))
        (let (it (object-cache-get oc))
          (check-exception (object-cache-put! oc it) Error?)
          (check (ObjectCache-size oc) => 0)
          (set! fail? #f)
          (object-cache-put! oc it)
          (check (ObjectCache-size oc) => 1)
          (check-eq? (object-cache-get oc) it)
          (check (ObjectCache-size oc) => 0))))

    (test-case "asymmetric cross-thread producer/consumer steal and spill"
      (let* ((cap 32)
             (created (make-atomic-fxbox 0))
             (oc (ObjectCache 'test/asymmetric (SpinLock) [] 0 cap
                              (lambda ()
                                (make-test-item (atomic-fxbox-fetch-add! created 1 'relaxed)))
                              void)))
        ;; Dedicated producers fill every shard (forcing neighbor spills).
        (let (producers
              (for/collect (p (in-range 4))
                (spawn
                 (lambda ()
                   (for (i (in-range 16))
                     (object-cache-put! oc (make-test-item (fx+ (fx* p 100) i))))
                   'ok))))
          (for (th producers) (check (thread-join! th) => 'ok)))
        (check (ObjectCache-size oc) => cap)
        ;; Dedicated consumers drain all cached objects (forcing neighbor steals)
        ;; with zero calls to `new` while items remain cached.
        (let* ((seen (make-vector cap #f))
               (idx  (make-atomic-fxbox 0))
               (consumers
                (for/collect (_ (in-range 4))
                  (spawn
                   (lambda ()
                     (for (_ (in-range (fxquotient cap 4)))
                       (let ((it (object-cache-get oc))
                             (k  (atomic-fxbox-fetch-add! idx 1 'relaxed)))
                         (vector-set! seen k it)))
                     'ok)))))
          (for (th consumers) (check (thread-join! th) => 'ok))
          (check (atomic-fxbox-ref created 'acquire) => 0)
          (check (ObjectCache-size oc) => 0)
          ;; Every stolen object must be distinct (no duplicate pop across shards).
          (let (tbl (make-hash-table-eq))
            (for (it (in-vector seen))
              (check (TestItem? it) => #t)
              (check (hash-key? tbl it) => #f)
              (hash-put! tbl it #t))))))

    (test-case "8-thread SMP exclusive ownership and concurrent flush linearizability"
      (let* ((cap 24)
             (next-id (make-atomic-fxbox 0))
             (oc (ObjectCache 'test/smp-own (SpinLock) [] 0 cap
                              (lambda ()
                                (make-test-item (atomic-fxbox-fetch-add! next-id 1 'relaxed)))
                              (lambda ((it :- TestItem))
                                (atomic-fxbox-fetch-add! it.resets 1 'relaxed))))
             (stop (make-atomic-fxbox 0))
             (flusher
              (spawn
               (lambda ()
                 (let lp ()
                   (when (fx= (atomic-fxbox-ref stop 'acquire) 0)
                     (object-cache-flush! oc)
                     (thread-yield!)
                     (lp)))
                 'ok)))
             (workers
              (for/collect (_ (in-range 8))
                (spawn
                 (lambda ()
                   (for (_ (in-range 400))
                     (let ((it (:- (object-cache-get oc) TestItem)))
                       ;; Exclusive ownership check: CAS 0 -> 1 must always see 0!
                       (unless (fx= (atomic-fxbox-compare-and-swap! it.in-use 0 1 'acquire-release) 0)
                         (error "duplicate ObjectCache ownership" it.id))
                       ;; Release before returning to cache.
                       (unless (fx= (atomic-fxbox-compare-and-swap! it.in-use 1 0 'release) 1)
                         (error "corrupted ObjectCache ownership" it.id))
                       (object-cache-put! oc it)))
                   'ok)))))
        (for (th workers)
          (check (thread-join! th) => 'ok))
        (atomic-fxbox-set! stop 1 'release)
        (check (thread-join! flusher) => 'ok)
        (let (sz (ObjectCache-size oc))
          (check (and (fx>= sz 0) (fx<= sz cap)) => #t))
        (object-cache-flush! oc)
        (check (ObjectCache-size oc) => 0)))))
