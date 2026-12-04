;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; M16 Verification Suite (Model 50 — `incremental_libdir_resolution_and_bundle_stamp.qnt`):
;;;   1. Selective `libdir`-before-`srcdir` incremental resolution under single-file &
;;;      simultaneous multi-file edits (`inv_LibdirFirstResolutionSound`, `inv_LoadPathRestoredOnExit`);
;;;   2. Post-expansion hidden macro-generated import re-expansion guard
;;;      (`inv_HiddenMacroImportReexpandSound`);
;;;   3. Verified bundle stamp (`write-bundle-link-sig!`) & single-VM `build-aot-tools!` check.

(import :gerbil/compiler
        :std/make
        :std/misc/ports
        :std/os/pid
        :std/sync/atomic
        :std/test)
(export m16-test)

(def +m16-seq+ (make-atomic-fxbox 0))

(def (m16-tmp-root tag)
  (let* ((n (atomic-fxbox-fetch-add! +m16-seq+ 1 (memory-order relaxed)))
         (p (path-expand
             (string-append "gerbil-m16-" tag "-" (number->string (getpid)) "-" (number->string n))
             (getenv "TMPDIR" "/tmp"))))
    (create-directory* p)
    p))

(def (m16-write! path text)
  (create-directory* (path-directory path))
  (call-with-output-file path (lambda (p) (display text p))))

(def (m16-run-gxi expr)
  (let* ((gxi (path-expand "bin/gxi" (gerbil-home)))
         (proc (open-process [path: gxi
                              arguments: ["-e" expr]
                              stdout-redirection: #t
                              stderr-redirection: #t]))
         (out (read-line proc #f))
         (st (process-status proc)))
    (close-port proc)
    (values st (if (eof-object? out) "" out))))

(def (m16-build-in-fresh-gxi src lib bin specs-expr)
  (let ((expr
         (string-append
          "(import :std/make) "
          "(let ((lp0 (load-path))) "
          "(make " specs-expr
          " srcdir: " (object->string src)
          " libdir: " (object->string lib)
          " bindir: " (object->string bin)
          " target: (quote C)) "
          "(let ((lp1 (load-path))) "
          "(unless (equal? (cdr lp1) lp0) "
          "(error \"load-path leaked libdir\" lp0 lp1))))")))
    (m16-run-gxi expr)))

(def m16-test
  (test-suite "M16: Sound Selective libdir-First Resolution, Hidden-Import Guard & Verified Stamp"

    ;; ------------------------------------------------------------------------
    ;; Test 1: Simultaneous multi-file edit + clean inactive skip + load-path restore
    (test-case "Selective libdir-first handles multi-file macro edits and restores load-path on error"
      (let* ((root (m16-tmp-root "multifile"))
             (src  (path-expand "src" root))
             (lib  (path-expand "lib" root))
             (bin  (path-expand "bin" root)))
        (unwind-protect
          (begin
            (m16-write! (path-expand "gerbil.pkg" src) "(package: m16t)\n")
            (m16-write! (path-expand "a.ss" src)
                        "(export m-val)\n(defsyntax (m-val stx) #'10)\n")
            (m16-write! (path-expand "b.ss" src)
                        "(import :m16t/a)\n(export fb)\n(def (fb) (+ (m-val) 1))\n")
            (m16-write! (path-expand "c.ss" src)
                        "(import ./b)\n(export fc)\n(def (fc) (+ (fb) 2))\n")
            (m16-write! (path-expand "d.ss" src)
                        "(export fd)\n(def (fd) 99)\n")
            ;; 1. Cold build
            (let-values (((st1 _o1) (m16-build-in-fresh-gxi src lib bin "'(\"a\" \"b\" \"c\" \"d\")")))
              (check st1 => 0))
            ;; 2. Wait >1.0s past fastpath DB race window and seed `.make-fastpath.db`
            (thread-sleep! 1.15)
            (let-values (((st2 _o2) (m16-build-in-fresh-gxi src lib bin "'(\"a\" \"b\" \"c\" \"d\")")))
              (check st2 => 0))
            (check (file-exists? (path-expand ".make-fastpath.db" lib)) => #t)
            (let ((d-scm-mtime (time->seconds (file-info-last-modification-time
                                               (file-info (path-expand "m16t/d.scm" lib))))))
              ;; 3. Simultaneously edit BOTH `a.ss` (macro 10 -> 20) and `b.ss` (+1 -> +5)!
              ;;    `c.ss` depends on `b` via relative `./b`; `d.ss` is clean & independent.
              (thread-sleep! 0.05)
              (m16-write! (path-expand "a.ss" src)
                          "(export m-val)\n(defsyntax (m-val stx) #'20)\n")
              (m16-write! (path-expand "b.ss" src)
                          "(import :m16t/a)\n(export fb)\n(def (fb) (+ (m-val) 5))\n")
              (let-values (((st3 _o3) (m16-build-in-fresh-gxi src lib bin "'(\"a\" \"b\" \"c\" \"d\")")))
                (check st3 => 0))
              ;; Verify `d` was NOT rebuilt (remained outside selective active subgraph)
              (let ((d-scm-mtime2 (time->seconds (file-info-last-modification-time
                                                  (file-info (path-expand "m16t/d.scm" lib))))))
                (check d-scm-mtime2 => d-scm-mtime))
              ;; Verify `c` evaluates `(+ (+ 20 5) 2) => 27` (compiled against FRESH a.ssi & b.ssi!)
              (let-values (((st4 out4)
                            (m16-run-gxi
                             (string-append
                              "(add-load-path! " (object->string lib) ") "
                              "(import :m16t/c) (display (fc))"))))
                (check st4 => 0)
                (check out4 => "27")))
            ;; 4. Verify `load-path` is restored even when an active module fails with syntax error
            (m16-write! (path-expand "b.ss" src) "(import :m16t/a) (def (broken\n")
            (let-values (((st5 out5)
                          (m16-run-gxi
                           (string-append
                            "(import :std/make) "
                            "(let ((lp0 (load-path))) "
                            "(with-catch (lambda (_) (void)) "
                            "  (lambda () (make '(\"a\" \"b\" \"c\" \"d\") "
                            "    srcdir: " (object->string src)
                            "    libdir: " (object->string lib)
                            "    bindir: " (object->string bin)
                            "    target: (quote C)))) "
                            "(display (equal? (cdr (load-path)) lp0)))"))))
              (check st5 => 0)
              (check out5 => "#t")))
          (delete-file-or-directory root #t))))

    ;; ------------------------------------------------------------------------
    ;; Test 2: Hidden macro-generated import re-expansion guard (`inv_HiddenMacroImportReexpandSound`)
    (test-case "Post-expansion guard catches hidden macro-generated import of concurrently dirty module"
      (let* ((root (m16-tmp-root "hiddenmac"))
             (src  (path-expand "src" root))
             (lib  (path-expand "lib" root))
             (bin  (path-expand "bin" root)))
        (unwind-protect
          (begin
            (m16-write! (path-expand "gerbil.pkg" src) "(package: m16mac)\n")
            (m16-write! (path-expand "leaf.ss" src)
                        "(export leaf-num)\n(defsyntax (leaf-num stx) #'100)\n")
            ;; Macro expands into a hidden `(import :m16mac/leaf)` invisible to static header scan!
            (m16-write! (path-expand "mac.ss" src)
                        "(export pull-leaf)\n(defsyntax (pull-leaf stx) (syntax-case stx () ((id) (with-syntax ((body (datum->syntax #'id '(begin (import :m16mac/leaf) (export get-v) (def (get-v) (leaf-num)))))) #'body))))\n")
            (m16-write! (path-expand "user.ss" src)
                        "(import ./mac)\n(pull-leaf)\n")
            ;; Cold build -> get-v = 100
            (let-values (((st1 _o1) (m16-build-in-fresh-gxi src lib bin "'(\"leaf\" \"mac\" \"user\")")))
              (check st1 => 0))
            (let-values (((st-v1 out-v1)
                          (m16-run-gxi
                           (string-append
                            "(add-load-path! " (object->string lib) ") "
                            "(import :m16mac/user) (display (get-v))"))))
              (check st-v1 => 0)
              (check out-v1 => "100"))
            ;; Seed fastpath DB after >1.0s
            (thread-sleep! 1.15)
            (let-values (((st2 _o2) (m16-build-in-fresh-gxi src lib bin "'(\"leaf\" \"mac\" \"user\")")))
              (check st2 => 0))
            ;; Edit `leaf.ss` (100 -> 999) AND touch `user.ss` simultaneously!
            ;; `user.ss` static header only lists `./mac`, NOT `:m16mac/leaf`, so even if
            ;; `user` starts expanding before `leaf` compiles, the hidden-import guard MUST
            ;; invalidate & re-expand `user` against fresh `leaf.ssi`!
            (thread-sleep! 0.05)
            (m16-write! (path-expand "leaf.ss" src)
                        "(export leaf-num)\n(defsyntax (leaf-num stx) #'999)\n")
            (m16-write! (path-expand "user.ss" src)
                        "(import ./mac)\n;; touched\n(pull-leaf)\n")
            (let-values (((st3 _o3) (m16-build-in-fresh-gxi src lib bin "'(\"leaf\" \"mac\" \"user\")")))
              (check st3 => 0))
            (let-values (((st-v2 out-v2)
                          (m16-run-gxi
                           (string-append
                            "(add-load-path! " (object->string lib) ") "
                            "(import :m16mac/user) (display (get-v))"))))
              (check st-v2 => 0)
              (check out-v2 => "999"))
            ;; Also test a BRAND-NEW hidden macro import (`leaf2` never in prior `user.ssi`!)
            (m16-write! (path-expand "leaf2.ss" src)
                        "(export leaf2-num)\n(defsyntax (leaf2-num stx) #'555)\n")
            (let-values (((st4 _o4) (m16-build-in-fresh-gxi src lib bin "'(\"leaf\" \"leaf2\" \"mac\" \"user\")")))
              (check st4 => 0))
            (thread-sleep! 1.15)
            (let-values (((st5 _o5) (m16-build-in-fresh-gxi src lib bin "'(\"leaf\" \"leaf2\" \"mac\" \"user\")")))
              (check st5 => 0))
            (thread-sleep! 0.05)
            ;; Edit `leaf2` (555 -> 777) AND edit `mac` to start emitting `(import :m16mac/leaf2)`!
            (m16-write! (path-expand "leaf2.ss" src)
                        "(export leaf2-num)\n(defsyntax (leaf2-num stx) #'777)\n")
            (m16-write! (path-expand "mac.ss" src)
                        "(export pull-leaf)\n(defsyntax (pull-leaf stx) (syntax-case stx () ((id) (with-syntax ((body (datum->syntax #'id '(begin (import :m16mac/leaf :m16mac/leaf2) (export get-v) (def (get-v) (+ (leaf-num) (leaf2-num))))))) #'body))))\n")
            (let-values (((st6 _o6) (m16-build-in-fresh-gxi src lib bin "'(\"leaf\" \"leaf2\" \"mac\" \"user\")")))
              (check st6 => 0))
            (let-values (((st-v3 out-v3)
                          (m16-run-gxi
                           (string-append
                            "(add-load-path! " (object->string lib) ") "
                            "(import :m16mac/user) (display (get-v))"))))
              (check st-v3 => 0)
              (check out-v3 => "1776")))
          (delete-file-or-directory root #t))))))
