;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Gerbil compiler host OS/CPU/RAM detection & worker GAMBOPT sizing
prelude: "../../core"
package: gerbil/compiler/base
namespace: gxc

(export #t)

;; Parallel build support: a fixed worker pool starts when the first job is
;; submitted, allowing native compilation to overlap with Scheme expansion.
;; Job dependencies are tracked via completion handles rather than blocked
;; threads.
(def (available-build-cores)
  (let* ((value (getenv "GERBIL_BUILD_CORES" #f))
         (configured (and value (string->number value))))
    (if (and (integer? configured) (> configured 0))
      configured
      (max 1 (##core-count)))))

;; (`inv_SingleSourcePCoreProbeNoRedundantFork`,
;; `inv_SingleSourceGscHeapCapBounded`, `inv_UserExplicitCapPreserved`):
;; Single authoritative P-core & host RAM introspection primitives (resolved via
;; PATH `sysctl` on Darwin, never hardcoding `/usr/sbin/sysctl` for Nix/sandbox
;; portability) and canonical native Gambit per-worker `GAMBOPT` hard heap
;; ceiling (`h<KB>`) shared across `gerbil/compiler/driver`, `:std/make`,
;; `:std/make/broker`, `:std/make/test-engine`, `build-libgerbil.ss`, and `gxtest`.
(def (read-sysctl-int key)
  (with-catch
   (lambda (e)
     (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
       #f
       (raise e)))
   (lambda ()
     (let ((p (open-process [path: "sysctl"
                             arguments: (list "-n" key)
                             stdin-redirection: #f
                             stdout-redirection: #t
                             stderr-redirection: #f])))
       (unwind-protect
         (let ((line (read-line p)))
           (and (string? line) (string->number line)))
         (begin
           (with-catch void (lambda () (process-status p)))
           (with-catch void (lambda () (close-port p)))))))))

;; Runtime OS predicates so `src/bootstrap` stays platform-independent across
;; Linux, Darwin, BSD, and Windows regardless of the host that runs bootstrap.sh.
(def __compiler-os-string
  (delay-atomic
   (let* ((st (system-type))
          (os (and (pair? st) (pair? (cdr st)) (pair? (cddr st)) (caddr st))))
     (if (symbol? os) (symbol->string os) ""))))

(def (compiler-os-darwin?)
  (string-prefix? "darwin" (force __compiler-os-string)))

(def (compiler-os-linux?)
  (string-prefix? "linux" (force __compiler-os-string)))

(def (compiler-os-visualc?)
  (let ((s (force __compiler-os-string)))
    (or (string-prefix? "visualc" s)
        (string-prefix? "mingw" s)
        (string-prefix? "msvc" s)
        (string-prefix? "msys" s)
        (string-prefix? "win" s))))

(def (compiler-os-freebsd-or-netbsd?)
  (let ((s (force __compiler-os-string)))
    (or (string-prefix? "freebsd" s)
        (string-prefix? "netbsd" s))))

(def __available-perf-cores-promise
  (delay-atomic
    (let ((hw (max 1 (##core-count))))
      (if (compiler-os-darwin?)
        (let ((n (read-sysctl-int "hw.perflevel0.physicalcpu")))
          (if (and (fixnum? n) (fx> n 0) (fx<= n hw)) n hw))
        hw))))

(def (available-perf-cores)
  (force __available-perf-cores-promise))

(def __available-host-mem-mb-promise
  (delay-atomic
    (cond
      ((compiler-os-darwin?)
       (let ((bytes (read-sysctl-int "hw.memsize")))
         (if (and (integer? bytes) (> bytes 0))
           (max 256 (quotient bytes (* 1024 1024)))
           4096)))
      ((compiler-os-linux?)
       (if (file-exists? "/proc/meminfo")
         (with-catch
          (lambda (e)
            (if (or (os-exception? e) (no-such-file-or-directory-exception? e))
              4096
              (raise e)))
          (lambda ()
            (call-with-input-file "/proc/meminfo"
              (lambda (port)
                (let loop ()
                  (let ((line (read-line port)))
                    (cond
                     ((eof-object? line) 4096)
                     ((string-prefix? "MemTotal:" line)
                      (let* ((parts (filter (lambda (s) (fx> (string-length s) 0))
                                            (string-split line #\space)))
                             (kb (and (pair? (cdr parts)) (string->number (cadr parts)))))
                        (if (and (integer? kb) (> kb 0))
                          (max 256 (quotient kb 1024))
                          4096)))
                     (else (loop)))))))))
         4096))
      (else 4096))))

(def (available-host-mem-mb)
  (force __available-host-mem-mb-promise))

(def (worker-gambopt-flag-digits? tok prefix-ch)
  (let ((len (string-length tok)))
    (and (fx>= len 2)
         (eqv? (string-ref tok 0) prefix-ch)
         (let lp ((i 1))
           (or (fx= i len)
               (let ((c (string-ref tok i)))
                 (and (char>=? c #\0) (char<=? c #\9) (lp (fx1+ i)))))))))

(def (worker-heap-cap-kb (slots 1) (host-mem-mb #f))
  (let* ((raw-mb (or host-mem-mb (available-host-mem-mb)))
         (mb (if (and (fixnum? raw-mb) (fx> raw-mb 512)) raw-mb 512))
         (s (fxmax 1 slots))
         (share-mb (fxquotient (fx* mb 3) (fx* s 4))))
    (fx* (fxmax 512 (fxmin 2048 share-mb)) 1024)))

(def (worker-gambopt (existing #f) (live-ratio #f) (max-heap-kb #f) (procs 1))
  (let* ((raw-tokens (if (and (string? existing) (fx> (string-length existing) 0))
                       (filter (lambda (s) (fx> (string-length s) 0))
                               (string-split existing #\,))
                       []))
         (kept (filter (lambda (tok) (not (worker-gambopt-flag-digits? tok #\p))) raw-tokens))
         (has-live? (ormap (lambda (tok)
                             (or (worker-gambopt-flag-digits? tok #\l)
                                 (string-prefix? "live-ratio=" tok)))
                           kept))
         (has-heap? (ormap (lambda (tok)
                             (or (worker-gambopt-flag-digits? tok #\h)
                                 (string-prefix? "max-heap=" tok)))
                           kept))
         (eff-procs (if (and (fixnum? procs) (fx> procs 1)) procs 1))
         (extra (append [(string-append "p" (number->string eff-procs))]
                        (if (and live-ratio (fx> live-ratio 0) (not has-live?))
                          [(string-append "l" (number->string live-ratio))]
                          [])
                        (if (and max-heap-kb (fx> max-heap-kb 0) (not has-heap?))
                          [(string-append "h" (number->string max-heap-kb))]
                          []))))
    (string-join (append kept extra) ",")))

(def (env-with-worker-gambopt (base-env #f) (live-ratio 60) (max-heap-kb #f))
  (let* ((env (if base-env
                base-env
                (map (lambda (entry) (string-append (car entry) "=" (cdr entry)))
                     (get-environment-variables))))
         (existing (let lp ((rest env))
                     (cond
                      ((null? rest) #f)
                      ((string-prefix? "GAMBOPT=" (car rest))
                       (substring (car rest) 8 (string-length (car rest))))
                      (else (lp (cdr rest))))))
         (filtered (filter (lambda (s) (not (string-prefix? "GAMBOPT=" s))) env))
         (gopt (worker-gambopt existing live-ratio max-heap-kb)))
    (cons (string-append "GAMBOPT=" gopt) filtered)))
