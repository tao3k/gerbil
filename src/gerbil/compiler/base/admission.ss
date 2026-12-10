;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Cross-process POSIX FIFO jobserver, host pressure probe & AIMD admission control
prelude: "../../core"
package: gerbil/compiler/base
namespace: gxc

(import "host")
(export #t)

;; Cross-Process POSIX FIFO Token-Bucket Jobserver (GNU Make / Cargo protocol).
;; Single canonical implementation shared across `compile-executor`, `:std/make`,
;; `:std/make/broker`, and `gxtest` (Rule 4d — zero C-FFI, 100% native Gambit FIFO I/O).
;;
;; Deadlock-Free Self-Token Theorem:
;;   - Root creates private FIFO (`create-fifo`) pre-filled with `max(0, capacity - 1)` '+' bytes
;;     and exports `GERBIL_JOBSERVER=<fifo-path>`, unlinking it in `unwind-protect` on exit.
;;   - Every process holds 1 implicit self-token (worker/slot 0 NEVER touches the FIFO).
;;   - Extra concurrency slots (`index >= 1`) acquire 1 '+' byte before work and return it
;;     exact-once in `unwind-protect`, keeping total tree concurrency <= capacity while allowing
;;     long-tail critical paths to dynamically reclaim tokens freed by finished sibling processes.
(def __jobserver-mx (make-mutex 'gerbil/jobserver))
(def __jobserver-path #f)
(def __jobserver-port #f)
(def __jobserver-seq 0)

(def (jobserver-os-err? e)
  (or (os-exception? e)
      (no-such-file-or-directory-exception? e)))

(def (jobserver-close-cached-locked!)
  (when __jobserver-port
    (let ((p __jobserver-port))
      (set! __jobserver-port #f)
      (set! __jobserver-path #f)
      (with-catch void (lambda () (close-port p))))))

(def (jobserver-port-locked)
  (let ((path (getenv "GERBIL_JOBSERVER" #f)))
    (cond
     ((not (and (string? path) (fx> (string-length path) 0) (file-exists? path)))
      (jobserver-close-cached-locked!)
      #f)
     ((and __jobserver-port (equal? path __jobserver-path))
      __jobserver-port)
     (else
      (jobserver-close-cached-locked!)
      (let ((p (with-catch
                (lambda (e)
                  (if (jobserver-os-err? e) #f (raise e)))
                (lambda ()
                  (open-file (list path: path direction: 'input-output buffering: #f))))))
        (when p
          (input-port-timeout-set! p 0)
          (set! __jobserver-path path)
          (set! __jobserver-port p))
        p)))))

(def (jobserver-active?)
  (let ((path (getenv "GERBIL_JOBSERVER" #f)))
    (and (string? path)
         (fx> (string-length path) 0)
         (file-exists? path))))

(def (jobserver-try-acquire!)
  (with-lock __jobserver-mx
    (lambda ()
      (let ((p (jobserver-port-locked)))
        (and p
             (with-catch
              (lambda (e)
                (if (jobserver-os-err? e)
                  (begin (jobserver-close-cached-locked!) #f)
                  (raise e)))
              (lambda ()
                (input-port-timeout-set! p 0)
                (eqv? (read-u8 p) 43))))))))

(def (jobserver-release!)
  (with-lock __jobserver-mx
    (lambda ()
      (let ((p (jobserver-port-locked)))
        (when p
          (with-catch
           (lambda (e)
             (if (jobserver-os-err? e)
               (jobserver-close-cached-locked!)
               (raise e)))
           (lambda ()
             (write-u8 43 p))))))))

;; Native OS Pressure Telemetry & Memory-/Load-Weighted Closed-Loop
;; AIMD Admission Governor (single canonical implementation shared across
;; `compile-executor`, `:std/make` Stage-0 worker pool, and `gxtest` — Rule 4d).
;;
;; Forward-Progress Floor Theorem (`inv_AdmittedConcurrencyWithinAimdCap`,
;; `inv_MemoryBudgetNeverBreached`, `inv_JobserverTokenConserved`):
;;   - Slot `0` (implicit self-token) ALWAYS executes immediately without touching the FIFO
;;     or blocking on pressure, while recording its active slot & memory weight.
;;   - Extra slots (`index >= 1`) when `active-slots > 0` must satisfy:
;;       (1) `active-slots < W_eff` (AIMD load/memory concurrency cap),
;;       (2) `reserved-mem-mb + est-mem-mb <= max(512, avail-mem-mb - mem-low-mb)`, AND
;;       (3) POSIX FIFO jobserver token (when active),
;;     releasing every reservation and FIFO token exact-once in `unwind-protect`.
(def current-pressure-probe (make-parameter #f))
(def __pressure-mx (make-mutex 'gerbil/pressure))
(def __pressure-last-ts 0.0)
(def __pressure-cached #f)
(def +pressure-sample-interval+ 2.0)

(def (parse-first-flonum str)
  (let ((len (string-length str)))
    (let skip ((i 0))
      (cond
       ((fx>= i len) #f)
       ((let ((c (string-ref str i)))
          (or (and (char>=? c #\0) (char<=? c #\9)) (eqv? c #\.)))
        (let scan ((j i))
          (if (and (fx< j len)
                   (let ((c (string-ref str j)))
                     (or (and (char>=? c #\0) (char<=? c #\9)) (eqv? c #\.))))
            (scan (fx1+ j))
            (string->number (substring str i j)))))
       (else (skip (fx1+ i)))))))

(def (parse-last-integer str)
  (let ((len (string-length str)))
    (let skip-end ((j len))
      (cond
       ((fx<= j 0) #f)
       ((let ((c (string-ref str (fx1- j))))
          (and (char>=? c #\0) (char<=? c #\9)))
        (let scan ((i (fx1- j)))
          (if (and (fx> i 0)
                   (let ((c (string-ref str (fx1- i))))
                     (and (char>=? c #\0) (char<=? c #\9))))
            (scan (fx1- i))
            (string->number (substring str i j)))))
       (else (skip-end (fx1- j)))))))

(def (read-host-loadavg-1m)
  (cond
    ((compiler-os-linux?)
     (if (file-exists? "/proc/loadavg")
       (with-catch
        (lambda (e) (if (jobserver-os-err? e) 0.0 (raise e)))
        (lambda ()
          (call-with-input-file "/proc/loadavg"
            (lambda (p)
              (let* ((ln (read-line p))
                     (v (and (string? ln) (parse-first-flonum ln))))
                (if (real? v) (exact->inexact v) 0.0))))))
       0.0))
    ((compiler-os-darwin?)
     (with-catch
      (lambda (e) (if (jobserver-os-err? e) 0.0 (raise e)))
      (lambda ()
        (let ((p (open-process [path: "sysctl"
                                arguments: ["-n" "vm.loadavg"]
                                stdin-redirection: #f
                                stdout-redirection: #t
                                stderr-redirection: #f])))
          (unwind-protect
            (let* ((ln (read-line p))
                   (v (and (string? ln) (parse-first-flonum ln))))
              (if (real? v) (exact->inexact v) 0.0))
            (begin
              (with-catch void (lambda () (process-status p)))
              (with-catch void (lambda () (close-port p)))))))))
    (else 0.0)))

(def (read-host-avail-mem-mb total-mb)
  (let ((fallback (fxmax 256 (fxquotient total-mb 2))))
    (cond
      ((compiler-os-linux?)
       (if (file-exists? "/proc/meminfo")
         (with-catch
          (lambda (e) (if (jobserver-os-err? e) fallback (raise e)))
          (lambda ()
            (call-with-input-file "/proc/meminfo"
              (lambda (port)
                (let loop ()
                  (let ((line (read-line port)))
                    (cond
                     ((eof-object? line) fallback)
                     ((string-prefix? "MemAvailable:" line)
                      (let ((kb (parse-first-flonum line)))
                        (if (and (real? kb) (> kb 0))
                          (fxmax 128 (inexact->exact (truncate (/ kb 1024))))
                          fallback)))
                     (else (loop)))))))))
         fallback))
      ((compiler-os-darwin?)
       (with-catch
        (lambda (e) (if (jobserver-os-err? e) fallback (raise e)))
        (lambda ()
          (let ((p (open-process [path: "vm_stat"
                                  arguments: []
                                  stdin-redirection: #f
                                  stdout-redirection: #t
                                  stderr-redirection: #f])))
            (unwind-protect
              (let lp ((page-bytes 16384) (avail-pages 0) (seen-any? #f))
                (let ((line (read-line p)))
                  (if (eof-object? line)
                    (if seen-any?
                      (fxmax 128 (quotient (* avail-pages page-bytes) (* 1024 1024)))
                      fallback)
                    (cond
                     ((string-contains line "page size of")
                      (let ((ps (parse-last-integer line)))
                        (lp (if (and (integer? ps) (> ps 0)) ps page-bytes)
                            avail-pages seen-any?)))
                     ((or (string-prefix? "Pages free:" line)
                          (string-prefix? "Pages inactive:" line)
                          (string-prefix? "Pages speculative:" line)
                          (string-prefix? "Pages purgeable:" line))
                      (let ((n (parse-last-integer line)))
                        (lp page-bytes
                            (if (and (integer? n) (> n 0)) (+ avail-pages n) avail-pages)
                            #t)))
                     (else (lp page-bytes avail-pages seen-any?))))))
              (begin
                (with-catch void (lambda () (process-status p)))
                (with-catch void (lambda () (close-port p)))))))))
      (else fallback))))

(def (sample-host-pressure! (force? #f))
  (let ((probe (current-pressure-probe)))
    (if probe
      (probe)
      (let ((now (time->seconds (current-time))))
        (with-lock __pressure-mx
          (lambda ()
            (if (and (not force?)
                     __pressure-cached
                     (< (- now __pressure-last-ts) +pressure-sample-interval+))
              __pressure-cached
              (let* ((total-mb (available-host-mem-mb))
                     (load-1m (read-host-loadavg-1m))
                     (avail-mb (read-host-avail-mem-mb total-mb))
                     (sample (vector load-1m avail-mb total-mb)))
                (set! __pressure-last-ts now)
                (set! __pressure-cached sample)
                sample))))))))

(def __admission-mx (make-mutex 'gerbil/admission))
(def __admission-eff-cap #f)
(def __admission-active-slots 0)
(def __admission-implicit-held? #f)
(def __admission-reserved-mem-mb 0)
(def __admission-last-aimd-ts 0.0)
(def __admission-last-avail-mb #f)
(def __admission-last-total-mb #f)

(def (admission-reset!)
  (with-lock __admission-mx
    (lambda ()
      (set! __admission-eff-cap #f)
      (set! __admission-active-slots 0)
      (set! __admission-implicit-held? #f)
      (set! __admission-reserved-mem-mb 0)
      (set! __admission-last-aimd-ts 0.0)
      (set! __admission-last-avail-mb #f)
      (set! __admission-last-total-mb #f))))

(def (admission-active-slots)
  (with-lock __admission-mx (lambda () __admission-active-slots)))

(def (admission-reserved-mem-mb)
  (with-lock __admission-mx (lambda () __admission-reserved-mem-mb)))

(def (admission-aimd-update-locked! configured-cap sample now)
  (let* ((cap (fxmax 1 configured-cap))
         (cur-eff (if (and (fixnum? __admission-eff-cap)
                           (fx>= __admission-eff-cap 1)
                           (fx<= __admission-eff-cap cap))
                    __admission-eff-cap
                    cap))
         (load-1m (vector-ref sample 0))
         (avail-mb (fxmax 128 (vector-ref sample 1)))
         (total-mb (fxmax 256 (vector-ref sample 2)))
         (hw-cores (max 1 (##core-count)))
         (mem-low (fxmax 512 (fxquotient total-mb 6)))
         (mem-mid (fxquotient (fx* mem-low 3) 2))
         ;; Separate hard memory-OOM floor (`1`) from soft CPU-load floor (`floor(2*cap/3)`):
         ;; normal C builds naturally drive 1-minute loadavg to ~1.5-2.0x hw-cores, so only
         ;; genuinely heavy external CPU contention (> 2.5x / 4.0x hw-cores) trims concurrency
         ;; to `cpu-load-floor`, avoiding TCP-Vegas self-throttling on dedicated/CI hosts;
         ;; genuine memory exhaustion still contracts multiplicatively all the way to `1`.
         (cpu-load-floor (fxmax 1 (fxmin cap (fxquotient (fx* cap 2) 3))))
         (next-eff
          (cond
           ((fx< avail-mb mem-low)
            (fxmax 1 (fxquotient cur-eff 2)))
           ((> load-1m (* 4.0 hw-cores))
            (fxmax cpu-load-floor (fxquotient cur-eff 2)))
           ((fx< avail-mb mem-mid)
            (let ((half-cap (fxmax 1 (fxquotient (fx+ cap 1) 2))))
              (if (fx> cur-eff half-cap) (fx1- cur-eff) cur-eff)))
           ((> load-1m (* 2.5 hw-cores))
            (if (fx> cur-eff cpu-load-floor) (fx1- cur-eff) cur-eff))
           ((and (<= load-1m (* 2.0 hw-cores))
                 (fx>= avail-mb mem-mid))
            (fxmin cap (fx1+ cur-eff)))
           (else cur-eff))))
    (set! __admission-eff-cap next-eff)
    (set! __admission-last-aimd-ts now)
    (set! __admission-last-avail-mb avail-mb)
    (set! __admission-last-total-mb total-mb)
    (values next-eff avail-mb total-mb)))

;; Refresh host pressure OUTSIDE `__admission-mx` so Darwin `sysctl`/`vm_stat`
;; subprocesses never block sibling compiler workers on `__admission-mx`.
(def (admission-refresh-aimd! configured-cap)
  (let* ((cap (fxmax 1 configured-cap))
         (now (time->seconds (current-time)))
         (probe? (and (current-pressure-probe) #t)))
    (let-values (((fresh? eff avail total)
                  (with-lock __admission-mx
                    (lambda ()
                      (if (and (not probe?)
                               (fixnum? __admission-eff-cap)
                               __admission-last-avail-mb
                               (< (- now __admission-last-aimd-ts) +pressure-sample-interval+))
                        (values #t
                                (fxmin cap (fxmax 1 __admission-eff-cap))
                                __admission-last-avail-mb
                                __admission-last-total-mb)
                        (values #f #f #f #f))))))
      (if fresh?
        (values eff avail total)
        (let ((sample (sample-host-pressure! probe?)))
          (with-lock __admission-mx
            (lambda ()
              (admission-aimd-update-locked! cap sample now))))))))

(def (admission-effective-cap (configured-cap (available-build-cores)))
  (let-values (((eff _avail _total) (admission-refresh-aimd! configured-cap)))
    eff))

(def (compile-job-est-mem-mb name weight)
  (let ((tag (and (pair? name) (car name)))
        (w (if (and (fixnum? weight) (fx> weight 0)) weight 0)))
    (case tag
      ((compile-module-object compile-executable-object)
       (fxmax 128 (fxmin 3072 (fx+ 128 (fxquotient w 8192)))))
      ((generate-module-c generate-executable-c compile-file)
       (fxmax 64 (fxmin 512 (fx+ 64 (fxquotient w 8192)))))
      ((link-executable prepare-link link-package-bundle) 256)
      (else 128))))

;; Unified closed-loop AIMD + memory-weighted + POSIX FIFO jobserver admission.
;; Returns `#f` when caller should back off, or reservation vector `#(used-fifo? mem-mb implicit?)`.
;; Every process holds 1 GNU-Make implicit self-token (`__admission-implicit-held?`),
;; granted atomically to whichever worker enters while `__admission-active-slots == 0`
;; (guaranteeing both strict `<= 1` concurrency when the parent FIFO has 0 free tokens
;; AND deadlock-free forward progress even if worker 0 is idle and worker k >= 1 holds
;; the only runnable task under memory pressure or 0 free FIFO tokens).
(def (admission-try-acquire! slot-index configured-cap (mem-mb 128))
  (let ((m (if (and (fixnum? mem-mb) (fx> mem-mb 0)) mem-mb 64)))
    (let ((fast-tok
           (with-lock __admission-mx
             (lambda ()
               (if (and (not __admission-implicit-held?)
                        (fxzero? __admission-active-slots))
                 (begin
                   (set! __admission-implicit-held? #t)
                   (set! __admission-active-slots (fx1+ __admission-active-slots))
                   (set! __admission-reserved-mem-mb (fx+ __admission-reserved-mem-mb m))
                   (vector #f m #t))
                 #f)))))
      (or fast-tok
          ;; Extra concurrent slot: enforce AIMD concurrency cap, memory budget, and POSIX FIFO token.
          (let-values (((eff avail-mb total-mb) (admission-refresh-aimd! configured-cap)))
            (let ((allowed?
                   (with-lock __admission-mx
                     (lambda ()
                       (let* ((mem-low (fxmax 512 (fxquotient total-mb 6)))
                              (mem-budget (fxmax 512 (fx- avail-mb mem-low))))
                         (and (fx< __admission-active-slots eff)
                              (fx<= (fx+ __admission-reserved-mem-mb m) mem-budget)))))))
              (and allowed?
                   (let ((js-on? (jobserver-active?)))
                     (if (and js-on? (not (jobserver-try-acquire!)))
                       #f
                       (let ((committed?
                              (with-lock __admission-mx
                                (lambda ()
                                  (let* ((eff2 (or __admission-eff-cap (fxmax 1 configured-cap)))
                                         (avail2 (or __admission-last-avail-mb (available-host-mem-mb)))
                                         (total2 (or __admission-last-total-mb (available-host-mem-mb)))
                                         (mem-low (fxmax 512 (fxquotient total2 6)))
                                         (mem-budget (fxmax 512 (fx- avail2 mem-low))))
                                    (if (and (fx< __admission-active-slots eff2)
                                             (fx<= (fx+ __admission-reserved-mem-mb m) mem-budget))
                                      (begin
                                        (set! __admission-active-slots (fx1+ __admission-active-slots))
                                        (set! __admission-reserved-mem-mb (fx+ __admission-reserved-mem-mb m))
                                        #t)
                                      #f))))))
                         (if committed?
                           (vector js-on? m #f)
                           (begin
                             (when js-on? (jobserver-release!))
                             #f))))))))))))

(def (admission-release! token)
  (when (vector? token)
    (let ((used-fifo? (vector-ref token 0))
          (m (vector-ref token 1))
          (implicit? (and (fx>= (vector-length token) 3) (vector-ref token 2))))
      (with-lock __admission-mx
        (lambda ()
          (when implicit?
            (set! __admission-implicit-held? #f))
          (when (fx> __admission-active-slots 0)
            (set! __admission-active-slots (fx1- __admission-active-slots)))
          (set! __admission-reserved-mem-mb
                (fxmax 0 (fx- __admission-reserved-mem-mb m)))))
      (when used-fifo?
        (jobserver-release!)))))

;; Acyclic host DRR coordinator hook registered by `:std/make/host-scheduler`
;; so `compile-executor`, `:std/make` Stage-0 workers, and `jobserver-with-token`
;; share one cross-agent fair-queued CPU+RAM coordinator (`inv_BoundedOvertakeNoConvoyStarvation`).
(def +host-scheduler-with-slot-hook+ #f)
(def (register-host-scheduler-hook! fn)
  (set! +host-scheduler-with-slot-hook+ fn))

(def (admission-with-slot slot-index configured-cap mem-mb thunk)
  (let ((body
         (lambda ()
           (let ((tok #f))
             (let wait ()
               (let ((t (admission-try-acquire! slot-index configured-cap mem-mb)))
                 (if t
                   (set! tok t)
                   (begin
                     (thread-sleep! 0.015)
                     (wait)))))
             (unwind-protect
               (thunk)
               (when tok
                 (let ((t tok))
                   (set! tok #f)
                   (admission-release! t))))))))
    (let ((hook +host-scheduler-with-slot-hook+))
      (if hook
        (hook slot-index mem-mb body)
        (body)))))

(def (jobserver-with-token slot-index thunk (mem-mb 128))
  (admission-with-slot slot-index (available-build-cores) mem-mb thunk))

(def (jobserver-with-root capacity thunk (force-new? #f))
  (let ((cap (if (fixnum? capacity) (fxmax 1 capacity) 1)))
    (if (or (fx<= cap 1) (and (not force-new?) (jobserver-active?)))
      (thunk)
      (let* ((tmpdir (let ((d (getenv "TMPDIR" #f)))
                       (if (and (string? d) (fx> (string-length d) 0)) d "/tmp")))
             (seq (with-lock __jobserver-mx
                    (lambda ()
                      (set! __jobserver-seq (fx1+ __jobserver-seq))
                      __jobserver-seq)))
             (fifo-path (path-expand
                         (string-append "gerbil-js-"
                                        (number->string (##os-getpid)) "-"
                                        (number->string seq) ".fifo")
                         tmpdir))
             (prev-env (getenv "GERBIL_JOBSERVER" #f))
             (root-port #f))
        (when (file-exists? fifo-path)
          (with-catch void (lambda () (delete-file fifo-path))))
        (create-fifo fifo-path)
        (unwind-protect
          (begin
            (set! root-port (open-file (list path: fifo-path direction: 'input-output buffering: #f)))
            (input-port-timeout-set! root-port 0)
            (let fill ((i 1))
              (when (fx< i cap)
                (write-u8 43 root-port)
                (fill (fx1+ i))))
            (setenv "GERBIL_JOBSERVER" fifo-path)
            (thunk))
          (begin
            (if prev-env
              (setenv "GERBIL_JOBSERVER" prev-env)
              (setenv "GERBIL_JOBSERVER"))
            (with-lock __jobserver-mx
              (lambda ()
                (when (equal? __jobserver-path fifo-path)
                  (jobserver-close-cached-locked!))))
            (when root-port
              (with-catch void (lambda () (close-port root-port))))
            (when (file-exists? fifo-path)
              (with-catch void (lambda () (delete-file fifo-path))))))))))

