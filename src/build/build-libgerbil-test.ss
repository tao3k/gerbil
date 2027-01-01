;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :gerbil/expander
        :std/io/tempfile
        :std/source
        :std/test)
(export build-libgerbil-test)

;;; Read the actual private helper without executing the build script's main.
;;; It is evaluated alone, so it may use only :gerbil/base and :gerbil/expander;
;;; a reference to another definition of build-libgerbil.ss fails when called.
(def (read-ordering-procedure) => :procedure
  (let (form
        (call-with-input-file (path-expand "build-libgerbil.ss" (this-source-directory))
          (lambda (port)
            (let loop ()
              (let (form (read port))
                (cond
                 ((eof-object? form) (error "missing order-modules definition"))
                 ((and (pair? form) (eq? (car form) 'def)
                       (pair? (cadr form)) (eq? (caadr form) 'order-modules)) form)
                 (else (loop))))))))
    (:- (parameterize ((current-expander-context (make-top-context)))
          (eval '(import :gerbil/base :gerbil/expander))
          (eval `(let () ,form order-modules)))
        :procedure)))

(def order-modules (read-ordering-procedure))

;;; Real expander contexts, with no application loading or compilation.
(def (fixture-module (name : :string)) => module-context
  (let (id (string->symbol (string-append "fixture/" name)))
    (make-module-context id #f (symbol->string id) (symbol->string id))))

(def (fixture-order (modules : List)
                    (roots : List)) => List
  (let (table (make-hash-table-eq))
    (for-each (lambda (ctx)
                (hash-put! table (string->symbol (string-append ":" (symbol->string (expander-context-id ctx)))) ctx))
              modules)
    (:- (parameterize ((current-expander-module-import (lambda (name reload?) (hash-ref table name))))
          (order-modules (map (lambda (name) (string-append "fixture/" name)) roots)))
        List)))

(def (runtime-import (ctx : module-context)
                     (phi : :fixnum)) => module-import
  (make-module-import (make-module-export ctx 'binding 0 'binding #f) 'binding phi #f))

(def build-libgerbil-test
  (test-suite "libgerbil dependency ordering"
    (test-case "chain and diamond retain dependency-first deterministic order"
      (let ((a (fixture-module "a")) (b (fixture-module "b"))
            (c (fixture-module "c")) (d (fixture-module "d")))
        (module-context-import-set! a [b])
        (module-context-import-set! b [c])
        (check (fixture-order [a b c] ["a"]) => ["fixture/c" "fixture/b" "fixture/a"])
        (module-context-import-set! a [b c])
        (module-context-import-set! b [d])
        (module-context-import-set! c [d])
        (check (fixture-order [a b c d] ["a" "c"]) => ["fixture/d" "fixture/b" "fixture/c" "fixture/a"])))
    (test-case "shared dependencies across roots retain their first position"
      (let ((a (fixture-module "a")) (b (fixture-module "b"))
            (c (fixture-module "c")) (d (fixture-module "d")) (e (fixture-module "e")))
        (module-context-import-set! a [c d])
        (module-context-import-set! b [c e])
        (check (fixture-order [a b c d e] ["a" "b"])
               => ["fixture/c" "fixture/d" "fixture/a" "fixture/e" "fixture/b"])))
    (test-case "runtime imports and positive import-set templates preserve phases"
      (let ((a (fixture-module "a")) (b (fixture-module "b"))
            (c (fixture-module "c")) (ignored (fixture-module "ignored")))
        (module-context-import-set! b [(runtime-import c 0) (runtime-import ignored 1)])
        (module-context-import-set! a [(make-import-set b 0 [])])
        (check (fixture-order [a b c ignored] ["a"]) => ["fixture/c" "fixture/b" "fixture/a"])
        (module-context-import-set! a [(make-import-set b 1 [])])
        (check (fixture-order [a b c ignored] ["a"]) => ["fixture/c" "fixture/a"])
        (module-context-import-set! a [(make-import-set b -1 [])])
        (check (fixture-order [a b c ignored] ["a"]) => ["fixture/a"])))
    (test-case "preludes retain their output position and exclusions stay omitted"
      (let* ((a (fixture-module "a")) (b (fixture-module "b"))
             (prelude (make-prelude-context #f))
             (excluded (make-module-context 'gerbil/core/fixture #f "excluded" "excluded")))
        (expander-context-id-set! prelude 'fixture/prelude)
        (prelude-context-import-set! prelude [b])
        (phi-context-super-set! a prelude)
        (module-context-import-set! a [b excluded])
        (check (fixture-order [a b excluded] ["a"]) => ["fixture/b" "fixture/prelude" "fixture/a"])))
    (test-case "a large repeated acyclic graph visits shared subgraphs only once"
      (let loop ((n 0) (modules []))
        (if (= n 160)
          ;; Revisiting shared subgraphs takes exponential time: fail, not hang.
          (let (worker (spawn (lambda () (fixture-order modules ["159"]))))
            (check (thread-join! worker 60 'timeout)
                   => (map (lambda (i) (string-append "fixture/" (number->string i))) (iota 160))))
          (let (ctx (fixture-module (number->string n)))
            (unless (null? modules) (module-context-import-set! ctx [(car modules) (car modules)]))
            (loop (1+ n) (cons ctx modules))))))
    (test-case "stale-static-c? reuses current C files and rebuilds missing or older ones"
      (let* ((stale?
              (let (forms
                    (call-with-input-file (path-expand "build-libgerbil.ss" (this-source-directory))
                      (lambda (port)
                        (let loop ((acc []))
                          (let (form (read port))
                            (cond
                             ((eof-object? form) (reverse acc))
                             ((and (pair? form) (eq? (car form) 'def)
                                   (pair? (cadr form))
                                   (memq (caadr form) '(file-replace-extension module-c-file stale-static-c?)))
                              (loop (cons form acc)))
                             (else (loop acc))))))))
                (:- (parameterize ((current-expander-context (make-top-context)))
                      (eval '(import :gerbil/base))
                      (eval `(let () ,@forms stale-static-c?)))
                    :procedure)))
             (dir (make-temporary-file-name "build-libgerbil-test")))
        (create-directory* dir)
        (unwind-protect
          (let ((scm (path-expand "mod.scm" dir))
                (c   (path-expand "mod.c" dir)))
            (call-with-output-file scm (cut display "(define x 1)\n" <>))
            (check (stale? scm) => #t)
            (call-with-output-file c (cut display "/* generated */\n" <>))
            (check (stale? scm) => #f)
            (thread-sleep! 1.1)
            (call-with-output-file scm (cut display "(define x 2)\n" <>))
            (check (stale? scm) => #t))
          (when (file-exists? dir)
            (delete-file-or-directory dir #t)))))
    (test-case "persistent gsc worker script compiles multiple Scheme files identically to gsc -c"
      (let* ((helpers
              (call-with-input-file (path-expand "build-gsc-worker.ss" (this-source-directory))
                (lambda (port)
                  (let loop ((acc []))
                    (let (form (read port))
                      (cond
                       ((eof-object? form) (reverse acc))
                       ((and (pair? form) (eq? (car form) 'def)
                             (pair? (cadr form))
                             (eq? (caadr form) 'make-build-gsc-worker-program))
                        (loop (cons form acc)))
                       (else (loop acc))))))))
             (make-prog
              (:- (parameterize ((current-expander-context (make-top-context)))
                    (eval '(import :gerbil/base))
                    (eval `(let () ,@helpers make-build-gsc-worker-program)))
                  :procedure))
             (gsc (or (getenv "GERBIL_GSC" #f)
                      (path-expand "bin/gsc" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home)))))
             (gsharp (path-expand "lib/_gambit#.scm" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
             (dir (make-temporary-file-name "build-libgerbil-worker-test")))
        (create-directory* dir)
        (unwind-protect
          (let* ((a (path-expand "a.scm" dir))
                 (b (path-expand "b.scm" dir))
                 (script (make-prog `((include ,gsharp))))
                 (proc (open-process [path: gsc
                                      arguments: (if (gerbil-runtime-smp?)
                                                   ["-:p1" "-e" script]
                                                   ["-e" script])
                                      stdin-redirection: #t
                                      stdout-redirection: #t
                                      stderr-redirection: #f])))
            (call-with-output-file a (cut display "(define (fa x) (+ x 1))\n" <>))
            (call-with-output-file b (cut display "(define (fb x) (* x 2))\n" <>))
            (for-each
              (lambda (idx p)
                (write [idx #f p '(obj keep-temp) ""] proc)
                (newline proc)
                (force-output proc)
                (let (reply (read proc))
                  (check (and (pair? reply) (eq? (car reply) 'ok) (eqv? (cadr reply) idx)) => #t)))
              '(1 2) [a b])
            (close-output-port proc)
            (check (process-status proc) => 0)
            (close-port proc)
            (check (file-exists? (path-expand "a.c" dir)) => #t)
            (check (file-exists? (path-expand "a.o" dir)) => #t)
            (check (file-exists? (path-expand "b.c" dir)) => #t)
            (check (file-exists? (path-expand "b.o" dir)) => #t))
          (when (file-exists? dir)
            (delete-file-or-directory dir #t)))))))
