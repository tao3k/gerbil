;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; SMP runtime, sync, and actor concurrency regression tests.
(import :std/test
        :std/test/base
        :std/test/unit
        :std/iter
        :std/error
        :std/actor
        :std/sync/spinlock
        :std/sync/completion
        :std/sync/channel
        :std/sync/barrier
        :std/sync/rwlock
        :std/sync/atom
        :std/sync/wg
        :std/sync/atomic
        :std/interface
        :std/cache
        :std/io/interface
        :std/io/tempfile
        :std/io/bio/api
        :std/serde/interned
        :std/format/ioutil
        :std/string/symbol
        :std/net/mime/struct
        :std/net/mime/types
        :std/net/mime/file
        :gerbil/runtime/util
        :gerbil/runtime/thread
        :gerbil/runtime/mop
        :gerbil/runtime/table
        :gerbil/runtime/error
        :gerbil/runtime/eval
        :gerbil/runtime/init
        (only-in :gerbil/expander import-module eval-module))
(export smp-runtime-test)

(def (smp-core-count)
  (let* ((vm-cores (##current-vm-processor-count))
         (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                        (let ((v (and s (string->number s))))
                          (if (and (fixnum? v) (fx> v 0)) v 0)))))
    (max 4 (if (fx> vm-cores 1) vm-cores build-cores))))

(def (async-abort! th tag)
  (with-catch void
    (lambda ()
      (##thread-intr! th #t (lambda () (raise tag))))))

(def (spawn-storm-victim name tag thunk)
  (spawn/name name
    (lambda ()
      (parameterize ((dump-stack-trace? #f))
        (thunk)))))

(def (join-victim-or-abort! th tag)
  (with-catch
   (lambda (e)
     (unless (and (uncaught-exception? e)
                  (eq? (uncaught-exception-reason e) tag))
       (raise e))
     'aborted)
   (lambda ()
     (thread-join! th 10.0))))

(def smp-runtime-test
  (test-suite "SMP runtime, sync, and actor concurrency invariants"
    (test-case "single-slot atomic inline lock mutual exclusion, unwind safety, and owner-exit TOCTOU"
      (let* ((lock (__make-inline-lock))
             (counter 0)
             (nthreads 8)
             (iters 2000)
             (transient 32)
             (workers
              (let loop ((i 0) (acc []))
                (if (< i nthreads)
                  (loop (+ i 1)
                        (cons
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (let run ((k 0))
                               (when (< k iters)
                                 (if (= (modulo k 250) 0)
                                   (with-catch
                                    (lambda (e) #f)
                                    (lambda ()
                                      (__do-inline-lock! lock
                                        (begin
                                          (set! counter (+ counter 1))
                                          (error "synthetic unwind inside inline lock")))))
                                   (__do-inline-lock! lock
                                     (set! counter (+ counter 1))))
                                 (run (+ k 1)))))))
                         acc))
                  acc)))
             ;; Short-lived threads acquire, release, and exit immediately while
             ;; contenders spin, exercising the stale-owner TOCTOU re-check path.
             (exiting
              (let loop ((i 0) (acc []))
                (if (< i transient)
                  (loop (+ i 1)
                        (cons
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (__do-inline-lock! lock
                               (set! counter (+ counter 1))))))
                         acc))
                  acc))))
        (for-each thread-join! exiting)
        (for-each thread-join! workers)
        (check counter => (+ (* nthreads iters) transient))
        ;; Verify lock is completely unlocked after all normal + unwinding paths.
        (check (vector-ref lock 0) => #f)))

    (test-case "concurrent __shadow-class single-winner canonicalization"
      (let* ((t1 (##structure ##type-type 'smp-shadow-test-a 'smp-shadow-test-a 0 #f '#()))
             (nthreads 8)
             (results (make-vector nthreads #f))
             (threads
              (let loop ((i 0) (acc []))
                (if (< i nthreads)
                  (let ((idx i))
                    (loop (+ i 1)
                          (cons
                           (thread-start!
                            (make-thread
                             (lambda ()
                               (vector-set! results idx (__shadow-class t1)))))
                           acc)))
                  acc))))
        (for-each thread-join! threads)
        (let ((canon (vector-ref results 0)))
          (check (class-type? canon) => #t)
          (let check-all ((i 1))
            (when (< i nthreads)
              (check (eq? (vector-ref results i) canon) => #t)
              (check-all (+ i 1)))))))

    (test-case "wrap-runtime-exception re-entrancy guard prevents infinite recursion"
      (let ((raw (##with-exception-catcher
                  (lambda (e) e)
                  (lambda () (vector-ref '#() 0)))))
        (check (RuntimeException? (wrap-runtime-exception raw)) => #t)
        (parameterize ((__wrapping-runtime-exception? #t))
          ;; When already wrapping on this thread, returns raw exn directly in O(1).
          (check (eq? (wrap-runtime-exception raw) raw) => #t))))

    (test-case "concurrent eq-hash stability, hash dispersion, and GC rehash safety"
      (let* ((nobjs 256)
             (objs (let ((v (make-vector nobjs #f)))
                     (let loop ((i 0))
                       (when (< i nobjs)
                         (vector-set! v i (box i))
                         (loop (+ i 1))))
                     v))
             (nthreads 8)
             (per-thread (make-vector nthreads #f))
             (stable? (make-vector nthreads #t))
             (threads
              (let loop ((t 0) (acc []))
                (if (< t nthreads)
                  (let ((tid t))
                    (loop (+ t 1)
                          (cons
                           (thread-start!
                            (make-thread
                             (lambda ()
                               (let ((seen (make-vector nobjs #f)))
                                 (let pass ((p 0))
                                   (when (< p 4)
                                     (let idx ((i 0))
                                       (when (< i nobjs)
                                         (when (and (= tid 0) (= (modulo i 64) 0))
                                           (##gc))
                                         (let* ((obj (vector-ref objs i))
                                                (h (eq-hash obj)))
                                           (if (= p 0)
                                             (vector-set! seen i h)
                                             (unless (eqv? h (vector-ref seen i))
                                               (vector-set! stable? tid #f))))
                                         (idx (+ i 1))))
                                     (pass (+ p 1))))
                                 (vector-set! per-thread tid seen)))))
                           acc)))
                  acc))))
        (for-each thread-join! threads)
        (let ((ref0 (vector-ref per-thread 0))
              (distinct (make-hash-table-eqv)))
          (let check-t ((t 0))
            (when (< t nthreads)
              (check (vector-ref stable? t) => #t)
              (let ((cur (vector-ref per-thread t)))
                (let check-i ((i 0))
                  (when (< i nobjs)
                    (check (vector-ref cur i) => (vector-ref ref0 i))
                    (check-i (+ i 1)))))
              (check-t (+ t 1))))
          (let count-i ((i 0))
            (when (< i nobjs)
              (hash-put! distinct (vector-ref ref0 i) #t)
              (count-i (+ i 1))))
          ;; Ensure __object->eq-hash disperses distinct objects rather than colliding in 1 bucket.
          (check (>= (hash-length distinct) 200) => #t))))

    (test-case "SpinLock single-slot mutual exclusion, unwind safety, and owner-exit TOCTOU"
      (let* ((lock (SpinLock))
             (counter 0)
             (nthreads 8)
             (iters 1500)
             (transient 32)
             (workers
              (let loop ((i 0) (acc []))
                (if (< i nthreads)
                  (loop (+ i 1)
                        (cons
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (let run ((k 0))
                               (when (< k iters)
                                 (if (= (modulo k 250) 0)
                                   (with-catch
                                    (lambda (e) #f)
                                    (lambda ()
                                      (do-with-spin-lock lock
                                        (set! counter (+ counter 1))
                                        (error "synthetic unwind inside spin lock"))))
                                   (do-with-spin-lock lock
                                     (set! counter (+ counter 1))))
                                 (run (+ k 1)))))))
                         acc))
                  acc)))
             (exiting
              (let loop ((i 0) (acc []))
                (if (< i transient)
                  (loop (+ i 1)
                        (cons
                         (thread-start!
                          (make-thread
                           (lambda ()
                             (do-with-spin-lock lock
                               (set! counter (+ counter 1))))))
                         acc))
                  acc))))
        (for-each thread-join! exiting)
        (for-each thread-join! workers)
        (check counter => (+ (* nthreads iters) transient))
        (check (do-with-spin-lock lock 'unlocked) => 'unlocked)))

    (test-case "Completion and Channel concurrent SMP producer/consumer and reset safety"
      ;; Bounded channel multi-producer/multi-consumer under SMP
      (let* ((ch (make-channel 8))
             (nprod 4)
             (ncons 4)
             (per-prod 250)
             (sums (make-vector ncons 0))
             (producers
              (let loop ((p 0) (acc []))
                (if (< p nprod)
                  (loop (+ p 1)
                        (cons
                         (spawn/name 'chan-prod
                           (lambda ()
                             (let send ((k 0))
                               (when (< k per-prod)
                                 (channel-put ch k)
                                 (send (+ k 1))))))
                         acc))
                  acc)))
             (consumers
              (let loop ((c 0) (acc []))
                (if (< c ncons)
                  (let ((cid c))
                    (loop (+ c 1)
                          (cons
                           (spawn/name 'chan-cons
                             (lambda ()
                               (let recv ((total 0))
                                 (let ((v (if (= (modulo total 7) 0)
                                            (let ((x (channel-try-get ch 'empty)))
                                              (if (eq? x 'empty) (channel-get ch) x))
                                            (channel-get ch))))
                                   (if (eof-object? v)
                                     (vector-set! sums cid total)
                                     (recv (+ total v)))))))
                           acc)))
                  acc))))
        (for-each thread-join! producers)
        (channel-close ch)
        (check (channel-closed? ch) => #t)
        (for-each thread-join! consumers)
        (let ((total (let sum-loop ((i 0) (s 0))
                       (if (< i ncons)
                         (sum-loop (+ i 1) (+ s (vector-ref sums i)))
                         s)))
              (expected (* nprod (quotient (* (- per-prod 1) per-prod) 2))))
          (check total => expected)))

      ;; Completion concurrent wait/post/reset cycles
      (let ((comp (make-completion 'smp-completion)))
        (let cycle ((r 0))
          (when (< r 20)
            (let* ((observed (make-vector 4 #f))
                   (waiters
                    (let loop ((i 0) (acc []))
                      (if (< i 4)
                        (let ((idx i))
                          (loop (+ i 1)
                                (cons
                                 (spawn/name 'comp-waiter
                                   (lambda ()
                                     (vector-set! observed idx (completion-wait! comp))))
                                 acc)))
                        acc))))
              (completion-post! comp r)
              (for-each thread-join! waiters)
              (let check-w ((i 0))
                (when (< i 4)
                  (check (vector-ref observed i) => r)
                  (check-w (+ i 1))))
              (completion-reset! comp)
              (cycle (+ r 1)))))))

    (test-case "Actor SMP mailbox, concurrent request/reply, and expired-reply extraction"
      (let* ((proto "/smp-actor-test/v0")
             (nservers 4)
             (nclients 8)
             (reqs-per-client 100)
             (servers
              (let loop ((s 0) (acc []))
                (if (< s nservers)
                  (loop (+ s 1)
                        (cons
                         (spawn/name 'smp-actor-server
                           (lambda ()
                             (let serve ()
                               ;; Periodically probe non-blocking mailbox-next (else branch)
                               ;; alongside blocking receive + expired-envelope extraction.
                               (<- protocol: proto
                                   (['add a b]
                                    (--> (+ a b))
                                    (serve))
                                   ('stop
                                    (--> 'stopped))))))
                         acc))
                  (list->vector (reverse acc)))))
             (ok-counts (make-vector nclients 0))
             (clients
              (let loop ((c 0) (acc []))
                (if (< c nclients)
                  (let ((cid c))
                    (loop (+ c 1)
                          (cons
                           (spawn/name 'smp-actor-client
                             (lambda ()
                               (let ((me (actor-local-peer)))
                                 (let req ((k 0) (ok 0))
                                   (if (< k reqs-per-client)
                                     (let* ((srv (vector-ref servers (modulo (+ cid k) nservers)))
                                            (dest (LocalActor srv)))
                                       ;; Interleave expired envelopes to exercise SMP
                                       ;; mailbox-extract-and-next under concurrent sends.
                                       (when (= (modulo k 10) 0)
                                         (thread-send
                                          srv
                                          (Envelope source: me
                                                    dest: dest
                                                    message: 'stale
                                                    protocol: proto
                                                    options: (Options expire: 0))))
                                       (let ((ans (->> dest ['add cid k] proto timeout: 10)))
                                         (req (+ k 1)
                                              (if (= ans (+ cid k)) (+ ok 1) ok))))
                                     (vector-set! ok-counts cid ok))))))
                           acc)))
                  acc))))
        (for-each thread-join! clients)
        ;; Verify non-blocking mailbox-next returns mailbox-empty cleanly under SMP.
        (check (mailbox-next) => mailbox-empty)
        (let stop-loop ((s 0))
          (when (< s nservers)
            (let ((srv (vector-ref servers s)))
              (check (->> (LocalActor srv) 'stop proto timeout: 10) => 'stopped)
              (thread-join! srv 5)
              (check (thread-dead? srv) => #t))
            (stop-loop (+ s 1))))
        (let check-c ((c 0))
          (when (< c nclients)
            (check (vector-ref ok-counts c) => reqs-per-client)
            (check-c (+ c 1)))))

      ;; Verify <- skips raw non-Envelope messages without crashing in envelope-expired?.
      (let* ((proto "/smp-mixed-mailbox/v0")
             (srv (spawn/name 'smp-mixed-actor
                    (lambda ()
                      (<- protocol: proto
                          ('hello (--> 'world))))))
             (dest (LocalActor srv)))
        (thread-send srv 'raw-non-envelope-msg)
        (check (->> dest 'hello proto timeout: 5) => 'world)
        (thread-join! srv 5)
        (check (thread-dead? srv) => #t)))

    (test-case "RWLock writer-cancel recovery, Barrier, AtomicCounter, and WG under SMP"
      ;; Cancelled waiting writer must not starve subsequent readers.
      (let* ((rw (make-rwlock 'smp-rw))
             (cancel-exn (box 'cancel))
             (writer #f))
        (rwlock-read-lock! rw)
        (set! writer
          (spawn/name 'smp-cancelled-writer
            (lambda ()
              (with-catch
               (lambda (e) (eq? e cancel-exn))
               (lambda ()
                 (rwlock-write-lock! rw)
                 (rwlock-write-unlock! rw)
                 #f)))))
        ;; Wait briefly until the writer blocks on rw.wcv, then interrupt it.
        ;; In Gambit, escaping out of a thread-interrupt! thunk raises
        ;; abandoned-mutex-exception in the interrupting caller.
        (thread-sleep! 0.02)
        (with-catch
         (lambda (e)
           (unless (abandoned-mutex-exception? e)
             (raise e)))
         (lambda ()
           (thread-interrupt! writer (lambda () (raise cancel-exn)))))
        (check (thread-join! writer 5) => #t)
        ;; A second reader must still acquire the lock without starving.
        (let ((r2 (spawn/name 'smp-reader2
                    (lambda ()
                      (with-read-lock rw (lambda () 'ok))))))
          (check (thread-join! r2 5) => 'ok))
        (rwlock-read-unlock! rw))

      ;; AtomicCounter + WG + Barrier concurrent stress
      (let* ((ctr (AtomicCounter 0))
             (nworkers 8)
             (per-worker 500)
             (bar (make-barrier nworkers))
             (wg (make-wg nworkers)))
        (let loop ((w 0))
          (when (< w nworkers)
            (wg-add! wg
              (lambda ()
                (barrier-post! bar)
                (barrier-wait! bar)
                (let inc ((k 0))
                  (when (< k per-worker)
                    (increment-atomic-counter! ctr 1)
                    (inc (+ k 1))))))
            (loop (+ w 1))))
        (wg-wait! wg)
        (check (increment-atomic-counter! ctr 0) => (* nworkers per-worker))))

    (test-case "Dynamic-core MOP specialize-class, bind-method!, and Interface prototype publication race torture"
      (let* ((rounds 24)
             (nthreads (smp-core-count))
             (ok-count (make-atomic-fxbox 0)))
        (let rloop ((r 0))
          (when (< r rounds)
            (let* ((cname (string->symbol (string-append "smp-mop-cls-" (number->string r))))
                   (klass (make-class-type cname cname [] '(val) '((struct: . #t)) #f))
                   (iface-type (make-class-type
                                (string->symbol (string-append "smp-iface-" (number->string r)))
                                'smp-iface [interface-instance::t] [] '((struct: . #t)) #f))
                   (desc (make-interface-descriptor iface-type '(get-val)))
                   (bar (make-barrier nthreads)))
              (bind-method! klass 'get-val (lambda (self) (##unchecked-structure-ref self 1 klass #f)))
              (let ((threads
                     (let tloop ((i 0) (acc []))
                       (if (< i nthreads)
                         (let ((tid i))
                           (tloop (+ i 1)
                                  (cons
                                   (spawn/name 'mop-race
                                     (lambda ()
                                       (let ((inst (##structure klass (+ r tid))))
                                         (barrier-post! bar)
                                         (barrier-wait! bar)
                                         ;; Concurrent specialize-class + interface cast + method call!
                                         (let* ((spec (specialize-class klass))
                                                (iface (cast desc inst))
                                                (m (##unchecked-structure-ref iface 2 #f #f))
                                                (v (m (&interface-instance-object iface))))
                                           (when (and spec (= v (+ r tid)))
                                             (atomic-fxbox-fetch-add! ok-count 1 (memory-order relaxed)))))))
                                   acc)))
                         acc))))
                (for-each thread-join! threads)))
            (rloop (+ r 1))))
        (check (atomic-fxbox-ref ok-count (memory-order acquire)) => (* rounds nthreads))))

    (test-case "Dynamic-core Lock-Free RWLock read/write interleaving, locked-hash-table & Completion weak-memory torture"
      ;; 1. Atomic reader fast-path + concurrent writer interleaving on RWLock + locked-hash-table
      (let* ((nthreads (smp-core-count))
             (nwriters 2)
             (rw (make-rwlock 'smp-fast-rw))
             (shared-a 0)
             (shared-b 0)
             (inconsistent (make-atomic-fxbox 0))
             (ht (make-hash-table lock: (make-rwlock 'smp-ht-rw)))
             (bar (make-barrier nthreads))
             (workers
              (let loop ((i 0) (acc []))
                (if (< i nthreads)
                  (let ((tid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'rw-torture
                             (lambda ()
                               (barrier-post! bar)
                               (barrier-wait! bar)
                               (if (< tid nwriters)
                                 ;; writers updating invariant shared-a == shared-b + hash-table
                                 (let wloop ((k 0))
                                   (when (< k 400)
                                     (with-write-lock rw
                                       (lambda ()
                                         (set! shared-a (+ shared-a 1))
                                         (set! shared-b (+ shared-b 1))))
                                     (hash-put! ht (modulo k 32) (+ tid k))
                                     (wloop (+ k 1))))
                                 ;; lock-free readers verifying shared-a == shared-b + reading hash-table
                                 (let rloop ((k 0))
                                   (when (< k 2000)
                                     (with-read-lock rw
                                       (lambda ()
                                         (unless (= shared-a shared-b)
                                           (atomic-fxbox-fetch-add! inconsistent 1 (memory-order relaxed)))))
                                     (hash-get ht (modulo k 32))
                                     (rloop (+ k 1)))))))
                           acc)))
                  acc))))
        (for-each thread-join! workers)
        (check (atomic-fxbox-ref inconsistent (memory-order acquire)) => 0)
        (check shared-a => (* nwriters 400))
        (check shared-b => (* nwriters 400)))

      ;; 2. Completion ARM64 acquire/release publication race torture (200 rounds x 8 readers)
      (let ((bad (make-atomic-fxbox 0)))
        (let rloop ((r 0))
          (when (< r 200)
            (let* ((c (make-completion 'arm64-comp))
                   (payload (vector r (* r 2) (* r 3) (* r 4)))
                   (readers
                    (let loop ((i 0) (acc []))
                      (if (< i 8)
                        (loop (+ i 1)
                              (cons
                               (spawn/name 'comp-poll
                                 (lambda ()
                                   ;; Half poll completion-ready? lock-free, half block in completion-wait!
                                   (let ((v (if (= (modulo i 2) 0)
                                              (let spin ()
                                                (if (completion-ready? c)
                                                  (completion-wait! c)
                                                  (begin (thread-yield!) (spin))))
                                              (completion-wait! c))))
                                     (unless (and (vector? v)
                                                  (= (vector-ref v 0) r)
                                                  (= (vector-ref v 3) (* r 4)))
                                       (atomic-fxbox-fetch-add! bad 1 (memory-order relaxed))))))
                               acc))
                        acc))))
              (completion-post! c payload)
              (for-each thread-join! readers))
            (rloop (+ r 1))))
        (check (atomic-fxbox-ref bad (memory-order acquire)) => 0))

      ;; 3. Channel reader-abort recovery (cancelled waiter must not strand remaining readers!)
      (let* ((ch (make-channel 1))
             (cancel-exn (box 'chan-cancel))
             (r1 (spawn/name 'chan-cancel-r1
                   (lambda ()
                     (with-catch (lambda (e) (eq? e cancel-exn))
                                 (lambda () (channel-get ch) #f)))))
             (r2 (spawn/name 'chan-live-r2
                   (lambda () (channel-get ch)))))
        (thread-sleep! 0.02)
        (with-catch (lambda (e) (unless (abandoned-mutex-exception? e) (raise e)))
                    (lambda () (thread-interrupt! r1 (lambda () (raise cancel-exn)))))
        (check (thread-join! r1 5) => #t)
        (channel-put ch 'delivered-to-r2)
        (check (thread-join! r2 5) => 'delivered-to-r2)))

    (test-case "Striped RWLock cross-processor migration, unbalanced-unlock detection & 16-thread write exclusivity"
      ;; 1. Unbalanced read-unlock when idle AND when write-locked must raise ContextError
      ;;    without corrupting per-processor stripes.
      (let ((rw (make-rwlock 'smp-striped-err)))
        (check-exception (rwlock-read-unlock! rw) ContextError?)
        (check (rwlock-readers rw) => 0)
        ;; Also verify unbalanced read-unlock while a writer holds the lock (ws == 1)
        (rwlock-write-lock! rw)
        (let ((unbal
               (spawn/name 'unbal-during-write
                 (lambda ()
                   (with-catch
                    (lambda (e) (ContextError? e))
                    (lambda ()
                      (rwlock-read-unlock! rw)
                      #f))))))
          (check (thread-join! unbal 5) => #t))
        (rwlock-write-unlock! rw)
        (check (rwlock-readers rw) => 0))

      ;; 2. Cross-processor green-thread migration between rwlock-read-lock! and
      ;;    rwlock-read-unlock! across ALL VM processors interleaved with concurrent writers.
      (let* ((rw (make-rwlock 'smp-striped-mig))
             (nprocs (max 1 (##current-vm-processor-count)))
             (nreaders (max 4 nprocs))
             (nwriters 4)
             (bar (make-barrier (+ nreaders nwriters)))
             (active-writers (make-atomic-fxbox 0))
             (write-overlap (make-atomic-fxbox 0))
             (read-corrupt (make-atomic-fxbox 0))
             (val-a 0)
             (val-b 0)
             (readers
              (let loop ((i 0) (acc []))
                (if (< i nreaders)
                  (let ((rid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'striped-mig-reader
                             (lambda ()
                               (barrier-post! bar)
                               (barrier-wait! bar)
                               (let iter ((k 0))
                                 (when (< k 200)
                                   (let ((p1 (fxmodulo (+ rid k) nprocs))
                                         (p2 (fxmodulo (+ rid k 1) nprocs)))
                                     (when (> nprocs 1)
                                       (##thread-migrate-to! p1))
                                     (rwlock-read-lock! rw)
                                     (unless (= val-a val-b)
                                       (atomic-fxbox-fetch-add! read-corrupt 1 (memory-order relaxed)))
                                     (when (> nprocs 1)
                                       (##thread-migrate-to! p2))
                                     (rwlock-read-unlock! rw))
                                   (iter (+ k 1))))))
                           acc)))
                  acc)))
             (writers
              (let loop ((i 0) (acc []))
                (if (< i nwriters)
                  (loop (+ i 1)
                        (cons
                         (spawn/name 'striped-mig-writer
                           (lambda ()
                             (barrier-post! bar)
                             (barrier-wait! bar)
                             (let iter ((k 0))
                               (when (< k 100)
                                 (with-write-lock rw
                                   (lambda ()
                                     (let ((prev (atomic-fxbox-fetch-add! active-writers 1 (memory-order acquire-release))))
                                       (when (> prev 0)
                                         (atomic-fxbox-fetch-add! write-overlap 1 (memory-order relaxed))))
                                     (set! val-a (+ val-a 1))
                                     (thread-yield!)
                                     (set! val-b (+ val-b 1))
                                     (atomic-fxbox-fetch-sub! active-writers 1 (memory-order acquire-release))))
                                 (iter (+ k 1))))))
                         acc))
                  acc))))
        (for-each thread-join! readers)
        (for-each thread-join! writers)
        (check (atomic-fxbox-ref write-overlap (memory-order acquire)) => 0)
        (check (atomic-fxbox-ref read-corrupt (memory-order acquire)) => 0)
        (check val-a => (* nwriters 100))
        (check val-b => (* nwriters 100))
        (check (rwlock-readers rw) => 0)))

    (test-case "Property: dynamic 2x oversubscribed STW-GC allocation & async-abort storm on __do-inline-lock!"
      ;; Part A: heavy heap allocation + periodic ##gc inside __do-inline-lock! while
      ;; 2x-oversubscribed peers spin on the same inline lock (proves zero STW-GC AB-BA deadlock).
      (let* ((pcount (smp-core-count))
             (nworkers (fx* pcount 2))
             (lk (__make-inline-lock))
             (owner-witness (vector #f))
             (violations (make-atomic-fxbox 0))
             (total (make-atomic-fxbox 0))
             (workers
              (let loop ((i 0) (acc []))
                (if (< i nworkers)
                  (let ((wid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'inline-gc-worker
                             (lambda ()
                               (let ((self (current-thread)))
                                 (let iter ((k 0))
                                   (when (< k 60)
                                     (__do-inline-lock! lk
                                       (begin
                                         (vector-set! owner-witness 0 self)
                                         (let ((buf (make-vector 1024 k)))
                                           (when (and (= wid 0) (= (modulo k 15) 0))
                                             (##gc))
                                           (unless (eq? (vector-ref owner-witness 0) self)
                                             (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))
                                           (when (= (vector-ref buf 0) k)
                                             (atomic-fxbox-fetch-add! total 1 (memory-order relaxed))))))
                                     (iter (+ k 1))))
                                 'ok)))
                           acc)))
                  acc))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) workers)
        (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
        (check (atomic-fxbox-ref total (memory-order acquire)) => (* nworkers 60))
        (check (vector-ref lk 0) => #f))

      ;; Part B: async ##thread-intr! storm against victims inside __do-inline-lock!
      ;; Proves zero leaked inline lock and zero mutual-exclusion violation.
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (lk (__make-inline-lock))
             (owner-witness (vector #f))
             (violations (make-atomic-fxbox 0))
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (loop (+ i 1)
                        (cons
                         (spawn-storm-victim 'inline-abort-victim 'inline-storm-abort
                           (lambda ()
                             (let ((self (current-thread))
                                   (k 0))
                               (let outer ()
                                 (with-catch
                                  (lambda (e)
                                    (if (eq? e 'inline-storm-abort) (outer) (raise e)))
                                  (lambda ()
                                    (let iter ()
                                      (when (< k 120)
                                        (let ((cur k))
                                          (set! k (+ cur 1))
                                          (__do-inline-lock! lk
                                            (begin
                                              (vector-set! owner-witness 0 self)
                                              (when (= (modulo cur 4) 0)
                                                (thread-yield!))
                                              (unless (eq? (vector-ref owner-witness 0) self)
                                                (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed))))))
                                        (iter))))))
                               'ok)))
                         acc))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (loop (+ i 1)
                        (cons
                         (spawn/name 'inline-abort-survivor
                           (lambda ()
                             (let ((self (current-thread)))
                               (let iter ((k 0))
                                 (when (< k 120)
                                   (__do-inline-lock! lk
                                     (begin
                                       (vector-set! owner-witness 0 self)
                                       (when (= (modulo k 5) 0)
                                         (thread-yield!))
                                       (unless (eq? (vector-ref owner-witness 0) self)
                                         (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))))
                                   (iter (+ k 1))))
                               'ok)))
                         acc))
                  acc)))
             (attacker
              (spawn/name 'inline-abort-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 150))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'inline-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'inline-storm-abort)) victims)
        (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
        (check (vector-ref lk 0) => #f)
        (check (__do-inline-lock! lk 'healthy) => 'healthy)))

    (test-case "Property: dynamic 2x oversubscribed async-abort storm on runtime with-lock & with-dynamic-lock"
      ;; 1. with-lock / do-with-lock async-abort storm: verifies zero pre-handler leak,
      ;;    zero contended handoff leak, and zero post-unlock peer-mutex theft.
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (mx (make-mutex 'runtime-with-lock-storm))
             (owner-witness (vector #f))
             (violations (make-atomic-fxbox 0))
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (loop (+ i 1)
                        (cons
                         (spawn-storm-victim 'with-lock-victim 'with-lock-storm-abort
                           (lambda ()
                             (let ((self (current-thread))
                                   (k 0))
                               (let outer ()
                                 (with-catch
                                  (lambda (e)
                                    (if (eq? e 'with-lock-storm-abort) (outer) (raise e)))
                                  (lambda ()
                                    (let iter ()
                                      (when (< k 150)
                                        (let ((cur k))
                                          (set! k (+ cur 1))
                                          (with-lock mx
                                            (lambda ()
                                              (vector-set! owner-witness 0 self)
                                              (when (= (modulo cur 3) 0)
                                                (thread-yield!))
                                              (unless (eq? (vector-ref owner-witness 0) self)
                                                (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed))))))
                                        (iter))))))
                               'ok)))
                         acc))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (loop (+ i 1)
                        (cons
                         (spawn/name 'with-lock-survivor
                           (lambda ()
                             (let ((self (current-thread)))
                               (let iter ((k 0))
                                 (when (< k 150)
                                   (do-with-lock mx
                                     (vector-set! owner-witness 0 self)
                                     (when (= (modulo k 4) 0)
                                       (thread-yield!))
                                     (unless (eq? (vector-ref owner-witness 0) self)
                                       (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed))))
                                   (iter (+ k 1))))
                               'ok)))
                         acc))
                  acc)))
             (attacker
              (spawn/name 'with-lock-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 150))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'with-lock-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'with-lock-storm-abort)) victims)
        (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
        (check (mutex-state mx) => 'not-abandoned)
        (check (with-lock mx (lambda () 'recovered)) => 'recovered))

      ;; 2. with-dynamic-lock continuation escape/re-entry + non-abortive handler + async-abort storm
      (let* ((mx (make-mutex 'runtime-dyn-lock))
             (saved-k #f)
             (held-on-reentry? #f)
             (res (let/cc done
                    (let ((v (let/cc outer
                               (with-dynamic-lock mx
                                 (lambda ()
                                   (let/cc inner
                                     (set! saved-k inner)
                                     (outer 'escaped))
                                   (set! held-on-reentry? (eq? (mutex-state mx) (current-thread)))
                                   'resumed)))))
                      (done v)))))
        (cond
         ((eq? res 'escaped)
          (check (mutex-state mx) => 'not-abandoned)
          (let ((k saved-k))
            (set! saved-k #f)
            (k (void))))
         (else
          (check res => 'resumed)
          (check held-on-reentry? => #t)
          (check (mutex-state mx) => 'not-abandoned)))
        ;; Non-abortive exception handler inside with-dynamic-lock must still see mx held!
        (let ((held-in-handler? #f))
          (check (with-exception-handler
                  (lambda (e)
                    (set! held-in-handler? (eq? (mutex-state mx) (current-thread)))
                    'handled)
                  (lambda ()
                    (with-dynamic-lock mx
                      (lambda () (raise 'non-abortive)))))
                 => 'handled)
          (check held-in-handler? => #t)
          (check (mutex-state mx) => 'not-abandoned)))

      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (mx (make-mutex 'runtime-dyn-lock-storm))
             (owner-witness (vector #f))
             (violations (make-atomic-fxbox 0))
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (loop (+ i 1)
                        (cons
                         (spawn-storm-victim 'dyn-lock-victim 'dyn-lock-storm-abort
                           (lambda ()
                             (let ((self (current-thread))
                                   (k 0))
                               (let outer ()
                                 (with-catch
                                  (lambda (e)
                                    (if (eq? e 'dyn-lock-storm-abort) (outer) (raise e)))
                                  (lambda ()
                                    (let iter ()
                                      (when (< k 100)
                                        (let ((cur k))
                                          (set! k (+ cur 1))
                                          (with-dynamic-lock mx
                                            (lambda ()
                                              (vector-set! owner-witness 0 self)
                                              (when (= (modulo cur 3) 0)
                                                (thread-yield!))
                                              (unless (eq? (vector-ref owner-witness 0) self)
                                                (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed))))))
                                        (iter))))))
                               'ok)))
                         acc))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (loop (+ i 1)
                        (cons
                         (spawn/name 'dyn-lock-survivor
                           (lambda ()
                             (let ((self (current-thread)))
                               (let iter ((k 0))
                                 (when (< k 100)
                                   (with-dynamic-lock mx
                                     (lambda ()
                                       (vector-set! owner-witness 0 self)
                                       (when (= (modulo k 4) 0)
                                         (thread-yield!))
                                       (unless (eq? (vector-ref owner-witness 0) self)
                                         (atomic-fxbox-fetch-add! violations 1 (memory-order relaxed)))))
                                   (iter (+ k 1))))
                               'ok)))
                         acc))
                  acc)))
             (attacker
              (spawn/name 'dyn-lock-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 120))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'dyn-lock-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'dyn-lock-storm-abort)) victims)
        (check (atomic-fxbox-ref violations (memory-order acquire)) => 0)
        (check (mutex-state mx) => 'not-abandoned)
        (check (with-dynamic-lock mx (lambda () 'recovered)) => 'recovered)))

    (test-case "Property: dynamic 2x oversubscribed single-shot async-abort on with-unwind-protect!"
      ;; For every worker that enters `with-unwind-protect!` and receives at most one
      ;; targeted async ##thread-intr! while inside K, cleanup must run EXACTLY ONCE
      ;; (never skipped, never duplicated).
      (let* ((pcount (smp-core-count))
             (nworkers (fx* pcount 2))
             (rounds 8)
             (skip-count (make-atomic-fxbox 0))
             (dup-count (make-atomic-fxbox 0)))
        (let rloop ((r 0))
          (when (< r rounds)
            (let* ((entered (make-vector nworkers #f))
                   (ran (make-vector nworkers #f))
                   (bar (make-barrier (+ nworkers 1)))
                   (threads
                    (let loop ((i 0) (acc []))
                      (if (< i nworkers)
                        (let ((wid i)
                              (eb (make-atomic-fxbox 0))
                              (rb (make-atomic-fxbox 0)))
                          (vector-set! entered wid eb)
                          (vector-set! ran wid rb)
                          (loop (+ i 1)
                                (cons
                                 (spawn-storm-victim 'unwind-protect-worker 'unwind-once-abort
                                   (lambda ()
                                     (with-catch
                                      (lambda (e)
                                        (unless (eq? e 'unwind-once-abort)
                                          (raise e))
                                        'aborted)
                                      (lambda ()
                                        (with-unwind-protect!
                                         (lambda ()
                                           (atomic-fxbox-set! eb 1 (memory-order release))
                                           (barrier-post! bar)
                                           (barrier-wait! bar)
                                           ;; Stay inside K long enough that the single-shot
                                           ;; async interrupt lands inside K rather than aborting
                                           ;; the interpreted test-harness cleanup closure.
                                           (thread-sleep! 0.02)
                                           'normal)
                                         (lambda ()
                                           (atomic-fxbox-fetch-add! rb 1 (memory-order acquire-release))))))))
                                 acc)))
                        acc))))
              ;; Wait until every worker is inside K, then deliver at most ONE interrupt to half.
              (barrier-post! bar)
              (barrier-wait! bar)
              (let shoot ((i 0) (rest (reverse threads)))
                (when (pair? rest)
                  (when (= (modulo i 2) 0)
                    (async-abort! (car rest) 'unwind-once-abort))
                  (shoot (+ i 1) (cdr rest))))
              (for-each (lambda (th) (join-victim-or-abort! th 'unwind-once-abort)) threads)
              (let chk ((i 0))
                (when (< i nworkers)
                  (let ((e (atomic-fxbox-ref (vector-ref entered i) (memory-order acquire)))
                        (c (atomic-fxbox-ref (vector-ref ran i) (memory-order acquire))))
                    (when (= e 1)
                      (when (= c 0)
                        (atomic-fxbox-fetch-add! skip-count 1 (memory-order relaxed)))
                      (when (> c 1)
                        (atomic-fxbox-fetch-add! dup-count 1 (memory-order relaxed)))))
                  (chk (+ i 1)))))
            (rloop (+ r 1))))
        (check (atomic-fxbox-ref skip-count (memory-order acquire)) => 0)
        (check (atomic-fxbox-ref dup-count (memory-order acquire)) => 0)))

    (test-case "Property: dynamic 2x oversubscribed make-atomic-promise & locked-hash-table async-abort storm"
      ;; 1. make-atomic-promise concurrent forcing + error recovery + async-abort storm
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount))
        ;; First forcer fails -> mutex must be released cleanly so next forcer succeeds once.
        (let* ((attempts (make-atomic-fxbox 0))
               (p (make-atomic-promise
                   (lambda ()
                     (let ((n (atomic-fxbox-fetch-add! attempts 1 (memory-order acquire-release))))
                       (if (= n 0)
                         (error "transient atomic-promise failure")
                         'recovered-value))))))
          (check-exception (force p) Error?)
          (check (force p) => 'recovered-value)
          (check (force p) => 'recovered-value)
          (check (atomic-fxbox-ref attempts (memory-order acquire)) => 2))

        ;; Un-attacked 2x-oversubscribed single-flight & SMP ##force-out-of-line race check:
        ;; 64 rounds of tight concurrent `(force p)` prove thunk runs EXACTLY once AND
        ;; Gambit's internal promise thunk slot `pstate[1]` is never cleared to #f (which
        ;; previously caused concurrent ARM64 SIGSEGV inside ##force-out-of-line).
        (let rloop ((r 0))
          (when (< r 64)
            (let* ((evals (make-atomic-fxbox 0))
                   (expected (vector 'single-flight r (* r 3)))
                   (p (make-atomic-promise
                       (lambda ()
                         (atomic-fxbox-fetch-add! evals 1 (memory-order acquire-release))
                         expected)))
                   (nworkers (fx* pcount 2))
                   (bar (make-barrier nworkers))
                   (threads
                    (let loop ((i 0) (acc []))
                      (if (< i nworkers)
                        (loop (+ i 1)
                              (cons
                               (spawn/name 'promise-single-flight
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (force p)))
                               acc))
                        acc))))
              (for-each (lambda (th) (check (eq? (thread-join! th 10.0) expected) => #t)) threads)
              (check (atomic-fxbox-ref evals (memory-order acquire)) => 1)
              (check (procedure? (##vector-ref (##promise-state p) 1)) => #t))
            (rloop (+ r 1))))

        ;; 16 rounds of 2x-oversubscribed concurrent forcing under async-abort storm
        (let rloop ((r 0))
          (when (< r 16)
            (let* ((evals (make-atomic-fxbox 0))
                   (expected (vector 'atomic-val r (* r 7)))
                   (p (make-atomic-promise
                       (lambda ()
                         (thread-yield!)
                         (atomic-fxbox-fetch-add! evals 1 (memory-order acquire-release))
                         expected)))
                   (bar (make-barrier (+ nvictims nsurvivors 1)))
                   (victims
                    (let loop ((i 0) (acc []))
                      (if (< i nvictims)
                        (loop (+ i 1)
                              (cons
                               (spawn-storm-victim 'promise-victim 'promise-storm-abort
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (with-catch
                                    (lambda (e)
                                      (if (eq? e 'promise-storm-abort) 'aborted (raise e)))
                                    (lambda () (force p)))))
                               acc))
                        acc)))
                   (survivors
                    (let loop ((i 0) (acc []))
                      (if (< i nsurvivors)
                        (loop (+ i 1)
                              (cons
                               (spawn/name 'promise-survivor
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (force p)))
                               acc))
                        acc))))
              ;; Synchronize on bar BEFORE aborting victims so no victim is killed
              ;; before posting bar (which would strand survivors at bar).
              (barrier-post! bar)
              (barrier-wait! bar)
              (for-each
               (lambda (v)
                 (async-abort! v 'promise-storm-abort))
               victims)
              (for-each
               (lambda (th)
                 (check (eq? (thread-join! th 10.0) expected) => #t))
               survivors)
              (for-each (lambda (v) (join-victim-or-abort! v 'promise-storm-abort)) victims)
              (let ((ev (atomic-fxbox-ref evals (memory-order acquire))))
                (check (and (>= ev 1) (<= ev (+ nvictims 1))) => #t)))
            (rloop (+ r 1)))))

      ;; 2. Mutex-backed locked-hash-table async-abort storm
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (mx (make-mutex 'locked-ht-storm))
             (ht (make-hash-table lock: mx))
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (let ((vid i))
                    (loop (+ i 1)
                          (cons
                           (spawn-storm-victim 'locked-ht-victim 'locked-ht-storm-abort
                             (lambda ()
                               (let ((k 0))
                                 (let outer ()
                                   (with-catch
                                    (lambda (e)
                                      (if (eq? e 'locked-ht-storm-abort) (outer) (raise e)))
                                    (lambda ()
                                      (let iter ()
                                        (when (< k 100)
                                          (let ((cur k))
                                            (set! k (+ cur 1))
                                            (hash-put! ht (modulo (+ vid cur) 32) cur)
                                            (hash-get ht (modulo cur 32)))
                                          (iter)))))))
                               'ok))
                           acc)))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (let ((sid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'locked-ht-survivor
                             (lambda ()
                               (let iter ((k 0))
                                 (when (< k 100)
                                   (hash-put! ht (+ 100 (modulo (+ sid k) 32)) k)
                                   (hash-get ht (+ 100 (modulo k 32)))
                                   (iter (+ k 1))))
                               'ok))
                           acc)))
                  acc)))
             (attacker
              (spawn/name 'locked-ht-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 120))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'locked-ht-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'locked-ht-storm-abort)) victims)
        (check (mutex-state mx) => 'not-abandoned)
        (hash-put! ht 'post-storm 'alive)
        (check (hash-get ht 'post-storm) => 'alive)))

    (test-case "Property: dynamic 2x oversubscribed load-module & list-modules error/abort resilience"
      ;; Verifies __load-mx is never leaked by concurrent missing-module lookups or
      ;; async ##thread-intr! during load-module / list-modules / module-load-order.
      (let* ((pcount (smp-core-count))
             (nvictims pcount)
             (nsurvivors pcount)
             (stop (make-atomic-fxbox 0))
             (victims
              (let loop ((i 0) (acc []))
                (if (< i nvictims)
                  (let ((vid i))
                    (loop (+ i 1)
                          (cons
                           (spawn-storm-victim 'loader-victim 'loader-storm-abort
                             (lambda ()
                               (let ((k 0))
                                 (let outer ()
                                   (with-catch
                                    (lambda (e)
                                      (if (eq? e 'loader-storm-abort) (outer) (raise e)))
                                    (lambda ()
                                      (let iter ()
                                        (when (< k 40)
                                          (let ((cur k))
                                            (set! k (+ cur 1))
                                            (with-catch
                                             (lambda (e)
                                               (when (eq? e 'loader-storm-abort)
                                                 (raise e))
                                               #f)
                                             (lambda ()
                                               (load-module
                                                (string-append "nonexistent/smp/m4-v"
                                                               (number->string vid) "-"
                                                               (number->string cur)))))
                                            (list-modules))
                                          (iter)))))))
                               'ok))
                           acc)))
                  acc)))
             (survivors
              (let loop ((i 0) (acc []))
                (if (< i nsurvivors)
                  (let ((sid i))
                    (loop (+ i 1)
                          (cons
                           (spawn/name 'loader-survivor
                             (lambda ()
                               (let iter ((k 0))
                                 (when (< k 40)
                                   (with-catch
                                    (lambda (e) #f)
                                    (lambda ()
                                      (load-module
                                       (string-append "nonexistent/smp/m4-s"
                                                      (number->string sid) "-"
                                                      (number->string k)))))
                                   (check (list? (list-modules)) => #t)
                                   (check (module-load-order "gerbil/runtime/util") => 0)
                                   (iter (+ k 1))))
                               'ok))
                           acc)))
                  acc)))
             (attacker
              (spawn/name 'loader-attacker
                (lambda ()
                  (let lp ((round 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< round 80))
                      (async-abort! (list-ref victims (modulo round nvictims)) 'loader-storm-abort)
                      (thread-sleep! 0.0002)
                      (lp (+ round 1))))))))
        (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) survivors)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        (for-each (lambda (v) (join-victim-or-abort! v 'loader-storm-abort)) victims)
        (check (list? (list-modules)) => #t)
        (check (module-load-order "gerbil/runtime/util") => 0)))

    (test-case "with-lock unwind propagates async abort without swallowing into uncaught exception"
      (let* ((cores (smp-core-count))
             (nworkers (fx* 2 cores))
             (mx (make-mutex 'with-lock-unwind-test))
             (abort-tag (gensym 'wl-abort))
             (inner-tag (gensym 'wl-inner))
             (stop (make-atomic-fxbox 0))
             (victims
              (let mk ((i 0) (acc []))
                (if (< i nworkers)
                  (mk (+ i 1)
                      (cons
                       (spawn-storm-victim `(wl-unwind-v ,i) abort-tag
                         (lambda ()
                           (let lp ((k 0))
                             (when (< k 150)
                               (with-catch
                                (lambda (e)
                                  (unless (or (eq? e inner-tag) (eq? e abort-tag))
                                    (raise e)))
                                (lambda ()
                                  (with-lock mx
                                    (lambda ()
                                      (raise inner-tag)))))
                               (lp (+ k 1))))
                           'ok))
                       acc))
                  acc)))
             (attacker
              (spawn/name 'wl-unwind-attacker
                (lambda ()
                  (let lp ((r 0))
                    (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                               (< r 120))
                      (async-abort! (list-ref victims (modulo r nworkers)) abort-tag)
                      (thread-sleep! 0.0001)
                      (lp (+ r 1))))))))
        (for-each (lambda (v)
                    (let ((res (join-victim-or-abort! v abort-tag)))
                      (check (or (eq? res 'ok) (eq? res 'aborted)) => #t)))
                  victims)
        (atomic-fxbox-set! stop 1 (memory-order release))
        (thread-join! attacker 10.0)
        ;; Mutex must remain cleanly lockable after the abort-during-unwind storm
        (check (with-lock mx (lambda () 'healthy)) => 'healthy)))

    (test-case "concurrent load-path mutation and load-module lookup under SMP"
      (let* ((cores (smp-core-count))
             (nworkers (fx* 2 cores))
             (saved (load-path))
             (bar (make-barrier (+ nworkers 1))))
        (unwind-protect
          (let ((workers
                 (let mk ((i 0) (acc []))
                   (if (< i nworkers)
                     (mk (+ i 1)
                         (cons
                          (spawn/name `(smp-load-path ,i)
                            (lambda ()
                              (barrier-post! bar)
                              (barrier-wait! bar)
                              (let lp ((k 0))
                                (when (< k 40)
                                  (case (modulo (+ i k) 3)
                                    ((0) (add-load-path! (string-append "/tmp/gerbil-smp-lp-" (number->string i))))
                                    ((1) (let ((lp-now (load-path)))
                                           (check (list? lp-now) => #t)
                                           (check (andmap string? lp-now) => #t)))
                                    (else (set-load-path! saved)))
                                  (lp (+ k 1))))
                              'ok))
                          acc))
                     acc))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (for-each (lambda (th) (check (thread-join! th 10.0) => 'ok)) workers))
          (set-load-path! saved))
        (check (load-path) => saved)))

    (test-case "M14: sharded non-actor thread-locals, atomic runtime globals, CoW __core, and DCLP once-init"
      (let* ((cores (smp-core-count))
             (nworkers (fx* 2 cores))
             (bar (make-barrier (+ nworkers 1))))
        ;; 1. Oversubscribed non-actor threads (spawn-thread, NOT actor-thread) hammering
        ;;    256B-isolated sharded thread-local-ref/get/set!/delete!
        (let ((workers
               (let mk ((i 0) (acc []))
                 (if (< i nworkers)
                   (let ((wid i))
                     (mk (+ i 1)
                         (cons
                          (spawn-thread
                           (lambda ()
                             (barrier-post! bar)
                             (barrier-wait! bar)
                             (let lp ((k 0))
                               (when (< k 300)
                                 (let ((key (if (= (modulo k 2) 0) 'm14-k1 'm14-k2))
                                       (val (+ (* wid 1000) k)))
                                   (thread-local-set! key val)
                                   (unless (eqv? (thread-local-get key) val)
                                     (error "thread-local mismatch" wid k))
                                   (when (= (modulo k 5) 0)
                                     (thread-local-delete! key)
                                     (unless (eq? (thread-local-ref key 'gone) 'gone)
                                       (error "thread-local delete failed" wid k))))
                                 (lp (+ k 1))))
                             'ok))
                          acc)))
                   acc))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) workers))

        ;; 2. Concurrent atomic hook updates (unhandled-actor-exception-hook-set!) vs
        ;;    throwing actor threads + concurrent build-manifest/gerbil-greeting readers/writers
        (let* ((saved-hook (unhandled-actor-exception-hook))
               (saved-greeting (gerbil-greeting))
               (saved-manifest (build-manifest))
               (hook-hits (make-atomic-fxbox 0))
               (stop (make-atomic-fxbox 0))
               (bar2 (make-barrier (+ nworkers 2))))
          (unwind-protect
            (let* ((toggler
                    (spawn/name 'm14-hook-toggler
                      (lambda ()
                        (barrier-post! bar2)
                        (barrier-wait! bar2)
                        (let lp ((k 0))
                          (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                                     (< k 400))
                            (unhandled-actor-exception-hook-set!
                             (if (= (modulo k 2) 0)
                               (lambda (_cont _exn)
                                 (atomic-fxbox-fetch-add! hook-hits 1 (memory-order relaxed)))
                               #f))
                            (gerbil-greeting-set!
                             (if (= (modulo k 2) 0) saved-greeting "Gerbil SMP M14"))
                            (build-manifest-set! saved-manifest)
                            (lp (+ k 1))))
                        'ok)))
                   (workers
                    (let mk ((i 0) (acc []))
                      (if (< i nworkers)
                        (mk (+ i 1)
                            (cons
                             (spawn/name `(m14-rt-globals ,i)
                               (lambda ()
                                 (barrier-post! bar2)
                                 (barrier-wait! bar2)
                                 ;; Exercise atomic DCLP idempotence on runtime/expander init
                                 (gerbil-runtime-init! '())
                                 (gerbil-load-expander!)
                                 (let lp ((k 0))
                                   (when (< k 40)
                                     ;; Exercise wait-free CoW __core-resolve + serialized __core-bind-syntax!
                                     (check (and (__core-resolve '%#begin) #t) => #t)
                                     (check (string? (gerbil-greeting)) => #t)
                                     (check (list? (build-manifest)) => #t)
                                     (when (= (modulo (+ i k) 17) 0)
                                       (let ((sym (string->symbol
                                                   (string-append "__m14-core-test-"
                                                                  (number->string i) "-"
                                                                  (number->string k)))))
                                         (__core-bind-syntax! sym (lambda (stx) stx))
                                         (check (and (__core-resolve sym) #t) => #t)))
                                     (when (= (modulo k 10) 0)
                                       (let ((t (spawn/name 'm14-boom
                                                  (lambda ()
                                                    (parameterize ((dump-stack-trace? #f))
                                                      (raise 'm14-expected-boom))))))
                                         (with-catch void (lambda () (thread-join! t 5.0)))))
                                     (lp (+ k 1))))
                                 'ok))
                             acc))
                        acc))))
              (barrier-post! bar2)
              (barrier-wait! bar2)
              (for-each (lambda (th) (check (thread-join! th 20.0) => 'ok)) workers)
              (atomic-fxbox-set! stop 1 (memory-order release))
              (check (thread-join! toggler 10.0) => 'ok))
            (begin
              (unhandled-actor-exception-hook-set! saved-hook)
              (gerbil-greeting-set! saved-greeting)
              (build-manifest-set! saved-manifest))))))

    (test-case "M15 gc-table atomic rehash publication, actor-thread-state acquire/release, and pure symbolic dispatch"
      (let* ((cores (smp-core-count))
             (nworkers (fx* 2 cores)))
        ;; 1. Locked eq-table under RWLock shared reads racing ##gc-triggered rehash!
        ;;    Exercises atomic acquire + CAS release on gc-table.gcht & gc-table.immediate.
        (let* ((rw (make-rwlock 'gc-table-rw))
               (ht (make-hash-table-eq lock: rw))
               (keys (let mk ((i 0) (acc '()))
                       (if (fx< i 256)
                         (mk (fx+ i 1) (cons (string-append "k-" (number->string i)) acc))
                         (list->vector (reverse acc))))))
          (let lp ((i 0))
            (when (fx< i 256)
              (hash-put! ht (vector-ref keys i) i)
              (lp (fx+ i 1))))
          ;; Also mix immediate fixnum keys to exercise atomic CAS init of gc-table.immediate
          (let lp ((i 0))
            (when (fx< i 64)
              (hash-put! ht i (fx* i 10))
              (lp (fx+ i 1))))
          (let* ((bar (make-barrier (+ nworkers 2)))
                 (readers
                  (let mk ((w 0) (acc '()))
                    (if (fx< w nworkers)
                      (mk (fx+ w 1)
                          (cons (spawn/name `(m15-gcht-r ,w)
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (let iter ((k 0))
                                      (when (fx< k 300)
                                        (let* ((idx (fxand (fx+ k w) 255))
                                               (v (hash-ref ht (vector-ref keys idx) #f)))
                                          (unless (eqv? v idx)
                                            (error "gc-table key mismatch" idx v)))
                                        (let* ((im (fxand (fx+ k w) 63))
                                               (iv (hash-ref ht im #f)))
                                          (unless (eqv? iv (fx* im 10))
                                            (error "gc-table immediate mismatch" im iv)))
                                        (iter (fx+ k 1))))
                                    'ok))
                                acc))
                      acc)))
                 (gc-driver
                  (spawn/name 'm15-gcht-gc
                    (lambda ()
                      (barrier-post! bar)
                      (barrier-wait! bar)
                      (let iter ((k 0))
                        (when (fx< k 20)
                          (##gc)
                          (thread-yield!)
                          (iter (fx+ k 1))))
                      'ok))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (check (thread-join! gc-driver 30.0 'hung) => 'ok)
            (for-each (lambda (th) (check (thread-join! th 30.0 'hung) => 'ok)) readers)))

        ;; 2. actor-thread-state-acquire / release-set! dynamic slot probe & non-actor safety
        (check (actor-thread-state-acquire (current-thread)) =>
               (if (actor-thread? (current-thread)) (actor-thread-state (current-thread)) #f))
        (let ((plain-thr (make-thread void 'm15-plain-thr)))
          (check (actor-thread-state-acquire plain-thr) => #f)
          (check-exception (actor-thread-state-release-set! plain-thr 'bad) ContractViolation?))
        (let* ((pub (make-atomic-box #f))
               (bar (make-barrier (+ cores 2)))
               (actor-thr
                (spawn/name 'm15-state-pub
                  (lambda ()
                    (barrier-post! bar)
                    (barrier-wait! bar)
                    (let ((st (actor-local-state)))
                      (atomic-box-set! pub st (memory-order release))
                      (thread-sleep! 0.02)
                      st))))
               (observers
                (let mk ((i 0) (acc '()))
                  (if (fx< i cores)
                    (mk (fx+ i 1)
                        (cons (spawn/name `(m15-state-obs ,i)
                                (lambda ()
                                  (barrier-post! bar)
                                  (barrier-wait! bar)
                                  (let ((deadline (+ (##current-time-point) 5.0)))
                                    (let lp ((k 0))
                                      (let ((s (actor-thread-state-acquire actor-thr)))
                                        (cond
                                         (s
                                          (unless (ActorState? s)
                                            (error "observed non-ActorState" s))
                                          'ok)
                                         ((< (##current-time-point) deadline)
                                          (if (fx< k 1000)
                                            (thread-yield!)
                                            (thread-sleep! 0.001))
                                          (lp (fx+ k 1)))
                                         (else (error "timed out observing ActorState"))))))))
                              acc))
                    acc))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (let ((expected-st (thread-join! actor-thr 10.0 'hung)))
            (check (ActorState? expected-st) => #t)
            (check (eq? (actor-thread-state-acquire actor-thr) expected-st) => #t)
            (for-each (lambda (th) (check (thread-join! th 10.0 'hung) => 'ok)) observers)))

        ;; 3. Pure read-only make-hash-table-symbolic concurrent lock-free reads
        (let ((symtab (make-hash-table-symbolic)))
          (for-each (lambda (s) (hash-put! symtab s (symbol->string s)))
                    '(alpha beta gamma delta epsilon zeta eta theta))
          (let* ((bar (make-barrier (+ nworkers 1)))
                 (readers
                  (let mk ((i 0) (acc '()))
                    (if (fx< i nworkers)
                      (mk (fx+ i 1)
                          (cons (spawn/name `(m15-symtab-r ,i)
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (let iter ((k 0))
                                      (when (fx< k 1000)
                                        (unless (string=? (hash-ref symtab 'gamma #f) "gamma")
                                          (error "symtab lookup mismatch"))
                                        (unless (eq? (hash-ref symtab 'missing #f) #f)
                                          (error "symtab miss mismatch"))
                                        (iter (fx+ k 1))))
                                    'ok))
                                acc))
                      acc))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (for-each (lambda (th) (check (thread-join! th 10.0 'hung) => 'ok)) readers))))

      (test-case "M16 wait-free CoW MIME registry concurrent lookups, HashTable views, and dynamic add-mime-type"
        (let* ((cores (smp-core-count))
               (nreaders (max 8 cores)))
          ;; 1. Verify backward-compatible HashTable views, built-in entries, and non-string key safety
          (check (hash-table? mime-types) => #t)
          (check (hash-table? mime-extensions) => #t)
          (check (mime-file-type "index.html") => "text/html")
          (check (mime-file-type "program.ss") => "text/x-scheme.gerbil")
          (check (mime-file-type "unknown.nonexistent-m16") => "application/octet-stream")
          (check (lookup-mime-type #f) => #f)
          (check (lookup-mime-extension 'not-a-string) => #f)
          (check (hash-get mime-types #f) => #f)
          (check (hash-get mime-extensions 123) => #f)
          (check (mime-type? (get-mime-type "text/html")) => #t)
          (check (mime-type? (extension->mime-type "html")) => #t)
          (check (> (length (list-mime-types)) 50) => #t)
          (check (> (length (list-mime-exensions)) 50) => #t)
          ;; 2. Hammer wait-free lookups + HashTable view reads concurrently with dynamic CoW registrations
          (let* ((bar (make-barrier (+ nreaders 3)))
                 (readers
                  (let mk ((i 0) (acc '()))
                    (if (fx< i nreaders)
                      (mk (fx+ i 1)
                          (cons (spawn/name `(m16-mime-r ,i)
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (let iter ((k 0))
                                      (when (fx< k 600)
                                        (unless (string=? (mime-file-type "static/app.html") "text/html")
                                          (error "mime-file-type mismatch"))
                                        (unless (mime-type? (lookup-mime-extension "ss"))
                                          (error "lookup-mime-extension mismatch"))
                                        (unless (mime-type? (get-mime-type "text/x-scheme.gerbil"))
                                          (error "get-mime-type mismatch"))
                                        (unless (mime-type? (hash-get mime-extensions "html"))
                                          (error "HashTable view mime-extensions mismatch"))
                                        (unless (mime-type? (hash-get mime-types "text/html"))
                                          (error "HashTable view mime-types mismatch"))
                                        (let ((dyn (lookup-mime-extension "m16dyn1")))
                                          (when dyn
                                            (unless (string=? (mime-type-name dyn) "application/x-m16-1")
                                              (error "corrupt dynamic MIME entry" dyn))))
                                        (iter (fx+ k 1))))
                                    'ok))
                                acc))
                      acc)))
                 (writer1
                  (spawn/name 'm16-mime-w1
                    (lambda ()
                      (barrier-post! bar)
                      (barrier-wait! bar)
                      (let lp ((k 0))
                        (when (fx< k 24)
                          (add-mime-type (string-append "application/x-m16-" (number->string k))
                                         (string-append "m16dyn" (number->string k)))
                          (lp (fx+ k 1))))
                      'ok)))
                 (writer2
                  (spawn/name 'm16-mime-w2
                    (lambda ()
                      (barrier-post! bar)
                      (barrier-wait! bar)
                      (let lp ((k 24))
                        (when (fx< k 48)
                          (add-mime-type (string-append "application/x-m16-" (number->string k))
                                         (string-append "m16dyn" (number->string k)))
                          (lp (fx+ k 1))))
                      'ok))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (check (thread-join! writer1 15.0 'hung) => 'ok)
            (check (thread-join! writer2 15.0 'hung) => 'ok)
            (for-each (lambda (th) (check (thread-join! th 15.0 'hung) => 'ok)) readers)
            ;; Verify all 48 dynamically added MIME types are atomically present in both maps
            (let lp ((k 0))
              (when (fx< k 48)
                (let ((name (string-append "application/x-m16-" (number->string k)))
                      (ext  (string-append "m16dyn" (number->string k))))
                  (check (mime-file-type (string-append "foo." ext)) => name)
                  (check (mime-type-name (lookup-mime-type name)) => name)
                  (check (mime-type-name (hash-get mime-extensions ext)) => name))
                (lp (fx+ k 1)))))))

      (test-case "M17 wait-free InternedReprCache SMP resize/flush/slot-fill storm (Model 32) and symbol<=?/keyword<=? ordering"
        ;; 1. Verify symbol/keyword total-order comparisons (regression for <=? using string=?)
        (check (symbol<? 'a 'b) => #t)
        (check (symbol<? 'a 'a) => #f)
        (check (symbol<=? 'a 'b) => #t)
        (check (symbol<=? 'a 'a) => #t)
        (check (symbol<=? 'b 'a) => #f)
        (check (symbol>? 'b 'a) => #t)
        (check (symbol>=? 'b 'a) => #t)
        (check (symbol>=? 'a 'a) => #t)
        (check (symbol>=? 'a 'b) => #f)
        (check (keyword<? a: b:) => #t)
        (check (keyword<? a: a:) => #f)
        (check (keyword<=? a: b:) => #t)
        (check (keyword<=? a: a:) => #t)
        (check (keyword<=? b: a:) => #f)
        (check (keyword>? b: a:) => #t)
        (check (keyword>=? b: a:) => #t)
        (check (keyword>=? a: a:) => #t)
        (check (keyword>=? a: b:) => #f)

        ;; 2. Oversubscribed concurrent InternedReprCache storm exercising wait-free hits,
        ;;    multi-slot atomic CAS fill (format, format/quote, format/string), 2x geometric
        ;;    CoW resizes (> 256 entries), and concurrent CacheOps::flush!
        (let* ((cores (smp-core-count))
               (nworkers (fx* 2 cores))
               (nsyms 384)
               (syms (let mk ((i 0) (acc '()))
                       (if (fx< i nsyms)
                         (mk (fx+ i 1)
                             (cons (string->symbol (string-append "m17-sym-" (number->string i))) acc))
                         (list->vector (reverse acc)))))
               (kws  (let mk ((i 0) (acc '()))
                       (if (fx< i nsyms)
                         (mk (fx+ i 1)
                             (cons (string->keyword (string-append "m17-kw-" (number->string i))) acc))
                         (list->vector (reverse acc)))))
               (bar (make-barrier (+ nworkers 2)))
               (stop (make-atomic-fxbox 0))
               (flusher
                (spawn/name 'm17-interned-flusher
                  (lambda ()
                    (barrier-post! bar)
                    (barrier-wait! bar)
                    (let lp ((k 0))
                      (when (and (= (atomic-fxbox-ref stop (memory-order acquire)) 0)
                                 (fx< k 12))
                        (__cache-flush! __interned-symbolic-repr)
                        (thread-sleep! 0.002)
                        (lp (fx+ k 1))))
                    'ok)))
               (workers
                (let mk ((w 0) (acc '()))
                  (if (fx< w nworkers)
                    (mk (fx+ w 1)
                        (cons
                         (spawn/name `(m17-interned-w ,w)
                           (lambda ()
                             (barrier-post! bar)
                             (barrier-wait! bar)
                             (let lp ((k 0))
                               (when (fx< k 500)
                                 (let* ((idx (fxmodulo (fx+ k (fx* w 31)) nsyms))
                                        (sym (vector-ref syms idx))
                                        (kw  (vector-ref kws idx))
                                        (wr  (open-buffered-writer #f)))
                                   (BufferedWriter-write-interned-symbol wr sym)
                                   (BufferedWriter-write-u8 wr 32)
                                   (BufferedWriter-write-interned-symbol/quote wr sym)
                                   (BufferedWriter-write-u8 wr 32)
                                   (BufferedWriter-write-interned-symbol/string wr sym)
                                   (BufferedWriter-write-u8 wr 32)
                                   (BufferedWriter-write-interned-keyword wr kw)
                                   (BufferedWriter-write-u8 wr 32)
                                   (BufferedWriter-write-interned-keyword/quote wr kw)
                                   (let* ((got (get-memory-output-string-utf8 wr))
                                          (s (symbol->string sym))
                                          (ks (keyword->string kw))
                                          (exp (string-append s " " s " " s " " ks " " ks ":")))
                                     (unless (string=? got exp)
                                       (error "corrupt InternedReprCache output" got exp))))
                                 (lp (fx+ k 1))))
                             'ok))
                         acc))
                    acc))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (for-each (lambda (th) (check (thread-join! th 20.0 'hung) => 'ok)) workers)
          (atomic-fxbox-set! stop 1 (memory-order release))
          (check (thread-join! flusher 10.0 'hung) => 'ok)
          (check (fx>= (__cache-size __interned-symbolic-repr) 0) => #t)))

      (test-case "M18 wait-free atomic gensym SMP uniqueness storm (zero interned name collisions)"
        (check (uninterned-symbol? (gensym)) => #t)
        (check (uninterned-symbol? (gensym '__m18)) => #t)
        (check (string-prefix? "__m18" (symbol->string (gensym '__m18))) => #t)
        (check-exception (gensym 42) ContractViolation?)
        (let* ((cores (smp-core-count))
               (nworkers (fx* 2 cores))
               (per-worker 2500)
               (bar (make-barrier (+ nworkers 1)))
               (workers
                (let mk ((w 0) (acc '()))
                  (if (fx< w nworkers)
                    (mk (fx+ w 1)
                        (cons
                         (spawn/name `(m18-gensym-w ,w)
                           (lambda ()
                             (barrier-post! bar)
                             (barrier-wait! bar)
                             (let ((out (make-vector per-worker #f)))
                               (let lp ((k 0))
                                 (when (fx< k per-worker)
                                   ;; Intern via make-symbol just like gxc/expander/MOP
                                   (vector-set! out k
                                                (make-symbol
                                                 (if (fx= (fxand k 1) 0)
                                                   (gensym '__m18tmp)
                                                   (gensym))))
                                   (lp (fx+ k 1))))
                               out)))
                         acc))
                    acc))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (let ((seen (make-hash-table-eq size: (fx* nworkers per-worker)))
                (total 0))
            (for-each
              (lambda (th)
                (let ((vec (thread-join! th 15.0 'hung)))
                  (check (vector? vec) => #t)
                  (let lp ((k 0))
                    (when (fx< k (vector-length vec))
                      (let ((sym (vector-ref vec k)))
                        (when (hash-key? seen sym)
                          (error "duplicate gensym printed name under SMP" sym))
                        (hash-put! seen sym #t)
                        (set! total (fx+ total 1))
                        (lp (fx+ k 1)))))))
              workers)
            (check total => (fx* nworkers per-worker)))))

      (test-case "M22: expander/module.ss concurrent import-module + eval-module anti-AB-BA-deadlock and create-directory* 12-VP stress"
        (let* ((cores (smp-core-count))
               (nworkers (fx* 2 cores))
               (tmp (make-temporary-file-name "m22-mod-race"))
               (shared-deep (path-expand "a/b/c/d/e/f" tmp))
               (mod-a (path-expand "mod-a.ss" tmp))
               (mod-b (path-expand "mod-b.ss" tmp))
               (mod-c (path-expand "mod-c.ss" tmp)))
          (unwind-protect
            (begin
              ;; 1. 12-VP concurrent create-directory* race on identical nested path
              (let* ((bar (make-barrier (+ nworkers 1)))
                     (workers
                      (map (lambda (w)
                             (spawn/name `(m22-mkdir-w ,w)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (create-directory* shared-deep)
                                 'ok)))
                           (iota nworkers))))
                (barrier-post! bar)
                (barrier-wait! bar)
                (for-each (lambda (th) (check (thread-join! th 10.0 'hung) => 'ok)) workers)
                (check (file-exists? shared-deep) => #t))
              ;; 2. 12-VP concurrent import-module + eval-module on fresh interdependent modules
              ;;    verifying leaf __module-registry-mutex + per-path single-flight never AB-BA deadlocks
              (call-with-output-file mod-a
                (lambda (p)
                  (display "(export a-val)\n(def a-val 19)\n" p)))
              (call-with-output-file mod-b
                (lambda (p)
                  (display "(import \"mod-a.ss\")\n(export b-val)\n(def b-val (+ a-val 23))\n" p)))
              (call-with-output-file mod-c
                (lambda (p)
                  (display "(import \"mod-b.ss\")\n(export c-val)\n(def c-val (* b-val 2))\n" p)))
              (let* ((bar (make-barrier (+ nworkers 1)))
                     (mods (vector mod-a mod-b mod-c))
                     (workers
                      (map (lambda (w)
                             (spawn/name `(m22-import-w ,w)
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (let lp ((k 0))
                                   (when (fx< k 8)
                                     (let* ((path (vector-ref mods (fxmodulo (+ w k) 3)))
                                            (ctx (import-module path #f #t)))
                                       (eval-module ctx))
                                     (lp (fx+ k 1))))
                                 'ok)))
                           (iota nworkers))))
                (barrier-post! bar)
                (barrier-wait! bar)
                (for-each (lambda (th) (check (thread-join! th 20.0 'hung) => 'ok)) workers)))
            (when (file-exists? tmp)
              (with-catch void (lambda () (delete-file-or-directory tmp #t)))))))

      (test-case "M23: do-check-exception non-masking, verbose polarity, MIME contracts, 12-VP RWLock hash-iter & TestSuite CAS stress"
        ;; 1. do-check-exception MUST fail when expr does not raise (even for true / Error?)
        (let ((ex1 (with-catch identity (lambda () (check-exception 42 true) #f)))
              (ex2 (with-catch identity (lambda () (check-exception 42 Error?) #f))))
          (check (TestError? ex1) => #t)
          (check (TestError? ex2) => #t))
        ;; 2. verbose must stay silent at VERBOSITY-QUIET and print at VERBOSITY-CHATTY
        (let ((quiet-out
               (with-output-to-string
                 (lambda ()
                   (parameterize ((current-test-verbosity VERBOSITY-QUIET))
                     (verbose "should-not-appear")))))
              (chatty-out
               (with-output-to-string
                 (lambda ()
                   (parameterize ((current-test-verbosity VERBOSITY-CHATTY))
                     (verbose "should-appear"))))))
          (check quiet-out => "")
          (check (string-contains chatty-out "should-appear") ? number?))
        ;; 3. MIME string-key validation and extensionless path guard
        (check-exception (add-mime-type 123 "m23") ContractViolation?)
        (check-exception (add-mime-type "application/x-m23" 456) ContractViolation?)
        (check (path-extension->mime-type-name "README") => #f)
        (check (path-extension->mime-type-name "") => #f)
        ;; 4. 12-VP SMP stress: RWLock locked-hash-table concurrent early-exit in-hash + writers
        (let* ((cores (smp-core-count))
               (nreaders cores)
               (nwriters cores)
               (rw (make-rwlock 'm23-rw-ht-stress))
               (lht (make-hash-table lock: rw))
               (bar (make-barrier (+ nreaders nwriters 1))))
          (for (i (in-range 128))
            (hash-put! lht i i))
          (let ((readers
                 (map (lambda (r)
                        (spawn/name `(m23-rw-iter-r ,r)
                          (lambda ()
                            (barrier-post! bar)
                            (barrier-wait! bar)
                            (let lp ((k 0))
                              (when (fx< k 40)
                                ;; Early exit via in-range 5 must never leak read lock
                                (for (([key . val] (in-hash lht))
                                      (idx (in-range 5)))
                                  (when (or (deleted-object? key) (unused-object? key))
                                    (error "tombstone leaked into hash-iter" key)))
                                (lp (fx+ k 1))))
                            'ok)))
                      (iota nreaders)))
                (writers
                 (map (lambda (w)
                        (spawn/name `(m23-rw-iter-w ,w)
                          (lambda ()
                            (barrier-post! bar)
                            (barrier-wait! bar)
                            (let lp ((k 0))
                              (when (fx< k 60)
                                (let ((key (fxmodulo (+ (* w 37) k) 128)))
                                  (if (fx= (fxand k 1) 0)
                                    (hash-put! lht key (+ w k))
                                    (hash-remove! lht key)))
                                (lp (fx+ k 1))))
                            'ok)))
                      (iota nwriters))))
            (barrier-post! bar)
            (barrier-wait! bar)
            (for-each (lambda (th) (check (thread-join! th 20.0 'hung) => 'ok)) readers)
            (for-each (lambda (th) (check (thread-join! th 20.0 'hung) => 'ok)) writers)
            (hash-put! lht 'final-check 'ok)
            (check (hash-get lht 'final-check) => 'ok)))
        ;; 5. 12-VP concurrent test-case-add! CAS stress (zero lost test cases)
        (let* ((cores (smp-core-count))
               (nworkers (fx* 2 cores))
               (per-worker 25)
               (suite (make-TestSuite "m23-cas-suite" void))
               (bar (make-barrier (+ nworkers 1)))
               (workers
                (map (lambda (w)
                       (spawn/name `(m23-tc-add ,w)
                         (lambda ()
                           (barrier-post! bar)
                           (barrier-wait! bar)
                           (let lp ((k 0))
                             (when (fx< k per-worker)
                               (parameterize ((current-test-suite suite))
                                 (test-case-add! (make-TestCase (string-append "tc-" (number->string w) "-" (number->string k)) void)))
                               (lp (fx+ k 1))))
                           'ok)))
                     (iota nworkers))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (for-each (lambda (th) (check (thread-join! th 15.0 'hung) => 'ok)) workers)
          (check (length (TestObject-subtests suite)) => (fx* nworkers per-worker)))))))
