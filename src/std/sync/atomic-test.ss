;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; True-multicore SMP tests for :std/sync/atomic (SRFI-230) and upgraded :std/sync/atom.

(import :std/test
        :std/error
        :std/iter
        :std/cache
        :std/interface
        :std/sync/spinlock
        :std/sync/atomic
        :std/sync/atom)
(export atomic-test)

(interface CowPing
  (ping) => :fixnum)

(defstruct atomic-base-box (tag payload))
(defstruct (atomic-mid-box atomic-base-box) (state))
(defstruct (atomic-leaf-box atomic-mid-box) (closed? extra) final: #t)

(def (smp-nthreads)
  (max 4 (##current-vm-processor-count)))

(def atomic-test
  (test-suite "SRFI-230 C23 GC-barriered atomics (:std/sync/atomic)"
    (test-case "memory-order syntax and predicate"
      (check (memory-order? (memory-order relaxed)) => #t)
      (check (memory-order? (memory-order acquire)) => #t)
      (check (memory-order? (memory-order release)) => #t)
      (check (memory-order? (memory-order acquire-release)) => #t)
      (check (memory-order? (memory-order sequentially-consistent)) => #t)
      (check (memory-order? 'bogus) => #f))

    (test-case "atomic-flag test-and-set! and clear! under full-core SMP contention"
      (def fl (make-atomic-flag))
      (check (atomic-flag? fl) => #t)
      (check (atomic-flag-test-and-set! fl (memory-order acquire)) => #f)
      (check (atomic-flag-test-and-set! fl (memory-order acquire)) => #t)
      (atomic-flag-clear! fl (memory-order release))
      (check (atomic-flag-test-and-set! fl) => #f)
      (atomic-flag-clear! fl)
      ;; All-core contention on a single atomic flag lock
      (def nthr (smp-nthreads))
      (def shared 0)
      (def threads
        (for/collect (_ (in-range nthr))
          (spawn
           (lambda ()
             (let loop ((i 0))
               (when (fx< i 1000)
                 (let acquire ()
                   (when (atomic-flag-test-and-set! fl (memory-order acquire))
                     (acquire)))
                 (set! shared (fx+ shared 1))
                 (atomic-flag-clear! fl (memory-order release))
                 (loop (fx+ i 1))))))))
      (for-each thread-join! threads)
      (check shared => (* nthr 1000)))

    (test-case "atomic-fxbox hardware fetch-add/sub/and/ior/xor and full-core SMP stress"
      (def fx (make-atomic-fxbox 10))
      (check (atomic-fxbox? fx) => #t)
      (check (atomic-fxbox-ref fx) => 10)
      (check (atomic-fxbox-fetch-add! fx 5 (memory-order acquire-release)) => 10)
      (check (atomic-fxbox-ref fx (memory-order acquire)) => 15)
      (check (atomic-fxbox-fetch-sub! fx 3) => 15)
      (check (atomic-fxbox-ref fx) => 12)
      (check (atomic-fxbox-fetch-ior! fx #x100) => 12)
      (check (atomic-fxbox-ref fx) => #x10c)
      (check (atomic-fxbox-fetch-and! fx #x0ff) => #x10c)
      (check (atomic-fxbox-ref fx) => 12)
      (check (atomic-fxbox-fetch-xor! fx #x05) => 12)
      (check (atomic-fxbox-ref fx) => 9)
      (check (atomic-fxbox-compare-and-swap! fx 9 0) => 9)
      (check (atomic-fxbox-ref fx) => 0)
      ;; All-core concurrent fetch-add + fetch-sub conservation
      (def nthr (smp-nthreads))
      (def threads
        (for/collect (tid (in-range nthr))
          (spawn
           (lambda ()
             (let loop ((i 0))
               (when (fx< i 5000)
                 (atomic-fxbox+/fetch! fx 3 (memory-order relaxed))
                 (atomic-fxbox-/fetch! fx 1 (memory-order relaxed))
                 (loop (fx+ i 1))))))))
      (for-each thread-join! threads)
      (check (atomic-fxbox-ref fx (memory-order sequentially-consistent)) => (* nthr 5000 2)))

    (test-case "atomic-box GC-barriered CAS & release/acquire object publication"
      (def ab (make-atomic-box #f))
      (check (atomic-box? ab) => #t)
      ;; Publish freshly allocated heap vectors across cores with release/acquire
      (def done (make-atomic-fxbox 0))
      (def n 2000)
      (def nreaders (max 2 (- (smp-nthreads) 1)))
      (def writer
        (spawn
         (lambda ()
           (let loop ((i 1))
             (when (fx<= i n)
               (let ((payload (vector i (fx* i 7) (number->string i))))
                 (atomic-box-set! ab payload (memory-order release)))
               (when (fx= (fxand i 255) 0) (##gc))
               (loop (fx+ i 1))))
           (atomic-fxbox-set! done 1 (memory-order release)))))
      (def bad (make-atomic-fxbox 0))
      (def readers
        (for/collect (_ (in-range nreaders))
          (spawn
           (lambda ()
             (let loop ()
               (let ((v (atomic-box-ref ab (memory-order acquire))))
                 (when v
                   (let ((a (vector-ref v 0))
                         (b (vector-ref v 1))
                         (s (vector-ref v 2)))
                     (unless (and (fixnum? a)
                                  (fx= b (fx* a 7))
                                  (string? s))
                       (atomic-fxbox-fetch-add! bad 1)))))
               (when (fx= (atomic-fxbox-ref done (memory-order acquire)) 0)
                 (loop)))))))
      (thread-join! writer)
      (for-each thread-join! readers)
      (check (atomic-fxbox-ref bad) => 0)
      (let ((final (atomic-box-ref ab (memory-order acquire))))
        (check (vector-ref final 0) => n)
        (check (vector-ref final 1) => (* n 7))))

    (test-case "atomic-pair zero-tear CAS across all cores"
      (def ap (make-atomic-pair 0 0))
      (check (atomic-pair? ap) => #t)
      (def nthr (smp-nthreads))
      (def threads
        (for/collect (_ (in-range nthr))
          (spawn
           (lambda ()
             (let loop ((i 0))
               (when (fx< i 1000)
                 (let retry ()
                   (let-values (((a b) (atomic-pair-ref ap (memory-order acquire))))
                     (let-values (((pa pb) (atomic-pair-compare-and-swap!
                                            ap a b (fx+ a 1) (fx+ b 2)
                                            (memory-order acquire-release))))
                       (unless (and (fx= pa a) (fx= pb b))
                         (retry)))))
                 (loop (fx+ i 1))))))))
      (for-each thread-join! threads)
      (let-values (((a b) (atomic-pair-ref ap (memory-order sequentially-consistent))))
        (check a => (* nthr 1000))
        (check b => (* nthr 2000))))

    (test-case "atomic-fence, vector-atomic-*, and upgraded AtomicCounter/Atom"
      (atomic-fence (memory-order acquire-release))
      (def v (vector 'a 'b 'c))
      (check (vector-atomic-ref v 1 (memory-order acquire)) => 'b)
      (check (vector-atomic-swap! v 1 'bb (memory-order acquire-release)) => 'b)
      (check (vector-atomic-cas! v 1 'bb 'bbb (memory-order sequentially-consistent)) => 'bb)
      (check (vector-atomic-ref v 1) => 'bbb)
      ;; Hardware fetch-add AtomicCounter under full-core contention
      (def nthr (smp-nthreads))
      (def ctr (AtomicCounter 0))
      (def threads
        (for/collect (_ (in-range nthr))
          (spawn
           (lambda ()
             (let loop ((i 0))
               (when (fx< i 5000)
                 (increment-atomic-counter-by-1! ctr)
                 (loop (fx+ i 1))))))))
      (for-each thread-join! threads)
      (check (atomic-counter-ref ctr) => (* nthr 5000))
      ;; Weak-memory safe Atom deref
      (def a (atom (cons 0 0)))
      (def a-threads
        (for/collect (_ (in-range nthr))
          (spawn
           (lambda ()
             (let loop ((i 0))
               (when (fx< i 500)
                 (atom-swap! a (lambda (p) (cons (fx+ (car p) 1) (fx+ (cdr p) 2))))
                 (let ((cur (atom-deref a)))
                   (check (fx= (cdr cur) (fx* (car cur) 2)) => #t))
                 (loop (fx+ i 1))))))))
      (for-each thread-join! a-threads)
      (check (atom-deref a) => (cons (* nthr 500) (* nthr 1000))))

    (test-case "compile-time MOP struct-atomic-* across inherited defstruct hierarchy"
      (atomic-fence!)
      (atomic-fence! relaxed)
      (atomic-fence! acquire)
      (atomic-fence! release)
      (atomic-fence! acquire-release)
      (atomic-fence! sequentially-consistent)
      ;; Verify single-inheritance multi-level slot resolution (slots 1..5):
      ;;   1=tag, 2=payload, 3=state, 4=closed?, 5=extra
      (def box (make-atomic-leaf-box 't0 'p0 's0 #f 'e0))
      (check (struct-atomic-ref atomic-leaf-box box tag acquire) => 't0)
      (check (struct-atomic-ref atomic-leaf-box box payload acquire) => 'p0)
      (check (struct-atomic-ref atomic-leaf-box box state acquire) => 's0)
      (check (struct-atomic-ref atomic-leaf-box box closed? acquire) => #f)
      (check (struct-atomic-ref atomic-leaf-box box extra) => 'e0)
      ;; struct-atomic-set! returns (void); struct-atomic-swap! returns old value
      (check (void? (struct-atomic-set! atomic-leaf-box box payload 'p1 release)) => #t)
      (check (struct-atomic-ref atomic-base-box box payload acquire) => 'p1)
      (check (struct-atomic-swap! atomic-mid-box box state 's1 acquire-release) => 's0)
      (check (struct-atomic-ref atomic-leaf-box box state acquire) => 's1)
      (check (struct-atomic-cas! atomic-leaf-box box closed? #t #f sequentially-consistent) => #f)
      (check (struct-atomic-cas! atomic-leaf-box box closed? #f #t acquire-release) => #f)
      (check (struct-atomic-ref atomic-leaf-box box closed? acquire) => #t)
      ;; Full-core SMP single-winner close-claim + swap-to-#f ownership transfer
      (def nthr (smp-nthreads))
      (def winners (make-atomic-fxbox 0))
      (def claimed-payloads (make-atomic-fxbox 0))
      (for (round (in-range 200))
        (let* ((obj (make-atomic-leaf-box round (vector 'res round) 'open #f 'ok))
               (threads
                (for/collect (_ (in-range nthr))
                  (spawn
                   (lambda ()
                     (when (eq? (struct-atomic-cas! atomic-leaf-box obj closed? #f #t acquire-release) #f)
                       (atomic-fxbox-fetch-add! winners 1)
                       (let ((res (struct-atomic-swap! atomic-leaf-box obj payload #f acquire-release)))
                         (when (and (vector? res) (fx= (vector-ref res 1) round))
                           (atomic-fxbox-fetch-add! claimed-payloads 1)))))))))
          (for-each thread-join! threads)
          (check (struct-atomic-ref atomic-leaf-box obj closed? acquire) => #t)
          (check (struct-atomic-ref atomic-leaf-box obj payload acquire) => #f)))
      (check (atomic-fxbox-ref winners) => 200)
      (check (atomic-fxbox-ref claimed-payloads) => 200))

    (test-case "global-cache-size and global-cache-flush! lock-order SMP stress"
      ;; Exercise concurrent cache population, global-cache-size, and global-cache-flush!
      ;; to verify zero nested spinlock / interrupt-disabled dispatch deadlock.
      (def nthr (smp-nthreads))
      (def oc (ObjectCache 'object-cache-test (SpinLock) [] 0 32
                           (lambda () (make-u8vector 64 0))
                           void))
      (global-cache-register! oc)
      (def threads
        (for/collect (tid (in-range nthr))
          (spawn
           (lambda ()
             (let loop ((i 0))
               (when (fx< i 200)
                 (case (fxmodulo (fx+ tid i) 3)
                   ((0)
                    (let ((v (object-cache-get oc)))
                      (object-cache-put! oc v)))
                   ((1)
                    (check (fx>= (global-cache-size) 0) => #t))
                   (else
                    (global-cache-flush!)))
                 (loop (fx+ i 1))))))))
      (for-each thread-join! threads)
      (global-cache-flush!)
      (check (fx>= (global-cache-size) 0) => #t))

    (test-case "runtime MOP class-of, properties, seal, and interface-index SMP stress"
      ;; Exercises Milestone 12 runtime SMP fixes across all cores:
      ;;   - wait-free acquire/CAS class-of lazy caches (fixnum/char/u8vector/values/atoms)
      ;;   - persistent copy-on-write class-type-properties under concurrent field-list,
      ;;     printable-slots, and dynamic subclass creation
      ;;   - atomic seal-class! + bind-method! flush-caches! + interface index FAA
      (def nthr (smp-nthreads))
      (def base-cls (make-class-type 'smp-atomic-base::t 'smp-atomic-base [] '(a b) [] #f))
      (def samples (list 42 #\x #u8(1 2) (values 1 2) (box 7) #t #f '() #!void #!eof "hi" 'sym a:))
      (def workers
        (for/collect (tid (in-range nthr))
          (spawn
           (lambda ()
             (let loop ((i 0))
               (when (fx< i 80)
                 ;; Concurrent class-of across primitive, special, boxvalues, and subtyped caches
                 (for (x samples)
                   (let ((c (class-of x)))
                     (unless (class-type? c)
                       (error "bad class-of" x c))))
                 ;; Concurrent class-type-field-list & class-type-printable-slots vs subclass registration
                 (let ((fl (class-type-field-list base-cls))
                       (ps (class-type-printable-slots base-cls)))
                   (unless (and (pair? fl) (pair? ps))
                     (error "corrupt MOP properties" fl ps)))
                 (when (fx= (fxmodulo i 16) 0)
                   (let* ((sub-id (string->symbol (string-append "smp-sub-" (number->string tid) "-" (number->string i))))
                          (sub (make-class-type sub-id sub-id [base-cls] '(c) [] #f)))
                     (bind-method! sub 'ping (lambda (self) tid))
                     (seal-class! sub)
                     (unless (class-type-sealed? sub)
                       (error "failed to seal subclass" sub))
                     (bind-method! sub 'ping (lambda (self) (fx+ tid 1)) #t)))
                 (loop (fx+ i 1))))
             'ok))))
      (for (t workers)
        (check (thread-join! t 30.0 'hung) => 'ok))
      (check (class-type-field-list base-cls) => '(a b))
      (check (length (class-type-printable-slots base-cls)) => 2))

    (test-case "runtime MOP CoW methods, epoch-guarded specializer and interface rebind SMP torture"
      ;; Exercises Milestone 13 runtime invariants under concurrent SMP load:
      ;;   - CoW class-type-methods publication while lock-free direct-method-ref &
      ;;     specialize-class scan concurrently across multiple symbolic-table rehashes
      ;;   - Epoch-guarded specialize-class, seal-class!, and do-create-prototype
      ;;     racing against bind-method! (rebind?: #t) without stale specializer or
      ;;     stale negative (#!void) interface prototype caching
      (def nthr (smp-nthreads))
      (def cls (make-class-type 'smp-cow-cls::t 'smp-cow-cls [] '(v) [] #f))
      (bind-method! cls 'ping (lambda (self) 0))
      (def inst (make-object cls 2))
      (##unchecked-structure-set! inst 1 1 cls #f)
      (def stop (make-atomic-fxbox 0))
      (def writer
        (spawn
         (lambda ()
           (let loop ((i 1))
             (when (fx<= i 64)
               ;; Bind fresh methods to force multiple symbolic-table rehashes on cls
               (let ((extra-sym (string->symbol (string-append "smp-extra-" (number->string i)))))
                 (bind-method! cls extra-sym (lambda (self) i)))
               ;; Rebind 'ping with rebind?: #t to flush specializer & interface caches
               (bind-method! cls 'ping (lambda (self) i) #t)
               (when (fx= (fxand i 3) 0)
                 (seal-class! cls))
               (loop (fx+ i 1))))
           (atomic-fxbox-set! stop 1 (memory-order release))
           'writer-ok)))
      (def readers
        (for/collect (tid (in-range (max 3 (fx- nthr 1))))
          (spawn
           (lambda ()
             (let loop ((k 0))
               (when (or (fx< k 200)
                         (fx= (atomic-fxbox-ref stop (memory-order acquire)) 0))
                 (let ((m (direct-method-ref cls inst 'ping)))
                   (unless (procedure? m)
                     (error "corrupt direct-method-ref under CoW bind-method!" m))
                   (let ((r (m inst)))
                     (unless (and (fixnum? r) (fx>= r 0) (fx<= r 64))
                       (error "bad ping result" r))))
                 (let ((sp (specialize-class cls)))
                   (unless (procedure? (symbolic-table-ref sp 'ping #f))
                     (error "missing ping in specialized table" sp)))
                 (let ((iface (try-CowPing inst)))
                   (unless iface
                     (error "stale negative interface cache for CowPing"))
                   (let ((r (&CowPing-ping iface)))
                     (unless (and (fixnum? r) (fx>= r 0) (fx<= r 64))
                       (error "bad interface ping result" r))))
                 (loop (fx+ k 1))))
             'reader-ok))))
      (check (thread-join! writer 30.0 'hung) => 'writer-ok)
      (for (t readers)
        (check (thread-join! t 30.0 'hung) => 'reader-ok))
      ;; Final state must reflect the last rebind (64), never a stale cached prototype/specializer
      (seal-class! cls)
      (check ((find-method cls inst 'ping) inst) => 64)
      (check (&CowPing-ping (CowPing inst)) => 64))))
