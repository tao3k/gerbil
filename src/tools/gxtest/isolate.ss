;;; -*- Gerbil -*-
;;; © vyzo
;;; isolated and parallel subprocess test coordinator for gxtest
(import :std/error
        :std/iter
        (only-in :std/io/util with-buffered-reader)
        :std/make/cas
        :std/os/process
        :std/sync/wg)
(export run-isolated-tests)

(def (safe-file-size (path : :string)) => :fixnum
  (with-catch (lambda (_) 0)
    (lambda ()
      (let (sz (file-size path))
        (if (fixnum? sz) sz 0)))))

(def (gxtest-cas-enabled? (cgroup :? :string := #f))
  => :boolean
  (:- (and (not cgroup) (not (eq? (cas-mode) 'off))) :boolean))

(def (gxtest-maybe-emit-receipt!)
  => :void
  (let (r (getenv "GERBIL_CAS_RECEIPT" #f))
    (when (and r (not (member (string-downcase r) '("0" "false" "no" "off"))))
      (with-catch void
        (lambda ()
          (parameterize ((current-output-port (current-error-port)))
            (displayln (cas-gxtest-format-receipt)))))))
  (void))

(def (run-isolated-tests (files : List) (filter :? :string)
                         (features : List) (verbosity : :fixnum)
                         (global? : :boolean) (cores : :fixnum) (cgroup :? :string))
  => :fixnum
  (def program (path-expand "~~bin/gxtest"))
  (def options
    [program "-v" (number->string verbosity)
     (if global? ["-g"] []) ...
     (if filter ["-r" filter] []) ...
     (if (pair? features)
       ["-D" (string-join (map symbol->string features) ",")]
       [])
     ...])
  ;; Longest Processing Time (LPT) scheduling: launch the largest test files
  ;; first under --parallel so heavy suites do not straggle at the tail.
  (def ordered-files
    (if (and (fx> cores 1) (pair? files) (pair? (cdr files)))
      (list-sort (lambda (a b) (fx> (safe-file-size a) (safe-file-size b))) files)
      files))
  (def failures [])
  (def output-lock (make-mutex 'gxtest-output))
  (def (emit-prefixed-bytes! (file : :string) (bv : :u8vector))
    (let ((len (u8vector-length bv)))
      (when (fx> len 0)
        (let ((prefix (string-append "[" file "] "))
              (out    (open-output-u8vector)))
          (let ((prefix-bv (string->utf8 prefix)))
            (let lp ((start 0) (i 0))
              (cond
               ((fx>= i len)
                (when (fx> i start)
                  (write-u8vector prefix-bv out)
                  (write-subu8vector bv start i out)
                  (write-u8 10 out)))
               ((fx= (u8vector-ref bv i) 10)
                (write-u8vector prefix-bv out)
                (write-subu8vector bv start i out)
                (write-u8 10 out)
                (lp (fx1+ i) (fx1+ i)))
               (else
                (lp start (fx1+ i))))))
          (let ((prefixed (get-output-u8vector out)))
            (with-lock output-lock
              (lambda ()
                (write-u8vector prefixed (current-output-port))
                (force-output))))))))
  (def (relay-output (child : Process) (file : :string))
    (def prefix (string-append "[" file "] "))
    (def (emit! (bytes : :u8vector))
      (with-lock output-lock
        (lambda ()
          (display prefix)
          (write-u8vector bytes (current-output-port))
          (write-u8 10)
          (force-output))))
    (with-buffered-reader (reader (child.stdout))
      ;; get-output-u8vector drains the bytes accumulated since the last line.
      (let (line (open-output-u8vector))
        (let loop ()
          (let (byte (reader.read-u8))
            (cond
             ((eof-object? byte)
              (let (tail (get-output-u8vector line))
                (unless (fxzero? (u8vector-length tail)) (emit! tail))))
             ((eqv? byte 10)
              (emit! (get-output-u8vector line))
              (loop))
             (else
              (write-u8 byte line)
              (loop))))))))
  (def (failed! (file : :string) (detail : :string))
    (with-lock output-lock
      (lambda ()
        (set! failures (cons (cons file detail) failures))
        (displayln "ERROR MODULE " file " " detail)
        (force-output))))
  (def cas-on? (gxtest-cas-enabled? cgroup))
  (def uncached-runs 0)
  (def (active-cas-ctx (cas-ctx :? GxtestCasContext))
    (and cas-ctx
         (if (fx> (with-lock output-lock (lambda () uncached-runs)) 0)
           (cas-gxtest-fresh-memo-context cas-ctx)
           cas-ctx)))
  (def (run-batch! (cas-ctx :? GxtestCasContext) (lease :? CasLease))
    (def wg (and (fx> cores 1) (pair? ordered-files)
                 (make-wg (min cores (length ordered-files)))))
    (for (file ordered-files)
      (wg-add! wg
        (lambda ()
          (try
           (let* ((file-ctx (active-cas-ctx cas-ctx))
                  (pre-key  (and file-ctx
                                 (with-catch (lambda (_) #f)
                                   (lambda ()
                                     (cas-gxtest-pass-key file-ctx file filter features verbosity global?)))))
                  (hit-bv   (and file-ctx pre-key
                                 (cas-gxtest-lookup-pass file-ctx pre-key lease))))
             (if hit-bv
               (emit-prefixed-bytes! file hit-bv)
               ;; On miss, the child `gxtest` runs the module with Layer-2 expansion
               ;; CAS and publishes the unified unprefixed Layer-1 pass receipt.
               (using (child (start-process! program [options ... "--" file]
                               gxexec: #t cgroup: cgroup
                               stdin-redirection: #f stderr-to-stdout: #t)
                             : Process)
                 (unwind-protect!
                   (begin
                     (relay-output child file)
                     (using (result (child.wait) : ProcessExit)
                       (cond
                        (result.signal (failed! file (string-append "signal " (number->string result.signal))))
                        ((not (eqv? result.code 0))
                         (failed! file (string-append "exit status " (number->string result.code)))))))
                   (begin
                     ;; Uncached child may mutate shared fixtures, compiled modules,
                     ;; external libraries, or extra inputs; refresh subsequent tasks.
                     (with-lock output-lock
                       (lambda () (set! uncached-runs (fx1+ uncached-runs))))
                     (child.close))))))
           (catch (e)
             (failed! file (exception->string e)))))))
    (wg-wait! wg))
  (if cas-on?
    (let (store (open-cas-store))
      (cas-with-lease store
        (lambda (lease)
          (run-batch! (make-gxtest-cas-context store) lease)))
      (gxtest-maybe-emit-receipt!))
    (run-batch! #f #f))
  (if (null? failures)
    0
    (begin
      (displayln "FAILED MODULES (" (length failures) "):")
      (for-each
        (lambda (failure)
          (displayln "  " (car failure) ": " (cdr failure)))
        (reverse! failures))
      (force-output)
      42)))
