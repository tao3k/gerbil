;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Buffered IO cache capacity and ownership tests
(import :std/cache
        :std/error
        :std/iter
        :std/sync/atomic
        :std/sync/spinlock
        :std/test
        ./cache)
(export cache-test)

;; Flush only the buffer cache.
(defrule (with-empty-buffer-cache body ...)
  (begin
    (CacheOps-flush! (make-CacheOps __buffer-cache))
    (unwind-protect
      (begin body ...)
      (CacheOps-flush! (make-CacheOps __buffer-cache)))))

(def cache-test
  (test-suite "BIO caches"
    (test-case "cached powers and the wide-exponent fallback"
      (check (expt-cache.get 0) => 1)
      (check-eq? (expt-cache.get 64) (expt-cache.get 64))
      (for (bits '(1 7 8 63 64 65 127 128))
        (check (expt-cache.get bits) => (expt 2 bits)))
      (check-exception (expt-cache.get -1) contract-violation-error?))

    (test-case "cold 13-byte request stays in the 16-byte bucket on return"
      ;; Flushing an ObjectCache leaves its bucket installed.
      (using (cache __buffer-cache :- BufferCache)
        (let* ((slot (:- (vector-ref cache.caches 4) AtomicBox))
               (previous (do-with-spin-lock cache.lock
                           (begin0 (atomic-box-ref slot 'acquire)
                             (atomic-box-set! slot #f 'release)))))
          (unwind-protect
            (let (buf (buffer-cache.get 13))
              (check (u8vector-length buf) => 16)
              (check (atomic-box-ref slot 'acquire) => #f)
              (buffer-cache.put! buf)
              (let (next (buffer-cache.get 13))
                (check-eq? next buf)
                (check (u8vector-length next) => 16)))
            (do-with-spin-lock cache.lock
              (atomic-box-set! slot previous 'release))))))

    (test-case "ceiling capacity at the fixnum boundary"
      (def (capacity size)
        (__buffer-cache-allocation-size size (integer-length (fx- size 1))))
      (let* ((limit (##greatest-fixnum))
             (last-power (fxshift 1 (fx- (integer-length limit) 1))))
        (check (capacity (fx- last-power 1)) => last-power)
        (check (capacity last-power) => last-power)
        (check (capacity (fx+ last-power 1)) => (fx+ last-power 1))
        (check (capacity limit) => limit)))

    (test-case "13-byte return cannot satisfy a 16-byte request"
      (with-empty-buffer-cache
        (let (original (make-u8vector 13))
          (buffer-cache.put! original)
          (let (larger (buffer-cache.get 16))
            (check (fx>= (u8vector-length larger) 16) => #t)
            (let (reused (buffer-cache.get 8))
              ;; Ownership has transferred back before inspecting identity/size.
              (check-eq? reused original)
              (check (u8vector-length reused) => 8)
              (buffer-cache.put! reused)
              (let (same (buffer-cache.get 8))
                (check-eq? same reused)
                (buffer-cache.put! same)))
            (buffer-cache.put! larger)))))

    (test-case "power boundaries and mixed returned capacities"
      (with-empty-buffer-cache
        (for (size '(1 2 3 4 7 8 9 13 15 16 17 31 32 33 63 64 65 127 128 129))
          (CacheOps-flush! (make-CacheOps __buffer-cache))
          (let* ((original (make-u8vector size))
                 (floor-size (fxshift 1 (fx- (integer-length size) 1))))
            (buffer-cache.put! original)
            (let (larger (and (not (fx= size floor-size))
                             (buffer-cache.get size)))
              (when larger
                (check (fx>= (u8vector-length larger) size) => #t))
              (let (reused (buffer-cache.get floor-size))
                (check-eq? reused original)
                (check (u8vector-length reused) => floor-size)
                (buffer-cache.put! reused))
              (when larger
                (buffer-cache.put! larger)))))))

    (test-case "empty buffers and negative requests"
      (with-empty-buffer-cache
        (let (ops (make-CacheOps __buffer-cache))
          (check (u8vector-length (buffer-cache.get 0)) => 0)
          (buffer-cache.put! (make-u8vector 0))
          (check (CacheOps-size ops) => 0)
          (check-exception (buffer-cache.get -1) Error?)
          (check-exception (buffer-cache.get -1024) Error?)
          (check (CacheOps-size ops) => 0))))

    (test-case "repeated mixed-size churn never returns undersized buffers"
      (with-empty-buffer-cache
        (for (round (in-range 32))
          (let (buffers
                (for/fold (buffers []) (size (in-range 1 130))
                  (let (buf (buffer-cache.get size))
                    (check (fx>= (u8vector-length buf) size) => #t)
                    (cons buf buffers))))
            (for (buf (reverse! buffers))
              (buffer-cache.put! buf)))))

    (test-case "concurrent lock-free buffer-cache and ObjectCache churn across threads"
      (with-empty-buffer-cache
        (let (threads
              (for/collect (t (in-range 8))
                (spawn
                 (lambda ()
                   (for (i (in-range 200))
                     (let* ((sz (fx+ 1 (fxmodulo (fx* (fx+ i 1) (fx+ t 7)) 4096)))
                            (buf (buffer-cache.get sz)))
                       (unless (fx>= (u8vector-length buf) sz)
                         (error "undersized buffer" sz (u8vector-length buf)))
                       (u8vector-set! buf 0 (fxand i #xff))
                       (buffer-cache.put! buf)))
                   'ok))))
          (for (th threads)
            (check (thread-join! th) => 'ok))
          (CacheOps-flush! (make-CacheOps __buffer-cache))
          (check (CacheOps-size (make-CacheOps __buffer-cache)) => 0))))

    (test-case "concurrent cold-bucket release/acquire publication across threads"
      ;; Repeatedly reset buckets to #f and hammer concurrent get/put! across
      ;; 8 threads to verify DRF-0 release/acquire publication of fresh ObjectCaches.
      (using (cache __buffer-cache :- BufferCache)
        (let* ((buckets '(5 6 7 8 9))
               (saved (do-with-spin-lock cache.lock
                        (map (lambda (b)
                               (cons b (atomic-box-ref (:- (vector-ref cache.caches b) AtomicBox) 'acquire)))
                             buckets))))
          (unwind-protect
            (for (round (in-range 16))
              (do-with-spin-lock cache.lock
                (for (b buckets)
                  (atomic-box-set! (:- (vector-ref cache.caches b) AtomicBox) #f 'release)))
              (let (threads
                    (for/collect (t (in-range 8))
                      (spawn
                       (lambda ()
                         (for (i (in-range 64))
                           (let* ((b  (list-ref buckets (fxmodulo (fx+ t i) (length buckets))))
                                  (sz (fxshift 1 b))
                                  (buf (buffer-cache.get sz)))
                             (unless (fx>= (u8vector-length buf) sz)
                               (error "undersized cold buffer" sz (u8vector-length buf)))
                             (u8vector-set! buf 0 (fxand i #xff))
                             (buffer-cache.put! buf)))
                         'ok))))
                (for (th threads)
                  (check (thread-join! th) => 'ok))))
            (do-with-spin-lock cache.lock
              (for (entry saved)
                (atomic-box-set! (:- (vector-ref cache.caches (car entry)) AtomicBox)
                                 (cdr entry) 'release))))))))))
