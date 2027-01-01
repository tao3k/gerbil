;;; -*- Gerbil -*-
;;; Subprocess isolation and bounded parallel test execution
(import :std/test
        :std/io/tempfile
        :std/list/list
        :std/make/cas
        :std/misc/ports
        :std/misc/process
        :std/source
        :std/text/rx)
(export gxtest-test)

(def tool-source (path-expand "gxtest.ss" (this-source-directory)))

(def (write-fixture (directory : :string) (name : :string) (forms : List))
  => :string
  (let (path (path-expand name directory))
    (call-with-output-file path
      (lambda (port)
        (for-each (lambda (form) (write form port) (newline port)) forms)))
    path))

(def (run-cli (directory : :string) (args : List)
              (collect : :procedure := read-all-as-string)
              env: (extra-env : List := '("GERBIL_CAS=0")))
  (def status #f)
  (def base-env
    (let (override-keys (map (lambda (kv)
                               (let (eq (string-index kv #\=))
                                 (if eq (substring kv 0 eq) kv)))
                             extra-env))
      (append extra-env
              (map (lambda (e) (string-append (car e) "=" (cdr e)))
                   (filter (lambda (e) (not (member (car e) override-keys)))
                           (get-environment-variables))))))
  (def output
    (invoke (path-expand "~~bin/gxi")
            ["-e" (object->string `(import ,tool-source))
             "-e" (object->string `(main ,@args))]
            directory: directory environment: base-env coprocess: collect
            stdout-redirection: #t stderr-redirection: #t
            check-status: (lambda (value _) (set! status value))))
  (values status output))

(def (passing-fixture (directory : :string) (name : :string))
  => :string
  (write-fixture directory name
    '((import :std/test :std/os/pid)
      (export fixture-test)
      (def fixture-test
        (test-suite "fixture"
          (test-case "fresh process"
            (check (getenv "GERBIL_GXTEST_ISOLATION_PROBE" #f) => #f)
            (setenv "GERBIL_GXTEST_ISOLATION_PROBE" "changed")
            (write-file-string (string-append (number->string (getpid)) ".pid") "ran")))))))

(def gxtest-test
  (test-suite "gxtest subprocess execution"
    (test-case "isolation gives each module a fresh process and preserves its directory"
      (call-with-temporary-directory "gxtest-isolation-"
        (lambda (directory)
          (passing-fixture directory "one-test.ss")
          (passing-fixture directory "two-test.ss")
          (let-values (((status output) (run-cli directory ["--isolate" "-v" "5"])))
            (check status => 0)
            (check (length (filter (cut string-suffix? ".pid" <>)
                                  (directory-files directory))) => 2)
            (check (rx-match? (compile-rx "CASE-OK fresh process") output) => #t)))))

    (test-case "suite filters and feature flags reach isolated children"
      (call-with-temporary-directory "gxtest-options-"
        (lambda (directory)
          (write-fixture directory "options-test.ss"
            '((import :std/test)
              (export selected-test excluded-test)
              (cond-expand
                (gxtest-isolation-feature (def enabled #t))
                (else (def enabled #f)))
              (def selected-test
                (test-suite "selected"
                  (test-case "feature forwarded" (check enabled => #t))))
              (def excluded-test
                (test-suite "excluded"
                  (test-case "must not run" (error "filter was lost"))))))
          (let-values (((status output)
                        (run-cli directory ["--parallel" "2" "-D" "gxtest-isolation-feature"
                                            "-r" "^selected-test$" "-v" "5" "."])))
            (check status => 0)
            (check (rx-match? (compile-rx "CASE-OK feature forwarded") output) => #t)
            (check (rx-match? (compile-rx "CASE must not run") output) => #f)))))

    (test-case "failed and abruptly exiting children do not skip later modules"
      (call-with-temporary-directory "gxtest-failure-"
        (lambda (directory)
          (write-fixture directory "a-fail-test.ss"
            '((import :std/test)
              (export fail-test)
              (def fail-test
                (test-suite "failure" (test-case "failed check" (check 1 => 2))))))
          (write-fixture directory "b-exit-test.ss"
            '((import :std/test)
              (export exit-test)
              (def exit-test
                (test-suite "exit" (test-case "abrupt exit" (exit 17))))))
          (write-fixture directory "c-kill-test.ss"
            '((import :std/test :std/os/pid :std/os/signal)
              (export kill-test)
              (def kill-test
                (test-suite "kill" (test-case "signal termination" (kill (getpid) SIGKILL))))))
          (write-fixture directory "d-import-test.ss"
            '((error "module import failed")))
          (passing-fixture directory "z-pass-test.ss")
          (for-each
            (lambda (options)
              (let-values (((status output) (run-cli directory [options ... "-v" "0" "."])))
                (check status => (* 42 256))
                (check (rx-match? (compile-rx "ERROR MODULE .*a-fail-test.ss") output) => #t)
                (check (rx-match? (compile-rx "ERROR MODULE .*b-exit-test.ss") output) => #t)
                (check (rx-match? (compile-rx "ERROR MODULE .*c-kill-test.ss") output) => #t)
                (check (rx-match? (compile-rx "ERROR MODULE .*d-import-test.ss") output) => #t)
                (let (summary (member "FAILED MODULES (4):"
                                     (call-with-input-string output read-all-as-lines)))
                  (check (and summary (length summary)) => 5)
                  (when summary
                    (check (list-sort string<?
                             (map (lambda (line) (car (string-split line #\:))) (cdr summary)))
                           => ["  ./a-fail-test.ss" "  ./b-exit-test.ss"
                               "  ./c-kill-test.ss" "  ./d-import-test.ss"])))))
            '(("--isolate") ("--parallel" "2")))
          (check (length (filter (cut string-suffix? ".pid" <>)
                                (directory-files directory))) => 2))))

    (test-case "isolated modules clean up helpers holding their output open"
      (call-with-temporary-directory "gxtest-helper-"
        (lambda (directory)
          (write-fixture directory "helper-test.ss"
            '((import :std/test)
              (export helper-test)
              (def helper-test
                (test-suite "helper"
                  (test-case "launch background writer"
                    (open-process
                     [path: "/bin/sh"
                      arguments: ["-c" "sleep 3; echo leaked-helper-output"]
                      stdout-redirection: #f stderr-redirection: #f]))))))
          (let-values (((status output) (run-cli directory ["--isolate" "-v" "0" "."])))
            (check status => 0)
            (check (rx-match? (compile-rx "leaked-helper-output") output) => #f)))))

    (test-case "an unusable cgroup fails the module before it starts"
      (call-with-temporary-directory "gxtest-cgroup-"
        (lambda (directory)
          (passing-fixture directory "never-test.ss")
          (let-values (((status output) (run-cli directory ["--cgroup" directory "."])))
            (check status => (* 42 256))
            (check (rx-match? (compile-rx "ERROR MODULE .*never-test.ss") output) => #t)
            (check (filter (cut string-suffix? ".pid" <>) (directory-files directory)) => [])))))

    (when (getenv "GERBIL_TEST_CGROUP_ROOT" #f)
      (test-case "a helper in a new session is cleaned up by the module cgroup"
        (call-with-temporary-directory "gxtest-session-"
          (lambda (directory)
            (def root (getenv "GERBIL_TEST_CGROUP_ROOT"))
            (write-fixture directory "session-test.ss"
              '((import :std/test)
                (export session-test)
                (def session-test
                  (test-suite "session"
                    (test-case "start a new session"
                      (check (process-status
                              (open-process
                               [path: "/bin/sh"
                                arguments:
                                ["-c" "exec setsid -w sh -c 'cat /proc/self/cgroup > scope || exit 1; (sleep 3; echo escaped-helper-output) &'"]
                                stdout-redirection: #f stderr-redirection: #f]))
                             => 0))))))
            (let-values (((status output) (run-cli directory ["--cgroup" root "."])))
              (check status => 0)
              (check (rx-match? (compile-rx "escaped-helper-output") output) => #f)
              (let (leaf (path-strip-directory
                          (call-with-input-file (path-expand "scope" directory) read-line)))
                (check (string-prefix? "gxexec-" leaf) => #t)
                (check (file-exists? (path-expand leaf root)) => #f)))))))

    (test-case "a partial UTF-8 sequence preserves the child's exit status and output"
      (call-with-temporary-directory "gxtest-bytes-"
        (lambda (directory)
          (def (run ending)
            (write-fixture directory "bytes-test.ss"
              `((import :std/test :std/os/pid :std/os/signal)
                (export bytes-test)
                (def bytes-test
                  (test-suite "bytes"
                    (test-case "partial output"
                      (write-u8 #xc3)
                      (force-output)
                      ,ending)))))
            (run-cli directory ["--isolate" "-v" "0" "bytes-test.ss"] read-all-as-u8vector))
          (def line (u8vector-append (string->utf8 "[bytes-test.ss] ") #u8(#xc3 10)))
          (let-values (((status output) (run '(exit 0))))
            (check status => 0)
            (check output => line))
          (let-values (((status output) (run '(kill (getpid) SIGKILL))))
            (def summary
              (string-append "ERROR MODULE bytes-test.ss signal 9\n"
                             "FAILED MODULES (1):\n"
                             "  bytes-test.ss: signal 9\n"))
            (check status => (* 42 256))
            (check output => (u8vector-append line (string->utf8 summary)))))))

    (test-case "parallel output preserves prefixed stdout and stderr lines and final fragments"
      (call-with-temporary-directory "gxtest-output-"
        (lambda (directory)
          (def payload (make-string 8192 #\x))
          (for-each
            (lambda (name)
              (write-fixture directory (string-append name "-test.ss")
                `((import :std/test)
                  (export fixture-test)
                  (def fixture-test
                    (test-suite "output"
                      (test-case "fragmented writes"
                        (for-each
                          (lambda (port)
                            (for-each
                              (lambda (index)
                                (display ,name port)
                                (display index port)
                                (display ,payload port)
                                (force-output port)
                                (thread-sleep! .01)
                                (display ":end" port)
                                (newline port)
                                (force-output port))
                              '(0 1 2 3)))
                          (list (current-output-port) (current-error-port)))
                        (display ,(string-append name ":tail"))
                        (force-output)
                        (exit 0)))))))
            '("a" "b"))
          (let-values (((status output)
                        (run-cli directory ["--parallel" "2" "-v" "0" "a-test.ss" "b-test.ss"])))
            (check status => 0)
            (def expected
              (append-map
               (lambda (name)
                 (def prefix (string-append "[" name "-test.ss] " name))
                 (cons (string-append prefix ":tail")
                       (append-map
                        (lambda (index)
                          (def line (string-append prefix (number->string index) payload ":end"))
                          [line line])
                        '(0 1 2 3))))
               '("a" "b")))
            (check (list-sort string<? (call-with-input-string output read-all-as-lines))
                   => (list-sort string<? expected))))))

    (test-case "parallel execution overlaps modules and respects its process limit"
      (call-with-temporary-directory "gxtest-parallel-"
        (lambda (directory)
          (for-each
            (lambda (name)
              (write-fixture directory (string-append name "-test.ss")
                `((import :std/test)
                  (export fixture-test)
                  (def fixture-test
                    (test-suite "parallel"
                      (test-case "overlap"
                        (write-file-string ,(string-append name ".start")
                                           (number->string (time->seconds (current-time))))
                        (let loop ((remaining 1000))
                          (unless (>= (length (filter (cut string-suffix? ".start" <>)
                                                      (directory-files "."))) 2)
                            (when (zero? remaining) (error "second process never started"))
                            (thread-sleep! .01)
                            (loop (1- remaining))))
                        (thread-sleep! .2)
                        (write-file-string ,(string-append name ".end")
                                           (number->string (time->seconds (current-time))))))))))
            '("a" "b" "c" "d"))
          (let-values (((status _) (run-cli directory ["--parallel" "2" "-v" "0" "."])))
            (check status => 0))
          (let* ((events
                  (append-map
                   (lambda (name)
                     [(cons (string->number (read-file-string
                                             (path-expand (string-append name ".start") directory))) 1)
                      (cons (string->number (read-file-string
                                             (path-expand (string-append name ".end") directory))) -1)])
                   '("a" "b" "c" "d")))
                 (ordered (list-sort (lambda (a b) (< (car a) (car b))) events)))
            (let loop ((rest ordered) (active 0) (peak 0))
              (if (null? rest)
                (begin (check active => 0) (check peak => 2))
                (let (active (+ active (cdar rest)))
                  (loop (cdr rest) active (max peak active)))))))))

    (test-case "parallelism must be a positive integer"
      (call-with-temporary-directory "gxtest-invalid-"
        (lambda (directory)
          (for-each
            (lambda (value)
              (let-values (((status _) (run-cli directory ["--parallel" value])))
                (check (zero? status) => #f)))
            '("0" "-1" "1.5" "nope")))))

    (test-case "installed tools and gerbil dispatch load expander in both AOT and symlink modes"
      (call-with-temporary-directory "gxtest-installed-"
        (lambda (directory)
          (write-fixture directory "support-test.ss"
            '((import :std/test :std/make)
              (export support-test)
              (def support-test
                (test-suite "support"
                  (test-case "make proc available"
                    (check (procedure? make) => #t))))))
          (let ((gxtest (path-expand "~~bin/gxtest"))
                (gxtags (path-expand "~~bin/gxtags"))
                (gerbil (path-expand "~~bin/gerbil"))
                (override (path-expand "override" directory)))
            (create-directory* (path-expand "std" override))
            (when (file-exists? gxtest)
              (let (status #f)
                (invoke gxtest ["-v" "0" "support-test.ss"]
                        directory: directory
                        coprocess: read-all-as-string
                        stdout-redirection: #t stderr-redirection: #t
                        check-status: (lambda (value _) (set! status value)))
                (check status => 0)))
            (when (file-exists? gxtags)
              (let ((status #f)
                    (tags (path-expand "TAGS" directory)))
                (invoke gxtags ["-o" tags "support-test.ss"]
                        directory: directory
                        coprocess: read-all-as-string
                        stdout-redirection: #t stderr-redirection: #t
                        check-status: (lambda (value _) (set! status value)))
                (check status => 0)
                (check (file-exists? tags) => #t)))
            (for-each
              (lambda (spec)
                (let ((bin (path-expand (string-append "~~bin/" (car spec))))
                      (args (cdr spec)))
                  (when (file-exists? bin)
                    (let (status #f)
                      (invoke bin args
                              directory: directory
                              coprocess: read-all-as-string
                              stdout-redirection: #t stderr-redirection: #t
                              check-status: (lambda (value _) (set! status value)))
                      (check status => 0)))))
              '(("gxpkg" "help")
                ("gxdoc" "-h")
                ("gxrun" "-h")
                ("gxensemble" "help")
                ("gxhttpd" "-h")))
            (when (file-exists? gerbil)
              (let (status #f)
                (invoke gerbil ["httpd" "-h"]
                        directory: directory
                        coprocess: read-all-as-string
                        stdout-redirection: #t stderr-redirection: #t
                        check-status: (lambda (value _) (set! status value)))
                (check status => 0))
              (let (status #f)
                (invoke gerbil ["test" "-v" "0" "support-test.ss"]
                        directory: directory
                        coprocess: read-all-as-string
                        stdout-redirection: #t stderr-redirection: #t
                        check-status: (lambda (value _) (set! status value)))
                (check status => 0))
              ;; A load-path entry containing std/ must fall back cleanly instead of
              ;; bypassing load-path overrides via a precompiled AOT tool.
              (let* ((status #f)
                     (existing (getenv "GERBIL_LOADPATH" #f))
                     (loadpath (if (and existing (not (string-empty? existing)))
                                 (string-append override ":" existing)
                                 override))
                     (env (cons (string-append "GERBIL_LOADPATH=" loadpath)
                                (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                     (filter (lambda (e) (not (string=? (car e) "GERBIL_LOADPATH")))
                                             (get-environment-variables))))))
                (invoke gerbil ["test" "-v" "0" "support-test.ss"]
                        directory: directory
                        environment: env
                        coprocess: read-all-as-string
                        stdout-redirection: #t stderr-redirection: #t
                        check-status: (lambda (value _) (set! status value)))
                (check status => 0)))))))

    (test-case "CAS pass-only receipt caching skips unchanged tests in serial and parallel modes"
      (call-with-temporary-directory "gxtest-cas-pass-"
        (lambda (directory)
          (def cas-dir (path-expand "cas-store" directory))
          (def run-log (path-expand "executions.log" directory))
          (write-fixture directory "cached-test.ss"
            `((import :std/test :std/misc/ports)
              (export cached-test)
              (def cached-test
                (test-suite "cas-pass"
                  (test-case "records execution"
                    (call-with-output-file [path: ,run-log append: #t create: 'maybe]
                      (lambda (p) (display "ran" p) (newline p)))
                    (check (+ 20 22) => 42))))))
          (def cas-env [(string-append "GERBIL_CAS=1")
                        (string-append "GERBIL_CAS_DIR=" cas-dir)
                        "GERBIL_CAS_RECEIPT=1"])
          ;; 1. Cold serial run populates Layer 1 pass receipt & Layer 2 expansion cache
          (let-values (((st1 out1) (run-cli directory ["-v" "5" "cached-test.ss"] env: cas-env)))
            (check st1 => 0)
            (check (rx-match? (compile-rx "CASE-OK records execution") out1) => #t)
            (check (length (call-with-input-file run-log read-all-as-lines)) => 1))
          ;; 2. Warm serial run hits CAS pass receipt without re-executing test body!
          (let-values (((st2 out2) (run-cli directory ["-v" "5" "cached-test.ss"] env: cas-env)))
            (check st2 => 0)
            (check (rx-match? (compile-rx "CASE-OK records execution") out2) => #t)
            (check (rx-match? (compile-rx "pass=1h/0m") out2) => #t)
            (check (length (call-with-input-file run-log read-all-as-lines)) => 1))
          ;; 3. Warm parallel run hits unified Layer-1 pass receipt populated by serial run
          ;;    and replays with `[file] ` prefix without spawning or re-executing!
          (let-values (((st3 out3) (run-cli directory ["--parallel" "2" "-v" "5" "cached-test.ss"] env: cas-env)))
            (check st3 => 0)
            (check (rx-match? (compile-rx "\\[cached-test.ss\\] .*CASE-OK records execution") out3) => #t)
            (check (rx-match? (compile-rx "pass=1h/0m") out3) => #t)
            (check (length (call-with-input-file run-log read-all-as-lines)) => 1)))))

    (test-case "CAS never caches failing tests and invalidates on dependency or native lib edits"
      (call-with-temporary-directory "gxtest-cas-inval-"
        (lambda (directory)
          (def cas-dir (path-expand "cas-store" directory))
          (def ext-dir (path-expand "ext-lib" directory))
          (def fake-lib (path-expand (cond-expand (darwin "libprobe.dylib") (else "libprobe.so")) ext-dir))
          (def lib-env-key (cond-expand (darwin "DYLD_FALLBACK_LIBRARY_PATH") (else "LD_LIBRARY_PATH")))
          (def run-log (path-expand "dep-runs.log" directory))
          (create-directory* ext-dir)
          (write-file-string fake-lib "native-abi-rev-1")
          (write-fixture directory "helper.ss"
            '((export helper-val)
              (def (helper-val) 100)))
          (write-fixture directory "dep-test.ss"
            `((import :std/test :std/misc/ports "./helper")
              (export dep-test)
              (def dep-test
                (test-suite "dep-inval"
                  (test-case "checks helper"
                    (call-with-output-file [path: ,run-log append: #t create: 'maybe]
                      (lambda (p) (display (helper-val) p) (newline p)))
                    (check (> (helper-val) 0) => #t))))))
          (write-fixture directory "fail-test.ss"
            '((import :std/test)
              (export fail-test)
              (def fail-test
                (test-suite "always-fail"
                  (test-case "fails" (check 1 => 2))))))
          (def cas-env ["GERBIL_CAS=1"
                        (string-append "GERBIL_CAS_DIR=" cas-dir)
                        (string-append lib-env-key "=" ext-dir)
                        "GERBIL_CAS_RECEIPT=1"])
          ;; 1. Failing test is never cached
          (let-values (((sf1 _) (run-cli directory ["-v" "0" "fail-test.ss"] env: cas-env)))
            (check sf1 => (* 42 256)))
          (let-values (((sf2 _) (run-cli directory ["-v" "0" "fail-test.ss"] env: cas-env)))
            (check sf2 => (* 42 256)))
          ;; 2. Passing dep-test runs once, then hits warm CAS
          (let-values (((st1 _) (run-cli directory ["-v" "0" "dep-test.ss"] env: cas-env)))
            (check st1 => 0)
            (check (call-with-input-file run-log read-all-as-lines) => '("100")))
          (let-values (((st2 out2) (run-cli directory ["-v" "0" "dep-test.ss"] env: cas-env)))
            (check st2 => 0)
            (check (rx-match? (compile-rx "pass=1h/0m") out2) => #t)
            (check (call-with-input-file run-log read-all-as-lines) => '("100")))
          ;; 3. Editing imported `./helper.ss` invalidates pass receipt & re-runs live!
          (write-fixture directory "helper.ss"
            '((export helper-val)
              (def (helper-val) 200)))
          (let-values (((st3 _) (run-cli directory ["-v" "0" "dep-test.ss"] env: cas-env)))
            (check st3 => 0)
            (check (call-with-input-file run-log read-all-as-lines) => '("100" "200")))
          ;; 4. Editing external `.dylib`/`.so` in DYLD_FALLBACK_LIBRARY_PATH / LD_LIBRARY_PATH invalidates!
          (write-file-string fake-lib "native-abi-rev-2-updated")
          (let-values (((st4 _) (run-cli directory ["-v" "0" "dep-test.ss"] env: cas-env)))
            (check st4 => 0)
            (check (call-with-input-file run-log read-all-as-lines) => '("100" "200" "200"))))))

    (test-case "CAS expansion early-cutoff skips macro expansion on runtime-only .o1 edit"
      (call-with-temporary-directory "gxtest-cas-expand-"
        (lambda (directory)
          (def cas-dir (path-expand "cas-store" directory))
          (def lib-dir (path-expand "lib" directory))
          (def src-dir (path-expand "src" directory))
          (def out-log (path-expand "vals.log" directory))
          (create-directory* lib-dir)
          (create-directory* src-dir)
          (write-file-string (path-expand "gerbil.pkg" src-dir) "(package: gxtestcas)\n")
          (write-fixture src-dir "svc.ss"
            '((export compute-answer)
              (def (compute-answer x)
                (let lp ((i 0) (acc x))
                  (if (fx= i 10) acc (lp (fx1+ i) (fx1+ acc)))))))
          (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir (path-expand "svc.ss" src-dir)]
                  directory: src-dir coprocess: void)
          (write-fixture directory "svc-test.ss"
            `((import :std/test :std/misc/ports :gxtestcas/svc)
              (export svc-test)
              (def svc-test
                (test-suite "svc"
                  (test-case "calls compiled module"
                    (let (v (compute-answer 32))
                      (call-with-output-file [path: ,out-log append: #t create: 'maybe]
                        (lambda (p) (display v p) (newline p)))
                      (check (> v 40) => #t)))))))
          (def cas-env ["GERBIL_CAS=1"
                        (string-append "GERBIL_CAS_DIR=" cas-dir)
                        (string-append "GERBIL_LOADPATH=" lib-dir)
                        "GERBIL_CAS_RECEIPT=1"])
          ;; 1. Cold run populates both Layer 1 pass receipt and Layer 2 expansion cache
          (let-values (((st1 _) (run-cli directory ["-v" "0" "svc-test.ss"] env: cas-env)))
            (check st1 => 0)
            (check (call-with-input-file out-log read-all-as-lines) => '("42")))
          ;; 2. Implementation-only edit to :gxtestcas/svc (same export signature, new ~0.o1!)
          (write-fixture src-dir "svc.ss"
            '((export compute-answer)
              (def (compute-answer x)
                (let lp ((i 0) (acc x))
                  (if (fx= i 100) acc (lp (fx1+ i) (fx1+ acc)))))))
          (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir (path-expand "svc.ss" src-dir)]
                  directory: src-dir coprocess: void)
          ;; 3. Pass CAS MUST miss & execute live against new ~0.o1 (logging 132),
          ;;    while Layer 2 Expansion CAS MUST hit (expand=1h/0m)!
          (let-values (((st2 out2) (run-cli directory ["-v" "0" "svc-test.ss"] env: cas-env)))
            (check st2 => 0)
            (check (call-with-input-file out-log read-all-as-lines) => '("42" "132"))
            (check (rx-match? (compile-rx "pass=0h/1m expand=1h/0m") out2) => #t)))))

    (test-case "CAS invalidates transitive dependency behind filtered only-in (spec:) .ssi import"
      (call-with-temporary-directory "gxtest-cas-spec-"
        (lambda (directory)
          (def cas-dir (path-expand "cas-store" directory))
          (def lib-dir (path-expand "lib" directory))
          (def src-dir (path-expand "src" directory))
          (def out-log (path-expand "spec-vals.log" directory))
          (create-directory* lib-dir)
          (create-directory* src-dir)
          (write-file-string (path-expand "gerbil.pkg" src-dir) "(package: gxspec)\n")
          (write-fixture src-dir "provider.ss"
            '((export prov-val)
              (def (prov-val) 10)))
          (write-fixture src-dir "consumer.ss"
            '((import (only-in ./provider prov-val))
              (export cons-val)
              (def (cons-val) (fx+ (prov-val) 1))))
          (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir (path-expand "provider.ss" src-dir)]
                  directory: src-dir coprocess: void)
          (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir (path-expand "consumer.ss" src-dir)]
                  directory: src-dir
                  environment: (cons (string-append "GERBIL_LOADPATH=" lib-dir)
                                     (map (lambda (kv) (string-append (car kv) "=" (cdr kv)))
                                          (filter (lambda (kv) (not (equal? (car kv) "GERBIL_LOADPATH")))
                                                  (get-environment-variables))))
                  coprocess: void)
          ;; Confirm consumer.ssi actually emitted `(spec: (:gxspec/provider) ...)`
          (check (string-contains (read-file-string (path-expand "gxspec/consumer.ssi" lib-dir))
                                  "(spec: (:gxspec/provider)")
                 ? number?)
          (write-fixture directory "spec-test.ss"
            `((import :std/test :std/misc/ports :gxspec/consumer)
              (export spec-test)
              (def spec-test
                (test-suite "spec-closure"
                  (test-case "observes transitive provider"
                    (let (v (cons-val))
                      (call-with-output-file [path: ,out-log append: #t create: 'maybe]
                        (lambda (p) (display v p) (newline p)))
                      (check (> v 0) => #t)))))))
          (def cas-env ["GERBIL_CAS=1"
                        (string-append "GERBIL_CAS_DIR=" cas-dir)
                        (string-append "GERBIL_LOADPATH=" lib-dir)
                        "GERBIL_CAS_RECEIPT=1"])
          ;; 1. Cold run logs 11
          (let-values (((st1 _) (run-cli directory ["-v" "0" "spec-test.ss"] env: cas-env)))
            (check st1 => 0)
            (check (call-with-input-file out-log read-all-as-lines) => '("11")))
          ;; 2. Warm run hits pass CAS (does not re-log)
          (let-values (((st2 out2) (run-cli directory ["-v" "0" "spec-test.ss"] env: cas-env)))
            (check st2 => 0)
            (check (call-with-input-file out-log read-all-as-lines) => '("11"))
            (check (rx-match? (compile-rx "pass=1h/0m") out2) => #t))
          ;; 3. Edit ONLY provider.ss (consumer.ssi unchanged!) -> MUST miss pass CAS & log 21!
          (write-fixture src-dir "provider.ss"
            '((export prov-val)
              (def (prov-val) 20)))
          (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir (path-expand "provider.ss" src-dir)]
                  directory: src-dir coprocess: void)
          (let-values (((st3 out3) (run-cli directory ["-v" "0" "spec-test.ss"] env: cas-env)))
            (check st3 => 0)
            (check (call-with-input-file out-log read-all-as-lines) => '("11" "21"))
            (check (rx-match? (compile-rx "pass=0h/1m") out3) => #t)))))

    (test-case "CAS tracks local uncompiled relative helper and symlinked extra inputs"
      (call-with-temporary-directory "gxtest-cas-pkg-sym-"
        (lambda (directory)
          (def cas-dir  (path-expand "cas-store" directory))
          (def out-log  (path-expand "pkg-sym.log" directory))
          (def fix-real (path-expand "fixture-target.txt" directory))
          (def fix-link (path-expand "fixture-link.txt" directory))
          (write-file-string fix-real "alpha")
          (create-symbolic-link fix-real fix-link)
          (write-fixture directory "helper.ss"
            '((export helper-val)
              (def (helper-val) "h1")))
          (write-fixture directory "local-test.ss"
            `((import :std/test :std/misc/ports "./helper")
              (export local-test)
              (def local-test
                (test-suite "local-pkg-and-symlink"
                  (test-case "reads helper and symlinked fixture"
                    (let ((v (string-append (helper-val) ":" (read-file-string ,fix-link))))
                      (call-with-output-file [path: ,out-log append: #t create: 'maybe]
                        (lambda (p) (display v p) (newline p)))
                      (check (> (string-length v) 0) => #t)))))))
          (def cas-env ["GERBIL_CAS=1"
                        (string-append "GERBIL_CAS_DIR=" cas-dir)
                        (string-append "GERBIL_CAS_EXTRA_INPUTS=" fix-link)
                        "GERBIL_CAS_RECEIPT=1"])
          ;; 1. Cold run logs h1:alpha
          (let-values (((st1 _) (run-cli directory ["-v" "0" "local-test.ss"] env: cas-env)))
            (check st1 => 0)
            (check (call-with-input-file out-log read-all-as-lines) => '("h1:alpha")))
          ;; 2. Warm run hits pass CAS
          (let-values (((st2 out2) (run-cli directory ["-v" "0" "local-test.ss"] env: cas-env)))
            (check st2 => 0)
            (check (call-with-input-file out-log read-all-as-lines) => '("h1:alpha"))
            (check (rx-match? (compile-rx "pass=1h/0m") out2) => #t))
          ;; 3. Edit uncompiled local ./helper -> MUST miss pass CAS & log h2:alpha
          (write-fixture directory "helper.ss"
            '((export helper-val)
              (def (helper-val) "h2")))
          (let-values (((st3 out3) (run-cli directory ["-v" "0" "local-test.ss"] env: cas-env)))
            (check st3 => 0)
            (check (call-with-input-file out-log read-all-as-lines) => '("h1:alpha" "h2:alpha"))
            (check (rx-match? (compile-rx "pass=0h/1m") out3) => #t))
          ;; 4. Edit symlinked fixture target -> MUST miss pass CAS & log h2:beta
          (write-file-string fix-real "beta")
          (let-values (((st4 out4) (run-cli directory ["-v" "0" "local-test.ss"] env: cas-env)))
            (check st4 => 0)
            (check (call-with-input-file out-log read-all-as-lines) => '("h1:alpha" "h2:alpha" "h2:beta"))
            (check (rx-match? (compile-rx "pass=0h/1m") out4) => #t)))))

    (test-case "CAS isolates identical test basenames, rejects non-hermetic/torn Layer-2, and tracks for-syntax runtime"
      (call-with-temporary-directory "gxtest-cas-r13-"
        (lambda (directory)
          (def cas-dir (path-expand "cas-store" directory))
          (def sub1    (path-expand "sub1" directory))
          (def sub2    (path-expand "sub2" directory))
          (create-directory* sub1)
          (create-directory* sub2)
          (write-file-string (path-expand "gerbil.pkg" directory) "(package: duppkg)\n")
          (def dup-body
            '((import :std/test)
              (export dup-test)
              (def dup-test
                (test-suite "dup"
                  (test-case "ok" (check 1 => 1))))))
          (write-fixture sub1 "dup-test.ss" dup-body)
          (write-fixture sub2 "dup-test.ss" dup-body)
          (def nh-file (path-expand "nh-test.ss" directory))
          (write-fixture directory "nh-test.ss"
            '((import :std/test)
              (export nh-test)
              (def my-dir (this-source-directory))
              (def nh-test
                (test-suite "nh"
                  (test-case "dir" (check (string? my-dir) => #t))))))
          ;; 1. Isolated mode MUST NOT alias `[sub1/dup-test.ss]` onto `sub2/dup-test.ss`!
          (def cas-env ["GERBIL_CAS=1"
                        (string-append "GERBIL_CAS_DIR=" cas-dir)
                        "GERBIL_CAS_RECEIPT=1"])
          (let-values (((st1 out1) (run-cli directory ["--isolate" "-v" "3" "sub1/dup-test.ss"] env: cas-env)))
            (check st1 => 0)
            (check (rx-match? (compile-rx "\\[sub1/dup-test\\.ss\\]") out1) => #t))
          (let-values (((st2 out2) (run-cli directory ["--isolate" "-v" "3" "sub2/dup-test.ss"] env: cas-env)))
            (check st2 => 0)
            (check (rx-match? (compile-rx "\\[sub2/dup-test\\.ss\\]") out2) => #t)
            (check (rx-match? (compile-rx "\\[sub1/dup-test\\.ss\\]") out2) => #f))
          ;; 2. Direct API checks: distinct Layer-2 expand keys for sub1 vs sub2,
          ;;    non-hermetic `(this-source-directory)` rejected from Layer-2 expand CAS,
          ;;    and `cas-gxtest-publish-expand!` rejects torn `pre-key != post-key`!
          (let* ((store (open-cas-store cas-dir))
                 (ctx   (make-gxtest-cas-context store))
                 (k-s1  (cas-gxtest-expand-key ctx (path-expand "dup-test.ss" sub1)))
                 (k-s2  (cas-gxtest-expand-key ctx (path-expand "dup-test.ss" sub2)))
                 (k-nh  (cas-gxtest-expand-key ctx nh-file)))
            (check (string? k-s1) => #t)
            (check (string? k-s2) => #t)
            (check (not (string=? k-s1 k-s2)) => #t)
            (check k-nh => #f)
            (check (cas-gxtest-publish-expand! ctx k-s1 k-s2 (path-expand "dup-test.ss" sub1)
                                               '(begin) #f #f '())
                   => #f))
          ;; 3. Layer 2 Expansion CAS tracks `(for-syntax :ptgx/helper)` runtime `.o1`:
          ;;    mutating `helper.ss` runtime body (same `.ssi`) MUST invalidate expand key!
          (def src-dir (path-expand "pt-src" directory))
          (def lib-dir (path-expand "pt-lib" directory))
          (create-directory* src-dir)
          (create-directory* lib-dir)
          (write-file-string (path-expand "gerbil.pkg" src-dir) "(package: ptgx)\n")
          (write-fixture src-dir "helper.ss"
            '((export get-num)
              (def (get-num) 10)))
          (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir (path-expand "helper.ss" src-dir)]
                  directory: src-dir coprocess: void)
          (def fs-test (path-expand "fs-test.ss" directory))
          (write-fixture directory "fs-test.ss"
            '((import :std/test (for-syntax :ptgx/helper))
              (export fs-test)
              (defsyntax (emit-num stx) (datum->syntax stx (get-num)))
              (def fs-test
                (test-suite "fs"
                  (test-case "num" (check (emit-num) => 10))))))
          (let ((saved-lp (load-path)))
            (unwind-protect
              (begin
                (add-load-path! lib-dir)
                (let* ((store (open-cas-store cas-dir))
                       (ctx1  (make-gxtest-cas-context store))
                       (ek1   (cas-gxtest-expand-key ctx1 fs-test)))
                  (check (string? ek1) => #t)
                  (write-fixture src-dir "helper.ss"
                    '((export get-num)
                      (def (get-num) 99)))
                  (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir (path-expand "helper.ss" src-dir)]
                          directory: src-dir coprocess: void)
                  (let* ((ctx2 (make-gxtest-cas-context store))
                         (ek2  (cas-gxtest-expand-key ctx2 fs-test)))
                    (check (string? ek2) => #t)
                    (check (not (string=? ek1 ek2)) => #t))))
              (set-load-path! saved-lp))))))

    (test-case "CAS runtime native library digestion enforces first-match linker precedence"
      (call-with-temporary-directory "gxtest-cas-r14-dynlib-"
        (lambda (directory)
          (def cas-dir (path-expand "cas-store" directory))
          (def dirA    (path-expand "libA" directory))
          (def dirB    (path-expand "libB" directory))
          (def ext     (cond-expand (darwin ".dylib") (else ".so")))
          (def env-var (cond-expand (darwin "DYLD_FALLBACK_LIBRARY_PATH") (else "LD_LIBRARY_PATH")))
          (def libA    (path-expand (string-append "libmockact" ext) dirA))
          (def libB    (path-expand (string-append "libmockact" ext) dirB))
          (def tf      (path-expand "prec-test.ss" directory))
          (create-directory* dirA)
          (create-directory* dirB)
          (write-file-string libA "native-v1")
          (write-file-string libB "native-v2")
          (write-fixture directory "prec-test.ss"
            '((import :std/test)
              (export prec-test)
              (def prec-test
                (test-suite "prec"
                  (test-case "ok" (check 1 => 1))))))
          (let ((saved-env (getenv env-var #f)))
            (unwind-protect
              (begin
                (setenv env-var (string-append dirA ":" dirB))
                (let* ((store (open-cas-store cas-dir))
                       (k1    (cas-gxtest-pass-key (make-gxtest-cas-context store) tf)))
                  (check (string? k1) => #t)
                  ;; Mutate ONLY shadowed `dirB/libmockact` -> pass key MUST stay identical!
                  (write-file-string libB "native-v3-shadowed")
                  (let (k2 (cas-gxtest-pass-key (make-gxtest-cas-context store) tf))
                    (check k2 => k1))
                  ;; Swap contents (`dirA` -> v2, `dirB` -> v1) with IDENTICAL env string ->
                  ;; pass key MUST change (zero precedence aliasing)!
                  (write-file-string libA "native-v2")
                  (write-file-string libB "native-v1")
                  (let (k3 (cas-gxtest-pass-key (make-gxtest-cas-context store) tf))
                    (check (string? k3) => #t)
                    (check (not (string=? k3 k1)) => #t))))
              (if saved-env
                (setenv env-var saved-env)
                (setenv env-var)))))))

    (test-case "CAS serial multi-file gxtest refreshes memoized external inputs after uncached mutation"
      (call-with-temporary-directory "gxtest-cas-serial-refresh-"
        (lambda (directory)
          (def cas-dir  (path-expand "cas-store" directory))
          (def shared-f (path-expand "shared-state.txt" directory))
          (def seen-log (path-expand "seen.log" directory))
          (write-file-string shared-f "state-v1")
          ;; Test 1 mutates shared-state.txt from state-v1 -> state-v2
          (write-fixture directory "a-mutator-test.ss"
            `((import :std/test :std/misc/ports)
              (export a-mutator-test)
              (def a-mutator-test
                (test-suite "mutator"
                  (test-case "mutates shared input"
                    (call-with-output-file ,shared-f
                      (lambda (p) (display "state-v2" p)))
                    (check #t => #t))))))
          ;; Test 2 reads shared-state.txt and logs what it observed
          (write-fixture directory "b-reader-test.ss"
            `((import :std/test :std/misc/ports)
              (export b-reader-test)
              (def b-reader-test
                (test-suite "reader"
                  (test-case "observes current shared input"
                    (let (v (read-file-string ,shared-f))
                      (call-with-output-file [path: ,seen-log append: #t create: 'maybe]
                        (lambda (p) (display v p) (newline p)))
                      (check (string? v) => #t)))))))
          (def cas-env ["GERBIL_CAS=1"
                        (string-append "GERBIL_CAS_DIR=" cas-dir)
                        (string-append "GERBIL_CAS_EXTRA_INPUTS=" shared-f)])
          ;; First populate a pass receipt for b-reader-test.ss under state-v1
          (let-values (((st0 _out0) (run-cli directory ["-v" "0" "b-reader-test.ss"] env: cas-env)))
            (check st0 => 0)
            (check (call-with-input-file seen-log read-all-as-lines) => '("state-v1")))
          ;; Now run BOTH a-mutator-test.ss and b-reader-test.ss in a single serial invocation.
          ;; a-mutator-test.ss changes shared-state.txt to state-v2; b-reader-test.ss MUST NOT
          ;; reuse stale pre-run memoized state-v1 digest and hit the stale state-v1 pass receipt!
          (let-values (((st1 _out1) (run-cli directory ["-v" "0" "a-mutator-test.ss" "b-reader-test.ss"] env: cas-env)))
            (check st1 => 0)
            (check (call-with-input-file seen-log read-all-as-lines) => '("state-v1" "state-v2")))
          ;; Darwin DYLD_LIBRARY_PATH must take precedence over DYLD_FALLBACK_LIBRARY_PATH
          (cond-expand
            (darwin
             (let ((dir-pri (path-expand "dyld-pri" directory))
                   (dir-fb  (path-expand "dyld-fb" directory))
                   (saved-p (getenv "DYLD_LIBRARY_PATH" #f))
                   (saved-f (getenv "DYLD_FALLBACK_LIBRARY_PATH" #f)))
               (create-directory* dir-pri)
               (create-directory* dir-fb)
               (write-file-string (path-expand "libprio.dylib" dir-pri) "pri-v1")
               (write-file-string (path-expand "libprio.dylib" dir-fb) "fb-v1")
               (unwind-protect
                 (begin
                   (setenv "DYLD_LIBRARY_PATH" dir-pri)
                   (setenv "DYLD_FALLBACK_LIBRARY_PATH" dir-fb)
                   (let* ((store (open-cas-store cas-dir))
                          (tf    (path-expand "b-reader-test.ss" directory))
                          (k1    (cas-gxtest-pass-key (make-gxtest-cas-context store) tf)))
                     (check (string? k1) => #t)
                     ;; Mutating fallback-shadowed lib must NOT change pass key
                     (write-file-string (path-expand "libprio.dylib" dir-fb) "fb-v2-shadowed")
                     (check (cas-gxtest-pass-key (make-gxtest-cas-context store) tf) => k1)
                     ;; Mutating primary DYLD_LIBRARY_PATH lib MUST invalidate pass key
                     (write-file-string (path-expand "libprio.dylib" dir-pri) "pri-v2-active")
                     (let (k2 (cas-gxtest-pass-key (make-gxtest-cas-context store) tf))
                       (check (string? k2) => #t)
                       (check (not (string=? k2 k1)) => #t))))
                 (if saved-p (setenv "DYLD_LIBRARY_PATH" saved-p) (setenv "DYLD_LIBRARY_PATH"))
                 (if saved-f (setenv "DYLD_FALLBACK_LIBRARY_PATH" saved-f) (setenv "DYLD_FALLBACK_LIBRARY_PATH")))))
            (else (void)))))

    (test-case "CAS gxtest expand key tracks (spec: ...) positive-phase runtime & empty extra-input dir"
      (call-with-temporary-directory "gxtest-cas-r16-spec-"
        (lambda (directory)
          (def cas-dir (path-expand "cas-store" directory))
          (def src-dir (path-expand "src" directory))
          (def lib-dir (path-expand "lib" directory))
          (def extra-d (path-expand "extra-dir" directory))
          (create-directory* src-dir)
          (create-directory* lib-dir)
          (write-file-string (path-expand "gerbil.pkg" src-dir) "(package: specgx)\n")
          (write-fixture src-dir "helper.ss"
            '((export get-tag)
              (def (get-tag) 'v1)))
          (write-fixture src-dir "mac.ss"
            '((import (for-syntax (only-in :specgx/helper get-tag)))
              (export emit-tag)
              (defsyntax (emit-tag stx)
                (datum->syntax stx `(quote ,(get-tag))))))
          (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir (path-expand "helper.ss" src-dir)]
                  directory: src-dir coprocess: void)
          (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir "-L" lib-dir (path-expand "mac.ss" src-dir)]
                  directory: src-dir coprocess: void)
          (def tf (path-expand "spec-test.ss" directory))
          (write-fixture directory "spec-test.ss"
            '((import :std/test :specgx/mac)
              (export spec-test)
              (def spec-test
                (test-suite "spec"
                  (test-case "tag" (check (emit-tag) => 'v1))))))
          (let ((saved-lp (load-path))
                (saved-ex (getenv "GERBIL_CAS_EXTRA_INPUTS" #f)))
            (unwind-protect
              (begin
                (add-load-path! lib-dir)
                (let* ((store (open-cas-store cas-dir))
                       (ek1   (cas-gxtest-expand-key (make-gxtest-cas-context store) tf)))
                  (check (string? ek1) => #t)
                  ;; Change ONLY helper.ss runtime body (keeping .ssi interface identical)
                  (write-fixture src-dir "helper.ss"
                    '((export get-tag)
                      (def (get-tag) 'v2)))
                  (invoke (path-expand "~~bin/gxc") ["-O" "-d" lib-dir (path-expand "helper.ss" src-dir)]
                          directory: src-dir coprocess: void)
                  (let (ek2 (cas-gxtest-expand-key (make-gxtest-cas-context store) tf))
                    (check (string? ek2) => #t)
                    (check (not (string=? ek1 ek2)) => #t))
                  ;; Empty vs missing directory in GERBIL_CAS_EXTRA_INPUTS MUST produce distinct pass keys
                  (setenv "GERBIL_CAS_EXTRA_INPUTS" extra-d)
                  (let (pk-miss (cas-gxtest-pass-key (make-gxtest-cas-context store) tf))
                    (create-directory* extra-d)
                    (let (pk-empty (cas-gxtest-pass-key (make-gxtest-cas-context store) tf))
                      (check (string? pk-miss) => #t)
                      (check (string? pk-empty) => #t)
                      (check (not (string=? pk-miss pk-empty)) => #t)))))
              (set-load-path! saved-lp)
              (if saved-ex
                (setenv "GERBIL_CAS_EXTRA_INPUTS" saved-ex)
                (setenv "GERBIL_CAS_EXTRA_INPUTS"))))))

      (test-case "gxtest --isolate refreshes CAS memo context after uncached test mutates extra inputs"
        (call-with-temporary-directory "gxtest-cas-isolate-refresh-"
          (lambda (directory)
            (def cas-dir   (path-expand "cas" directory))
            (def stamp-f   (path-expand "shared-state.txt" directory))
            (def marker-f  (path-expand "b-ran.txt" directory))
            (write-fixture directory "gerbil.pkg" '(package: iso-refresh))
            (call-with-output-file stamp-f (lambda (p) (display "v1" p)))
            ;; a-test mutates `shared-state.txt` when run uncached
            (write-fixture directory "a-test.ss"
              `((import :std/test)
                (export a-test)
                (def a-test
                  (test-suite "a"
                    (test-case "mutate"
                      (call-with-output-file ,stamp-f (lambda (p) (display "v2" p)))
                      (check #t => #t))))))
            ;; b-test records a marker and checks current `shared-state.txt`
            (write-fixture directory "b-test.ss"
              `((import :std/test :std/misc/ports)
                (export b-test)
                (def b-test
                  (test-suite "b"
                    (test-case "observe"
                      (call-with-output-file ,marker-f (lambda (p) (display (read-file-string ,stamp-f) p)))
                      (check #t => #t))))))
            (let ((test-env [(string-append "GERBIL_CAS_DIR=" cas-dir)
                             "GERBIL_CAS=on"
                             (string-append "GERBIL_CAS_EXTRA_INPUTS=" stamp-f)]))
              ;; Warm cache for b-test under stamp="v1"
              (let-values (((status _out) (run-cli directory '("--isolate" "b-test.ss") env: test-env)))
                (check status => 0)
                (check (read-file-string marker-f) => "v1"))
              (delete-file marker-f)
              ;; Run `--isolate a-test.ss b-test.ss`: a-test misses & mutates stamp to "v2";
              ;; b-test MUST refresh its CAS context and re-run seeing "v2" (never replay "v1"!).
              (let-values (((status _out) (run-cli directory '("--isolate" "a-test.ss" "b-test.ss") env: test-env)))
                (check status => 0)
                (check (file-exists? marker-f) => #t)
                (check (read-file-string marker-f) => "v2"))))))

      (test-case "gxtest CAS invalidates on foreign .o1/.o2 siblings and live stdlib module edits"
        (call-with-temporary-directory "gxtest-cas-foreign-stdlib-"
          (lambda (directory)
            (def cas-dir  (path-expand "cas" directory))
            (def fake-lib (path-expand "lib" directory))
            (def std-dir  (path-expand "std" fake-lib))
            (def mod-ssi  (path-expand "patch.ssi" std-dir))
            (def mod-o1   (path-expand "patch.o1" std-dir))
            (def mod-o2   (path-expand "patch~0.o2" std-dir))
            (def tf       (path-expand "foreign-test.ss" directory))
            (def saved-lp (load-path))
            (for-each create-directory* [cas-dir std-dir])
            (write-fixture directory "gerbil.pkg" '(package: foreign-cas))
            (call-with-output-file mod-ssi
              (lambda (p) (display "prelude: :gerbil/base\n(%#begin)\n" p)))
            (call-with-output-file mod-o1 (lambda (p) (display "foreign-o1-v1" p)))
            (call-with-output-file mod-o2 (lambda (p) (display "shadow-o2-v1" p)))
            (write-fixture directory "foreign-test.ss"
              '((import :std/test :std/patch)
                (export foreign-test)
                (def foreign-test (test-suite "f" (test-case "ok" (check #t => #t))))))
            (unwind-protect
              (begin
                (set-load-path! (cons fake-lib saved-lp))
                (let* ((store (open-cas-store cas-dir))
                       (base  (make-gxtest-cas-context store))
                       ;; Construct a context whose `stdlib-prefix` points at `fake-lib/` to prove
                       ;; `:std/*` modules inside `stdlib-prefix` are live-hashed (never skipped).
                       (make-ctx
                        (lambda ()
                          (using (b base :- GxtestCasContext)
                            (GxtestCasContext
                             b.store b.tc b.tc-epoch
                             (string-append (path-normalize fake-lib) "/")
                             (cons (path-normalize fake-lib) b.search-dirs)
                             b.ext-lib-digs b.extra-in-digs
                             (make-mutex 'cas-gxtest-test)
                             (make-hash-table) (make-hash-table) (make-hash-table)))))
                       (k1 (cas-gxtest-pass-key (make-ctx) tf)))
                  (check (string? k1) => #t)
                  ;; Mutating foreign `patch.o1` (without `~`) MUST change pass key!
                  (call-with-output-file mod-o1 (lambda (p) (display "foreign-o1-v2" p)))
                  (let (k2 (cas-gxtest-pass-key (make-ctx) tf))
                    (check (string? k2) => #t)
                    (check (not (string=? k1 k2)) => #t)
                    ;; Mutating `patch~0.o2` shadow MUST also change pass key!
                    (call-with-output-file mod-o2 (lambda (p) (display "shadow-o2-v2" p)))
                    (let (k3 (cas-gxtest-pass-key (make-ctx) tf))
                      (check (string? k3) => #t)
                      (check (not (string=? k2 k3)) => #t)))))
              (set-load-path! saved-lp)))))

      (test-case "nested gxtest under --parallel keeps Layer-1 CAS without any child env variable"
        (call-with-temporary-directory "gxtest-cas-nested-parallel-"
          (lambda (directory)
            (def cas-dir (path-expand "cas" directory))
            (def run-log (path-expand "nested-runs.log" directory))
            (write-fixture directory "inner-test.ss"
              `((import :std/test :std/misc/ports)
                (export inner-test)
                (def inner-test
                  (test-suite "inner"
                    (test-case "records run"
                      (call-with-output-file [path: ,run-log append: #t create: 'maybe]
                        (lambda (p) (display "ran" p) (newline p)))
                      (check (+ 1 2) => 3))))))
            (write-fixture directory "outer-test.ss"
              `((import :std/test :std/misc/ports :std/misc/process :std/text/rx)
                (export outer-test)
                (def outer-test
                  (test-suite "outer"
                    (test-case "nested gxtest hits Layer-1 pass CAS"
                      (let* ((env (append ["GERBIL_CAS=1"
                                           ,(string-append "GERBIL_CAS_DIR=" cas-dir)
                                           "GERBIL_CAS_RECEIPT=1"]
                                          (map (lambda (e) (string-append (car e) "=" (cdr e)))
                                               (filter (lambda (e)
                                                         (not (member (car e)
                                                                      '("GERBIL_CAS" "GERBIL_CAS_DIR" "GERBIL_CAS_RECEIPT"))))
                                                       (get-environment-variables)))))
                             (run-inner
                              (lambda ()
                                (invoke (path-expand "~~bin/gxi")
                                        ["-e" ,(object->string `(import ,tool-source))
                                         "-e" "(main \"-v\" \"0\" \"inner-test.ss\")"]
                                        directory: ,directory
                                        environment: env
                                        coprocess: read-all-as-string
                                        stdout-redirection: #t stderr-redirection: #t))))
                        (run-inner)
                        (let (out2 (run-inner))
                          (check (rx-match? (compile-rx "pass=1h/0m") out2) => #t)
                          (check (length (call-with-input-file ,run-log read-all-as-lines)) => 1))))))))
            (let-values (((st _out) (run-cli directory ["--parallel" "2" "-v" "0" "outer-test.ss"]
                                             env: ["GERBIL_CAS=1"
                                                   (string-append "GERBIL_CAS_DIR=" cas-dir)])))
              (check st => 0)))))))))
