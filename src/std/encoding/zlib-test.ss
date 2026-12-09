;;; -*- Gerbil -*-
;;; © vyzo
;;; zlib tests
(import :std/build-config)
(cond-expand
  (config-have-zlib
   (import :std/test
           :std/error
           :std/iter
           :std/io
           :std/io/bio/buffer
           :std/io/bio/cache
           :std/io/util
           :std/sync/barrier
           ./zlib)
   (export zlib-test)

   (def zlib-test
     (test-suite "zlib"
       (test-case "small"
         (let (data (string->utf8 "the quick brown fox jumped over the fence"))
           (check (uncompress (compress data)) => data)
           (check (uncompress (compress-gz data)) => data)
           ;; Empty input roundtrip
           (check (uncompress (compress '#u8())) => '#u8())
           (check (uncompress (compress-gz '#u8())) => '#u8())
           ;; M20: chunked gzip input where first chunk contains only header bytes
           ;; (inflate returns Z_OK with wrote=0) must NOT prematurely return 0/EOF!
           (let* ((gz (compress-gz data))
                  (pos 0)
                  (chunked-src
                   (open-buffered-reader gz 1))
                  (zr (open-inflate-reader chunked-src 4)))
             (unwind-protect
               (let ((out (read-all-from-reader zr)))
                 (check out => data)
                 ;; Subsequent read after Z_STREAM_END must return 0 (EOF)
                 (check (Reader-read zr (make-u8vector 8)) => 0))
               (Closer-close zr)))))
       (test-case "large"
         (let* ((data (string->utf8 "the quick brown fox jumped over the fence"))
                (data (append-u8vectors
                        (for/fold (r []) (i (in-range 10000))
                          (cons data r)))))
           (check (uncompress (compress data)) => data)
           (check (uncompress (compress-gz data)) => data)))
       (test-case "slice bounds validation on zlib-read / zlib-write"
         (let* ((sample (string->utf8 "hello zlib bounds"))
                (comp (compress sample))
                (zr (open-inflate-reader (open-buffered-reader comp)))
                (zw (open-deflate-writer (open-buffered-writer #f)))
                (buf (make-u8vector 8)))
           (unwind-protect
             (begin
               (check-exception (Reader-read zr buf -1 4) ContractViolation?)
               (check-exception (Reader-read zr buf 5 4) ContractViolation?)
               (check-exception (Reader-read zr buf 0 9) ContractViolation?)
               (check-exception (Writer-write zw buf -1 4) ContractViolation?)
               (check-exception (Writer-write zw buf 5 4) ContractViolation?)
               (check-exception (Writer-write zw buf 0 9) ContractViolation?))
             (begin
               (ignore-errors (Closer-close zr))
               (ignore-errors (Closer-close zw))))))
       (test-case "SMP concurrent zlib read/write/close/detach storm (zero double-put/UAF)"
         (let* ((vm-cores (##current-vm-processor-count))
                (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                               (let ((v (and s (string->number s))))
                                 (if (and (fixnum? v) (fx> v 0)) v 0))))
                (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
                (nworkers (fx* 2 cores))
                (sample (string->utf8 "gerbil-smp-zlib-concurrent-stress-payload"))
                (compressed (compress sample)))
           ;; A. Concurrent inflate read vs close
           (let loop ((round 0))
             (when (fx< round 8)
               (let* ((in (open-buffered-reader compressed))
                      (zr (open-inflate-reader in))
                      (bar (make-barrier (fx+ nworkers 1)))
                      (workers
                       (let mk ((i 0) (acc []))
                         (if (fx< i nworkers)
                           (mk (fx+ i 1)
                               (cons
                                (spawn/name `(smp-zlib-rd ,round ,i)
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (with-catch
                                     (lambda (e)
                                       (unless (or (io-closed-error? e) (io-error? e))
                                         (raise e)))
                                     (lambda ()
                                       (if (fx= (fxmodulo i 2) 0)
                                         (Reader-read zr (make-u8vector 64))
                                         (Closer-close zr))))
                                    'ok))
                                acc))
                           acc))))
                 (barrier-post! bar)
                 (barrier-wait! bar)
                 (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                 (Closer-close zr))
               (loop (fx+ round 1))))
           ;; B. Concurrent deflate write vs close/detach
           (let loop ((round 0))
             (when (fx< round 8)
               (let* ((out (open-buffered-writer #f))
                      (zw (open-deflate-writer out))
                      (bar (make-barrier (fx+ nworkers 1)))
                      (workers
                       (let mk ((i 0) (acc []))
                         (if (fx< i nworkers)
                           (mk (fx+ i 1)
                               (cons
                                (spawn/name `(smp-zlib-wr ,round ,i)
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (with-catch
                                     (lambda (e)
                                       (unless (or (io-closed-error? e) (io-error? e))
                                         (raise e)))
                                     (lambda ()
                                       (case (fxmodulo i 3)
                                         ((0) (Writer-write zw sample))
                                         ((1) (Closer-close zw))
                                         (else (buffer-detach! zw)))))
                                    'ok))
                                acc))
                           acc))))
                 (barrier-post! bar)
                 (barrier-wait! bar)
                 (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                 (Closer-close zw))
               (loop (fx+ round 1))))
           ;; C. Concurrent compress / compress-gz / uncompress (including corrupt input)
           ;;    must close readers/writers cleanly and preserve buffer-cache integrity.
           (let* ((bad-payload #u8(255 254 253 252 0 1 2 3))
                  (bar (make-barrier (fx+ nworkers 1)))
                  (workers
                   (let mk ((i 0) (acc []))
                     (if (fx< i nworkers)
                       (mk (fx+ i 1)
                           (cons
                            (spawn/name `(smp-zlib-oneshot ,i)
                              (lambda ()
                                (barrier-post! bar)
                                (barrier-wait! bar)
                                (let lp ((k 0))
                                  (when (fx< k 16)
                                    (let ((c (if (fx= (fxmodulo k 2) 0)
                                               (compress sample)
                                               (compress-gz sample))))
                                      (check (uncompress c) => sample))
                                    (check-exception (uncompress bad-payload) true)
                                    (lp (fx+ k 1))))
                                'ok))
                            acc))
                       acc))))
             (barrier-post! bar)
             (barrier-wait! bar)
             (for-each (lambda (th) (check (thread-join! th 10.0) => 'ok)) workers))
           ;; D. Verify global buffer-cache has zero aliased/double-put u8vectors
           (let ((seen (make-hash-table-eq))
                 (bufs []))
             (unwind-protect
               (let lp ((i 0))
                 (when (fx< i 32)
                   (let ((b (buffer-cache.get default-buffer-size)))
                     (check (hash-key? seen b) => #f)
                     (hash-put! seen b #t)
                     (set! bufs (cons b bufs))
                     (lp (fx+ i 1)))))
               (for-each (lambda (b) (buffer-cache.put! b)) bufs)))
           ;; M24: truncated zlib stream raises PrematureEndOfInput even with need=0
           (let* ((full (compress (string->utf8 "hello truncated zlib stream check 1234567890")))
                  (trunc (subu8vector full 0 (fx- (u8vector-length full) 4)))
                  (zr (open-inflate-reader (open-buffered-reader trunc))))
             (check-exception
              (let ((out (make-u8vector 256 0)))
                (let lp ()
                  (let ((n (Reader-read zr out 0 256 0)))
                    (when (fx> n 0) (lp)))))
              PrematureEndOfInput?))
           ;; M27: ZLibError always has string message; buffer-size must be positive
           (check (with-catch (lambda (e) (and (error? e) (string? (error-message e))))
                              (lambda () (compress #u8(1 2 3) compression: 99) #f))
                  => #t)
           (check-exception (open-deflate-writer (open-buffered-writer #f) 0) true)
           (check-exception (open-inflate-reader (open-buffered-reader #u8()) -1) true)))))))
