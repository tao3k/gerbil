;;; -*- Gerbil -*-
;;; © vyzo
;;; isolated and parallel subprocess test coordinator for gxtest
(import :std/error
        :std/iter
        (only-in :std/io/util with-buffered-reader)
        :std/os/process
        :std/sync/wg)
(export run-isolated-tests)

(def (safe-file-size (path : :string)) => :fixnum
  (with-catch (lambda (_) 0)
    (lambda ()
      (let (sz (file-size path))
        (if (fixnum? sz) sz 0)))))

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
  (def wg (and (fx> cores 1) (pair? ordered-files) (make-wg (min cores (length ordered-files)))))
  (for (file ordered-files)
    (wg-add! wg
      (lambda ()
        (try
         (using (child (start-process! program [options ... "--" file]
                         gxexec: #t cgroup: cgroup
                         stdin-redirection: #f stderr-to-stdout: #t) : Process)
           (unwind-protect!
             (begin
               (relay-output child file)
               (using (result (child.wait) : ProcessExit)
                 (cond
                  (result.signal (failed! file (string-append "signal " (number->string result.signal))))
                  ((not (eqv? result.code 0))
                   (failed! file (string-append "exit status " (number->string result.code)))))))
             (child.close)))
         (catch (e)
           (failed! file (exception->string e)))))))
  (wg-wait! wg)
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
