;;; -*- Gerbil -*-
;;; Regression Tests (Model 53):
;;;   1. `gxtest-worker-gambopt` path & explicit user live-ratio preservation + `p1` clamping.
;;;   2. Lock-free RCU copy-on-write `__shadow-class` concurrent multi-VP hammer test
;;;      (existing builtin structs + racing cold-miss dynamic Gambit types -> canonical `eq?`).
;;;   3. End-to-end `gxtest --parallel 2` subprocess VP count verification (`== 1`).
(import :std/test
        :std/os/pid
        :std/sync/nursery
        :gerbil/tools/gxtest)
(export rcu-shadow-class-and-vp-clamp-test)

(def (write-file! path content)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path create: 'maybe truncate: #t]
    (lambda (port) (display content port))))

(def (find-gxtest)
  (let ((cand (path-expand "bin/gxtest" (gerbil-home))))
    (if (file-exists? cand) cand "gxtest")))

(def (run-gxtest-status args dir)
  (let* ((prog (find-gxtest))
         (p (open-process [path: prog
                           arguments: args
                           directory: dir
                           stdout-redirection: #t
                           stderr-redirection: #t]))
         (out (read-line p #f))
         (st (process-status p)))
    (close-port p)
    (values (quotient st 256) (if (string? out) out ""))))

(def rcu-shadow-class-and-vp-clamp-test
  (test-suite "lock-free RCU __shadow-class & gxtest worker VP clamp"
    (test-case "gxtest-worker-gambopt clamps p1, preserves paths & explicit user live-ratio"
      (check (gxtest-worker-gambopt #f) => "p1")
      (check (gxtest-worker-gambopt "") => "p1")
      (check (gxtest-worker-gambopt #f 60) => "p1,l60")
      (check (gxtest-worker-gambopt "~~bin=/a,~~lib=/b" 60) => "~~bin=/a,~~lib=/b,p1,l60")
      (check (gxtest-worker-gambopt "p8,~~bin=/a,~~lib=/b" 60) => "~~bin=/a,~~lib=/b,p1,l60")
      (check (gxtest-worker-gambopt "~~lib=/b,l80,p12" 60) => "~~lib=/b,l80,p1")
      ;; Non-numeric tokens starting with p/l (e.g. paths) must never be stripped!
      (check (gxtest-worker-gambopt "~~lib=/tmp/p8,~~bin=/tmp/l90" 60)
             => "~~lib=/tmp/p8,~~bin=/tmp/l90,p1,l60"))

    (test-case "lock-free RCU __shadow-class preserves canonical identity under 8-thread SMP contention"
      (let* ((n-types 32)
             (n-threads 8)
             (pid-str (number->string (getpid)))
             (ts-str (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
             (dyn-types
              (let lp ((i 0) (acc []))
                (if (fx= i n-types)
                  (list->vector (reverse acc))
                  (let* ((id (string->symbol (string-append "rsc-rcu-type-" pid-str "-" ts-str "-" (number->string i))))
                         (t (##structure ##type-type id id 0 #f '#())))
                    (lp (fx1+ i) (cons t acc))))))
             (observed (make-vector n-threads #f))
             (builtin-objs (vector (current-thread)
                                   (make-mutex 'rsc-rcu-mx)
                                   (make-condition-variable 'rsc-rcu-cv)
                                   (current-output-port)
                                   (current-time)))
             (expected-builtins
              (vector-map class-of builtin-objs)))
        (with-nursery
         (lambda (n)
           (let lp ((tid 0))
             (when (fx< tid n-threads)
               (let ((my-tid tid))
                 (nursery-spawn/name n 'rsc-rcu-hammer
                   (lambda ()
                     ;; 1. Hammer lock-free fast-path reads on builtin Gambit structs
                     (let rlp ((k 0))
                       (when (fx< k 2000)
                         (let ((idx (fxmodulo (fx+ k my-tid) (vector-length builtin-objs))))
                           (unless (eq? (class-of (vector-ref builtin-objs idx))
                                        (vector-ref expected-builtins idx))
                             (error "non-canonical builtin shadow class" idx)))
                         (rlp (fx1+ k))))
                     ;; 2. Race cold-miss copy-on-write interning on 32 dynamic Gambit types
                     (let ((mine (make-vector n-types #f)))
                       (let tlp ((i 0))
                         (when (fx< i n-types)
                           (let ((idx (fxmodulo (fx+ i my-tid) n-types)))
                             (vector-set! mine idx (__shadow-class (vector-ref dyn-types idx))))
                           (tlp (fx1+ i))))
                       (vector-set! observed my-tid mine)))))
               (lp (fx1+ tid))))))
        ;; Every thread must have observed the exact same `eq?` canonical shadow class for all 32 types!
        (let ((ref-vec (vector-ref observed 0)))
          (let lp ((i 0))
            (when (fx< i n-types)
              (let ((canon (vector-ref ref-vec i)))
                (check (class-type? canon) => #t)
                (let tlp ((tid 1))
                  (when (fx< tid n-threads)
                    (check (eq? (vector-ref (vector-ref observed tid) i) canon) => #t)
                    (tlp (fx1+ tid)))))
              (lp (fx1+ i)))))))

    (test-case "gxtest --parallel 2 clamps worker subprocess Gambit VPs to 1 via GAMBOPT=p1"
      (let* ((root (path-expand
                    (string-append "gerbil-rsc-vp-"
                                   (number->string (getpid)) "-"
                                   (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time)))))))
                    (getenv "TMPDIR" "/tmp")))
             (t1 (path-expand "vp1-test.ss" root))
             (t2 (path-expand "vp2-test.ss" root))
             (body "(import :std/test)\n(export vp-test)\n(def vp-test (test-suite \"vp\" (test-case \"p1\" (check (##current-vm-processor-count) => 1))))\n"))
        (create-directory* root)
        (unwind-protect
          (begin
            (write-file! t1 body)
            (write-file! t2 body)
            (let-values (((rc out) (run-gxtest-status ["--no-cache" "--no-daemon" "--parallel" "2" t1 t2] root)))
              (check rc => 0)))
          (delete-file-or-directory root #t))))))
