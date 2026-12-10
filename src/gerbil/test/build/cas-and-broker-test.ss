;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SMP & Adversarial Verification Suite:
;;;   -:std/make/cas (ContentAddressedStore)
;;;   -:std/make/broker (SMPResourceBroker)

(import :std/crypto/digest
        :std/encoding/hex
        :std/error
        :std/list/plist
        :std/make/vfs
        :std/make/memo
        :std/make/cas
        :std/make/broker
        :std/misc/ports
        :std/os/pid
        :std/sync/atomic
        :std/sync/nursery
        :std/test)
(export cas-and-broker-test)

(def +cas-and-broker-test-seq+ (make-atomic-fxbox 0))

(def (make-temp-dir prefix)
  (let* ((seq (atomic-fxbox-fetch-add! +cas-and-broker-test-seq+ 1 (memory-order relaxed)))
         (dir (path-expand
               (string-append prefix "-" (number->string (getpid)) "-" (number->string seq))
               (getenv "TMPDIR" "/tmp"))))
    (create-directory* dir)
    dir))

(def (rm-rf! path)
  (when (file-exists? path)
    (let ((ft (file-info-type (file-info path #f))))
      (if (eq? ft 'directory)
        (begin
          (for-each (lambda (f) (rm-rf! (path-expand f path)))
                    (directory-files (list path: path ignore-hidden: 'dot-and-dot-dot)))
          (delete-directory path))
        (delete-file path)))))

(def cas-and-broker-test
  (test-suite ":std/make/cas + :std/make/broker"

    (test-case "CAS atomic put, digest binding, manifest ordering & zero-copy materialization"
      (let* ((tmp (make-temp-dir "gerbil-cb-cas"))
             (cas-dir (path-expand "cas" tmp))
             (out-dir (path-expand "out" tmp))
             (src-file (path-expand "artifact.bin" tmp)))
        (unwind-protect
          (begin
            (call-with-output-file src-file
              (lambda (p) (display "gerbil-cas-payload-v1" p)))
            (let* ((store (open-cas-store cas-dir))
                   (raw (string->utf8 "hello-world-cas"))
                   (dig (cas-put-bytes! store raw))
                   (bad-dig "0000000000000000000000000000000000000000000000000000000000000000"))
              ;; 1. Content digest binding & mismatch rejection (inv_ContentDigestBinding)
              (check (cas-has-blob? store dig) => #t)
              (check (equal? (cas-get-bytes store dig verify?: #t) raw) => #t)
              (check-exception (cas-put-bytes! store raw expected-digest: bad-dig)
                               CasDigestMismatchError?)

              ;; 2. No dangling manifest: referencing absent blob must fail before publish
              (let ((akey (hex-encode (sha256 (string->utf8 "action-bad")))))
                (check-exception
                 (cas-publish-manifest! store akey (list (vector "x.o1" bad-dig 10 #f)))
                 CasMissingBlobError?)
                (check (cas-lookup-manifest store akey) => #f))

              ;; 3. Atomic blob + manifest commit & zero-copy materialization
              (let* ((akey (hex-encode (sha256 (string->utf8 "action-good"))))
                     (man (cas-publish-manifest!
                           store akey
                           (list (cons "sub/artifact.bin" src-file)
                                 (vector "raw.dat" dig (u8vector-length raw) #f))
                           meta: '(kind: test-build)))
                     (found (cas-lookup-manifest store akey)))
                (check (CasManifest? found) => #t)
                (check (length (CasManifest-outputs found)) => 2)
                (cas-materialize-manifest! store found out-dir)
                (let ((m1 (path-expand "sub/artifact.bin" out-dir))
                      (m2 (path-expand "raw.dat" out-dir)))
                  (check (read-file-string m1) => "gerbil-cas-payload-v1")
                  (check (equal? (read-file-u8vector m2) raw) => #t)
                  ;; Re-materializing over existing file uses tmp+rename and never corrupts CAS
                  (cas-materialize-manifest! store found out-dir)
                  (check (equal? (cas-get-bytes store dig verify?: #t) raw) => #t))
                ;; Zero leftover tmp files in CAS staging dir
                (check (directory-files (path-expand "tmp" cas-dir)) => '()))))
          (rm-rf! tmp))))

    (test-case "CAS lease-protected LRU GC & 12-core concurrent put/materialize storm"
      (let* ((tmp (make-temp-dir "gerbil-cb-cas-smp"))
             (cas-dir (path-expand "cas" tmp))
             (mat-dir (path-expand "mat" tmp))
             (store (open-cas-store cas-dir)))
        (unwind-protect
          (begin
            (let* ((n-blobs 32)
                   (digs (make-vector n-blobs #f)))
              ;; 1. 16 concurrent threads putting & materializing 32 shared/distinct blobs
              (with-nursery
               (lambda (nur)
                 (let loop ((w 0))
                   (when (fx< w 16)
                     (let ((wid w))
                       (nursery-spawn/name nur 'cas-worker
                         (lambda ()
                           (cas-with-lease
                            store
                            (lambda (lease)
                              (let j ((i 0))
                                (when (fx< i n-blobs)
                                  (let* ((payload (string->utf8 (string-append "blob-" (number->string i))))
                                         (d (cas-put-bytes! store payload lease: lease)))
                                    (vector-set! digs i d)
                                    (when (fx= (fxmodulo i 16) wid)
                                      (cas-materialize-file!
                                       store d
                                       (path-expand (string-append "w" (number->string wid) "-" (number->string i) ".dat")
                                                    mat-dir)
                                       verify?: #t)))
                                  (j (fx+ i 1)))))))))
                     (loop (fx+ w 1)))))
               name: 'cas-storm)

              ;; 2. Active lease MUST defer GC and protect all blobs (inv_LeaseProtectedGC)
              (cas-with-lease
               store
               (lambda (lease)
                 (cas-lease-pin! store lease (vector-ref digs 0))
                 (let ((gc-res (cas-gc! store max-bytes: 0)))
                   (check (pgetq deferred-by-lease?: gc-res) => #t)
                   (check (pgetq reclaimed-blobs: gc-res) => 0)
                   (check (cas-has-blob? store (vector-ref digs 0)) => #t))))

              ;; 3. After lease release, GC cleanly reclaims all blobs under max-bytes: 0
              (let ((gc-res (cas-gc! store max-bytes: 0)))
                (check (pgetq deferred-by-lease?: gc-res) => #f)
                (check (pgetq reclaimed-blobs: gc-res) => n-blobs)
                (check (pgetq remaining-bytes: gc-res) => 0)
                (check (cas-has-blob? store (vector-ref digs 0)) => #f))))
          (rm-rf! tmp))))

    (test-case "SMP Broker strict global CPU cap, exact-once CAS lease & double-release guard"
      (let ((broker (make-resource-broker max-cpu: 2)))
        ;; 1. Exact-once CAS release guard (inv_NoBudgetCorruption)
        (let ((l (broker-acquire! broker tier: 'scheme)))
          (check (broker-active-cpu broker) => 1)
          (broker-release! broker l)
          (check (broker-active-cpu broker) => 0)
          (check-exception (broker-release! broker l) ContractViolation?)
          (check (broker-active-cpu broker) => 0))

        ;; 2. 20 concurrent multi-tier workers competing for max-cpu: 2
        (with-nursery
         (lambda (nur)
           (let loop ((i 0))
             (when (fx< i 20)
               (let ((tier (case (fxmodulo i 3) ((0) 'scheme) ((1) 'native) (else 'test))))
                 (nursery-spawn/name nur 'broker-cap-worker
                   (lambda ()
                     (broker-with-credit
                      broker
                      (lambda ()
                        (check (fx<= (broker-active-cpu broker) 2) => #t)
                        (thread-sleep! 0.002))
                      tier: tier))))
               (loop (fx+ i 1)))))
         name: 'broker-cap)
        (let ((st (broker-stats broker)))
          (check (pgetq active-cpu: st) => 0)
          (check (fx<= (pgetq peak-active-cpu: st) 2) => #t)
          (check (pgetq total-acquires: st) => 21))))

    (test-case "Broker one-shot Capacity Delegation prevents N-way nested starvation deadlock"
      ;; max-cpu = 2 with 6 deeply nested roots (depth 4, 30 DAG nodes):
      ;; Without Capacity Delegation (on-slice releasing CPU credit on suspend),
      ;; 2 parents holding both CPU credits while waiting on children would deadlock!
      (let*-values (((broker) (make-resource-broker max-cpu: 2))
                    ((on-susp on-res on-slice) (broker-memo-hooks broker)))
        (let* ((vfs (open-snapshot-vfs))
               (eng (make-memo-engine
                     vfs
                     (lambda (key)
                       (check (fx<= (broker-active-cpu broker) 2) => #t)
                       (let ((depth (car key)) (idx (cdr key)))
                         (if (fx<= depth 0)
                           (begin
                             (thread-sleep! 0.002)
                             (fx+ idx 1))
                           ;; Fan out into 2 children via memo-need-all; credit is released on suspend!
                           (let ((cs (memo-need-all
                                      (list (cons (fx- depth 1) idx)
                                            (cons (fx- depth 1) (fxmodulo (fx+ idx 1) 6))))))
                             (fx+ (car cs) (cadr cs))))))
                     on-suspend: on-susp
                     on-resume: on-res
                     on-slice: on-slice))
               (roots (let loop ((i 0) (acc '()))
                        (if (fx= i 6) acc (loop (fx+ i 1) (cons (cons 4 i) acc)))))
               (vals (memo-eval-batch eng roots))
               (st (broker-stats broker)))
          (check (length vals) => 6)
          (check (andmap (lambda (v) (and (fixnum? v) (fx> v 0))) vals) => #t)
          (check (pgetq active-cpu: st) => 0)
          (check (fx<= (pgetq peak-active-cpu: st) 2) => #t)
          (check (fx> (pgetq delegation-suspends: st) 0) => #t)
          (check (pgetq delegation-resumes: st) => (pgetq delegation-suspends: st))
          (check (memo-engine-live-waiter-count eng) => 0))))

    (test-case "Broker physical OS subprocess drain, gxexec process-group timeout kill & unified budget"
      (let ((broker (make-resource-broker max-cpu: 2)))
        ;; 1. 6 concurrent real /bin/sh subprocesses strictly capped at max-cpu=2
        (let ((results (make-vector 6 #f)))
          (with-nursery
           (lambda (nur)
             (let loop ((i 0))
               (when (fx< i 6)
                 (let ((idx i))
                   (nursery-spawn/name nur 'broker-proc-worker
                     (lambda ()
                       (let ((r (broker-run-process
                                 broker
                                 "/bin/sh"
                                 (list "/bin/sh" "-c"
                                       (string-append "echo proc-" (number->string idx)))
                                 tier: (if (fx= (fxmodulo idx 2) 0) 'native 'test)
                                 gxexec: #t)))
                         (vector-set! results idx r)))))
                 (loop (fx+ i 1)))))
           name: 'broker-procs)
          (let loop ((i 0))
            (when (fx< i 6)
              (let ((r (vector-ref results i)))
                (check (BrokerProcessResult? r) => #t)
                (check (BrokerProcessResult-exit-code r) => 0)
                (check (BrokerProcessResult-timed-out? r) => #f)
                (check (utf8->string (BrokerProcessResult-stdout r))
                       => (string-append "proc-" (number->string i) "\n")))
              (loop (fx+ i 1)))))

        ;; 2. Timeout kills entire process group (including forked grandchild sleep) & drains credit
        (let ((r (broker-run-process
                  broker
                  "/bin/sh"
                  '("/bin/sh" "-c" "sleep 30 & wait")
                  tier: 'test
                  timeout: 0.15
                  grace: 0.2
                  gxexec: #t)))
          (check (BrokerProcessResult-timed-out? r) => #t))

        (let ((st (broker-stats broker)))
          (check (pgetq active-cpu: st) => 0)
          (check (pgetq physical-running: st) => 0)
          (check (fx<= (pgetq peak-active-cpu: st) 2) => #t)
          (check (fx<= (pgetq peak-physical: st) 2) => #t))))))
