;;; -*- Gerbil -*-
;;; Concurrent multicall entry-point registry CoW snapshot tests
(import :std/test
        :std/iter
        :std/sync/barrier
        ./multicall)
(export multicall-test)

(def multicall-test
  (test-suite "test suite for std/cli/multicall"
    (test-case "wait-free symbolic CoW snapshot immutability and concurrent registration"
      (let* ((snap0 entry-points)
             (base-len (hash-length snap0))
             (nthreads 12)
             (bar (make-barrier (fx1+ nthreads))))
        (check (eq? (##structure-type (interface-instance-object snap0))
                    (##structure-type (interface-instance-object (make-hash-table-symbolic))))
               => #t)
        (register-entry-point (lambda () 'seed-ok)
                              name: "mc-test-seed"
                              help: "seed command"
                              getopt: [])
        ;; Pinned snapshot must remain untouched after CoW publication.
        (check (hash-length snap0) => base-len)
        (check (hash-get snap0 'mc-test-seed) => #f)
        (check (eq? entry-points (vector-ref __entry-points-cell 0)) => #t)
        (check (call-entry-point/internal "mc-test-seed" '()) => 'seed-ok)
        (let ((workers
               (for/collect (tid (in-range nthreads))
                 (spawn
                   (lambda ()
                     (barrier-post! bar)
                     (barrier-wait! bar)
                     (if (fx< tid 3)
                       (for (k (in-range 15))
                         (let ((nm (string-append "mc-test-"
                                                  (number->string tid) "-"
                                                  (number->string k))))
                           (register-entry-point (lambda () nm)
                                                 name: nm
                                                 help: "concurrent"
                                                 getopt: [])))
                       (for (k (in-range 300))
                         (check (call-entry-point/internal "mc-test-seed" '()) => 'seed-ok)
                         (when (fxzero? (fxmodulo k 50))
                           (check (pair? (entry-points-getopt-spec)) => #t))))
                     'ok)))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) workers))
        (check (eq? entry-points (vector-ref __entry-points-cell 0)) => #t)
        (check (call-entry-point/internal "mc-test-2-14" '()) => "mc-test-2-14")))))
