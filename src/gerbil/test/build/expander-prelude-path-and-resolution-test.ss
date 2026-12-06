;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Domain verification for prelude registry ownership & export-ordered
;;; `prelude-context-import` fidelity, wait-free stat-validated canonical path
;;; normalization (`__path-normalize-fast`), and fused expander binding resolution.

(import :std/test
        :std/sync/nursery
        :gerbil/expander)
(export expander-prelude-path-and-resolution-test)

(def (with-temp-dir prefix proc)
  (let* ((base (string-append "/tmp/gerbil-" prefix "-"
                              (number->string (##os-getpid)) "-"
                              (number->string (inexact->exact (floor (* 1000000 (time->seconds (current-time))))))))
         (dir  (begin (create-directory* base) (path-normalize base))))
    (try
      (proc dir)
      (finally
        (with-catch void (lambda () (delete-file-or-directory dir #t)))))))

(def (write-text! path txt)
  (create-directory* (path-directory path))
  (call-with-output-file [path: path truncate: #t]
    (lambda (p) (display txt p))))

(def expander-prelude-path-and-resolution-test
  (test-suite "expander-prelude-path-and-resolution"

    (test-case "prelude registry ownership and export-ordered prelude-context-import fidelity"
      (let* ((core-ctx (gx#import-module ':gerbil/core #f #f))
             (core-pre (gx#current-expander-module-prelude))
             (reg-pre  (hash-get gx#__module-registry core-ctx)))
        ;; :gerbil/core prelude MUST be registered in __module-registry
        (check (eq? reg-pre core-pre) => #t)
        ;; core-module->prelude-context must deduplicate the registered :gerbil/core prelude
        (check (eq? (gx#core-module->prelude-context core-ctx) core-pre) => #t)
        ;; Direct (make-prelude-context base) MUST preserve exact export-ordered module-imports
        ;; while keeping direct table lazy (<= 2 entries)
        (let* ((base-ctx (gx#import-module ':gerbil/base #f #f))
               (pre      (gx#make-prelude-context base-ctx))
               (imps     (gx#prelude-context-import pre))
               (exps     (gx#module-context-export base-ctx)))
          (check (= (length imps) (length exps)) => #t)
          (check (andmap (lambda (mi ex)
                           (and (gx#module-import? mi)
                                (eq? (gx#module-import-source mi) ex)
                                (eq? (gx#module-export-context ex) base-ctx)))
                         imps exps)
                 => #t)
          (check (<= (hash-length (gx#expander-context-table pre)) 2) => #t))))

    (test-case "fused core-context-resolve-at empty skip, lazy-only shortcut, direct shadow, and SMP"
      (let* ((base-ctx (gx#import-module ':gerbil/base #f #f))
             (pre      (gx#make-prelude-context base-ctx))
             (empty1   (gx#make-local-context pre))
             (empty2   (gx#make-local-context empty1))
             (p1       (gx#core-context-shift pre 1)))
        ;; Empty local frames skip cleanly to lazy prelude binding (count == 1 shortcut)
        (let ((b0 (gx#core-context-resolve-at empty2 0 'car))
              (b1 (gx#core-context-resolve-at empty2 1 'syntax-case)))
          (check (and (gx#import-binding? b0) (gx#import-binding-weak? b0)) => #t)
          (check (and (gx#import-binding? b1) (gx#import-binding-weak? b1)) => #t))
        ;; Concurrent 8-thread SMP resolution across phi=0 and phi=1 preserves zero mutation
        (let ((ok? #t)
              (mx  (make-mutex))
              (len0 (hash-length (gx#expander-context-table pre)))
              (len1 (hash-length (gx#expander-context-table p1))))
          (with-nursery
           (lambda (nur)
             (let lp ((t 0))
               (when (< t 8)
                 (nursery-spawn nur
                   (lambda ()
                     (let iter ((i 0))
                       (when (< i 200)
                         (let ((a (gx#core-context-resolve-at empty2 0 'car))
                               (b (gx#core-context-resolve-at empty2 1 'syntax-case))
                               (c (gx#core-context-resolve-at empty2 0 'nonexistent-xyz-sym)))
                           (unless (and (gx#import-binding? a) (gx#import-binding-weak? a)
                                        (gx#import-binding? b) (gx#import-binding-weak? b)
                                        (not c))
                             (with-lock mx (lambda () (set! ok? #f)))))
                         (iter (+ i 1))))))
                 (lp (+ t 1))))))
          (check ok? => #t)
          (check (hash-length (gx#expander-context-table pre)) => len0)
          (check (hash-length (gx#expander-context-table p1)) => len1))
        ;; Direct shadow added to prelude-context (count 1 -> 2) MUST override weak lazy export
        (let ((shadow (gx#make-runtime-binding 'shadow-car 'shadow-car 0)))
          (gx#core-context-put! pre 'car shadow)
          (check (eq? (gx#core-context-resolve-at empty2 0 'car) shadow) => #t))))

    (test-case "wait-free stat-validated __path-normalize-fast adversarial soundness & SMP"
      (with-temp-dir "norm-path-fast"
        (lambda (root)
          (let* ((d1      (path-expand "d1" root))
                 (d2      (path-expand "d2" root))
                 (hidden  (path-expand ".hidden" root))
                 (f1      (path-expand "a.ss" d1))
                 (f2      (path-expand "a.ss" d2))
                 (fhid    (path-expand "h.ss" hidden))
                 (leaf-ln (path-expand "leaf.ss" root))
                 (dir-ln  (path-expand "dirlink" root)))
            (write-text! f1 "(export #t) (def x 1)\n")
            (write-text! f2 "(export #t) (def x 2)\n")
            (write-text! fhid "(export #t) (def h 3)\n")
            ;; 1. Exact parity on clean, /./, //, trailing /, .hidden, /.., trailing /.
            (for-each
              (lambda (p)
                (check (__path-normalize-fast p) => (path-normalize p)))
              (list f1
                    (string-append root "/./d1/a.ss")
                    (string-append root "//d1//a.ss")
                    (string-append root "/./d1/")
                    (string-append root "/d1/.")
                    (string-append root "/d1/../d2/a.ss")
                    fhid))
            ;; 2. Repeated hit matches raw path-normalize
            (check (__path-normalize-fast f1) => (path-normalize f1))
            (check (__path-normalize-fast (string-append root "/./d1/a.ss")) => (path-normalize f1))
            ;; 3. Missing leaf matches path-normalize; missing parent dir fails closed with os-exception?
            (check (__path-normalize-fast (path-expand "no-such-file.ss" root))
                   => (path-normalize (path-expand "no-such-file.ss" root)))
            (check-exception (__path-normalize-fast (path-expand "no-such-dir/file.ss" root))
                             (lambda (e)
                               (no-such-file-or-directory-exception?
                                (if (RuntimeException? e) (RuntimeException-exception e) e))))
            ;; 4. Leaf symlink fails closed and matches raw path-normalize on creation & retarget
            (create-symbolic-link f1 leaf-ln)
            (check (__path-normalize-fast leaf-ln) => (path-normalize leaf-ln))
            (delete-file leaf-ln)
            (create-symbolic-link f2 leaf-ln)
            (check (__path-normalize-fast leaf-ln) => (path-normalize leaf-ln))
            ;; 5. Ancestor symlink retarget detected via norm-path lstat validation
            (create-symbolic-link d1 dir-ln)
            (let ((via-dir (path-expand "a.ss" dir-ln)))
              (check (__path-normalize-fast via-dir) => (path-normalize f1))
              (delete-file f1)
              (delete-file dir-ln)
              (create-symbolic-link d2 dir-ln)
              (check (__path-normalize-fast via-dir) => (path-normalize f2)))
            ;; 6. Bounded shard eviction stress (128 distinct files) + __clear-norm-path-cache!
            (write-text! f1 "(export #t) (def x 1)\n")
            (let ((stress-dir (path-expand "many" root))
                  (files '()))
              (create-directory* stress-dir)
              (let lp ((i 0))
                (when (< i 128)
                  (let ((fp (path-expand (string-append "f" (number->string i) ".ss") stress-dir)))
                    (write-text! fp "()\n")
                    (set! files (cons fp files))
                    (lp (+ i 1)))))
              (for-each (lambda (fp) (check (__path-normalize-fast fp) => (path-normalize fp))) files)
              (__clear-norm-path-cache!)
              (for-each (lambda (fp) (check (__path-normalize-fast fp) => (path-normalize fp))) files))
            ;; 7. 8-thread SMP concurrent soak on __path-normalize-fast
            (let ((expected (path-normalize f1))
                  (ok? #t)
                  (mx (make-mutex)))
              (with-nursery
               (lambda (nur)
                 (let lp ((t 0))
                   (when (< t 8)
                     (nursery-spawn nur
                       (lambda ()
                         (let iter ((i 0))
                           (when (< i 400)
                             (unless (string=? (__path-normalize-fast f1) expected)
                               (with-lock mx (lambda () (set! ok? #f))))
                             (iter (+ i 1))))))
                     (lp (+ t 1))))))
              (check ok? => #t))))))

    (test-case "core-import-module registry shortcut preserves reload?: #t invalidation"
      (with-temp-dir "import-reg-reload"
        (lambda (root)
          (let ((mod-path (path-normalize (path-expand "m.ss" root))))
            (write-text! mod-path "(export a) (def a 1)\n")
            (let* ((ctx1 (gx#core-import-module mod-path #f))
                   (ctx2 (gx#core-import-module mod-path #f)))
              (check (eq? ctx1 ctx2) => #t)
              (write-text! mod-path "(export a b) (def a 1) (def b 2)\n")
              (let ((ctx3 (gx#core-import-module mod-path #t)))
                (check (not (eq? ctx1 ctx3)) => #t)
                (check (= (length (gx#module-context-export ctx3)) 2) => #t)))))))))
