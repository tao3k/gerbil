;; -*- Gerbil -*-
(import :gerbil/compiler)
(include "build-gsc-worker.ss")

(def gerbil-modules-runtime
  '("gerbil/runtime/gambit.ss"
    "gerbil/runtime/util.ss"
    "gerbil/runtime/table.ss"
    "gerbil/runtime/control.ss"
    "gerbil/runtime/system.ss"
    "gerbil/runtime/c3.ss"
    "gerbil/runtime/mop.ss"
    "gerbil/runtime/mop-system-classes.ss"
    "gerbil/runtime/error.ss"
    "gerbil/runtime/interface.ss"
    "gerbil/runtime/hash.ss"
    "gerbil/runtime/thread.ss"
    "gerbil/runtime/readtable.ss"
    "gerbil/runtime/repl.ss"
    "gerbil/runtime/loader.ss"
    "gerbil/runtime/init.ss"
    "gerbil/runtime.ss"))

(def gerbil-modules-expander
  '("gerbil/expander/ast.ss"
    "gerbil/expander/common.ss"
    "gerbil/expander/stx.ss"
    "gerbil/expander/index.ss"
    "gerbil/expander/core.ss"
    "gerbil/expander/top.ss"
    "gerbil/expander/module.ss"
    "gerbil/expander/compile.ss"
    "gerbil/expander/root.ss"
    "gerbil/expander/stxcase.ss"
    "gerbil/expander/bootstrap.ss"
    "gerbil/expander/init.ss"
    "gerbil/expander.ss"))

(def gerbil-modules-compiler
  '("gerbil/compiler/base.ss"
    "gerbil/compiler/method.ss"
    "gerbil/compiler/contract.ss"
    "gerbil/compiler/compile.ss"
    "gerbil/compiler/inference.ss"
    "gerbil/compiler/optimize-base.ss"
    "gerbil/compiler/optimize-xform.ss"
    "gerbil/compiler/optimize-flow.ss"
    "gerbil/compiler/optimize-lift.ss"
    "gerbil/compiler/optimize-top.ss"
    "gerbil/compiler/optimize-spec.ss"
    "gerbil/compiler/optimize-ann.ss"
    "gerbil/compiler/optimize-loop.ss"
    "gerbil/compiler/optimize-predicates.ss"
    "gerbil/compiler/optimize-proof.ss"
    "gerbil/compiler/optimize-inference.ss"
    "gerbil/compiler/optimize-arithmetic.ss"
    "gerbil/compiler/optimize-call.ss"
    "gerbil/compiler/optimize.ss"
    "gerbil/compiler/js.ss"
    "gerbil/compiler/driver.ss"
    "gerbil/compiler/ssxi.ss"
    "gerbil/compiler.ss"
    "gerbil/interpreter.ss"))

(def gerbil-modules-core
  '("gerbil/core/runtime.ss"
    "gerbil/core/expander.ss"
    "gerbil/core/sugar.ss"
    "gerbil/core/mop.ss"
    "gerbil/core/macro-object.ss"
    "gerbil/core/match.ss"
    "gerbil/core/more-sugar.ss"
    "gerbil/core/more-syntax-sugar.ss"
    "gerbil/core/module-sugar.ss"
    "gerbil/core/contract.ss"
    "gerbil/core.ss"))

(def gerbil-modules-base
  '("gerbil/base.ss"))

(def gerbil-libdir
  (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX")))

(def build1-gsc-options
  '("-e" "(include \"~~lib/_gambit#.scm\")"))

(def build1-bach-debug-option
  (cond-expand
    (visualc "/Zi")
    (else "-g")))

(def (build1-static-scm-path modf)
  (let* ((mod (path-strip-extension modf))
         (base (string-append (string-join (string-split mod #\/) "__") ".scm")))
    (path-expand base (path-expand "static" gerbil-libdir))))

(def (compile1 modf)
  (displayln "... compile " modf)
  (compile-module modf [output-dir: gerbil-libdir
                        debug: #f
                        optimize: (not (getenv "GERBIL_BUILD_NOOPT" #f))
                        gsc-options: build1-gsc-options]))

;; The compiler submits each native job after closing its generated Scheme file.
;; Serial expansion retains one core, then joins the native workers to drain the queue.
;; Static BACH objects for runtime/expander/compiler modules are pipelined into the
;; same worker pool as soon as each module finishes expanding.
(def (with-native-build-workers cores compile-sources)
  (def mutex (make-mutex))
  (def ready (make-condition-variable))
  (def backlog [])
  (def closed? #f)
  (def reraise #f)
  (def use-workers? (build-gsc-workers-supported?))
  (def worker-prog (and use-workers?
                        (make-build-gsc-worker-program '((include "~~lib/_gambit#.scm")))))
  (def gambit-sharp (path-expand "_gambit#.scm" gerbil-libdir))
  (def static-worker-prog
    (and use-workers?
         (make-build-gsc-worker-program
          `(,@(if (gerbil-runtime-smp?) '((define-cond-expand-feature |enable-smp|)) '())
            (include ,gambit-sharp)))))
  (def static-gsc-bin
    (getenv "GERBIL_GSC" (path-expand "bin/gsc" (getenv "GERBIL_BUILD_PREFIX"))))

  (def (enqueue-job! size job)
    (with-lock mutex
      (lambda ()
        (when reraise
          (reraise))
        (set! backlog
          (list-sort! (lambda (a b) (> (car a) (car b)))
                      (cons (cons size job) backlog)))
        (condition-variable-signal! ready))))

  (def (submit! job)
    (match job
      (['gsc 1 path directory _ _]
       (enqueue-job! (file-size (path-expand path directory)) job))))

  (def (submit-static! scm-path)
    (when (and use-workers? (file-exists? scm-path))
      (enqueue-job! (build-gsc-safe-file-size scm-path)
                    ['static-obj scm-path])))

  (def (next-job)
    (let loop ()
      (mutex-lock! mutex)
      (cond
       ((pair? backlog)
        (let (job (cdar backlog))
          (set! backlog (cdr backlog))
          (mutex-unlock! mutex)
          job))
       (closed?
        (mutex-unlock! mutex)
        #f)
       (else
        (mutex-unlock! mutex ready)
        (loop)))))

  ;; Drop queued work on the first failure. Jobs already inside gsc finish
  ;; before the build reports that exception to its caller.
  (def (fail! exn)
    (with-lock mutex
      (lambda ()
        (unless reraise
          (set! reraise (lambda () (raise exn))))
        (set! backlog [])
        (set! closed? #t)
        (condition-variable-broadcast! ready))))

  (def (work)
    (let ((proc #f)
          (prog #f)
          (count 0)
          (static-proc #f)
          (static-count 0))
      (unwind-protect
        (with-catch fail!
          (lambda ()
            (let loop ()
              (let (job (next-job))
                (when job
                  (match job
                    (['gsc 1 path directory program options]
                     (if (and use-workers? (equal? options build1-gsc-options))
                       (begin
                         (unless (and proc (equal? prog program))
                           (build-gsc-close-worker! proc)
                           (let (cmd (build-gsc-worker-command program worker-prog))
                             (set! proc
                               (open-process [path: (car cmd)
                                              arguments: (cdr cmd)
                                              stdin-redirection: #t
                                              stdout-redirection: #t
                                              stderr-redirection: #f]))
                             (set! prog program)
                             (set! count 0)))
                         (set! count (fx1+ count))
                         (write [count directory path '() ""] proc)
                         (newline proc)
                         (force-output proc)
                         (match (read proc)
                           (['ok (? (cut eqv? <> count)) (? boolean? keep?)]
                            (when (or (not keep?) (>= count 128))
                              (build-gsc-close-worker! proc)
                              (set! proc #f)))
                           (_
                            (build-gsc-close-worker! proc)
                            (set! proc #f)
                            (error "native build worker failed" path))))
                       (execute-native-compile-job! job)))
                    (['static-obj scm-path]
                     (unless static-proc
                       (let (cmd (build-gsc-worker-command static-gsc-bin static-worker-prog))
                         (set! static-proc
                           (open-process [path: (car cmd)
                                          arguments: (cdr cmd)
                                          stdin-redirection: #t
                                          stdout-redirection: #t
                                          stderr-redirection: #f]))
                         (set! static-count 0)))
                     (set! static-count (fx1+ static-count))
                     (write [static-count #f scm-path '(obj keep-temp track-scheme) build1-bach-debug-option]
                            static-proc)
                     (newline static-proc)
                     (force-output static-proc)
                     (match (read static-proc)
                       (['ok (? (cut eqv? <> static-count)) (? boolean? keep?)]
                        (when (or (not keep?) (>= static-count 128))
                          (build-gsc-close-worker! static-proc)
                          (set! static-proc #f)))
                       (_
                        (build-gsc-close-worker! static-proc)
                        (set! static-proc #f)
                        (error "static build worker failed" scm-path))))
                    (_ (execute-native-compile-job! job)))
                  (loop))))))
        (build-gsc-close-worker! proc)
        (build-gsc-close-worker! static-proc))))

  (unless (and (fixnum? cores) (positive? cores))
    (error "GERBIL_BUILD_CORES must be a positive integer" cores))
  (let (workers [])
    (with-catch fail!
      (lambda ()
        (for-each
          (lambda (_)
            (set! workers (cons (spawn work) workers)))
          (iota (1- cores)))
        (parameterize ((gxc#current-compile-native-job-collector submit!))
          (compile-sources submit-static!))))
    (with-lock mutex
      (lambda ()
        (set! closed? #t)
        (condition-variable-broadcast! ready)))
    (work)
    (for-each thread-join! workers)
    (when reraise
      (reraise))))

(displayln "building gerbil in " gerbil-libdir)
(unless (getenv "GERBIL_BUILD_NOOPT" #f)
  (gxc#optimizer-info-init!)
  (gxc#read-ssxi! (path-expand "gerbil/builtin.ssxi" gerbil-libdir) 'gerbil/builtin)
  (hash-put! (gxc#optimizer-info-ssxi (gxc#current-compile-optimizer-info)) 'gerbil/builtin #t))
(with-native-build-workers (string->number (getenv "GERBIL_BUILD_CORES" "1"))
  (lambda (submit-static!)
    (def (compile1+static modf)
      (compile1 modf)
      (submit-static! (build1-static-scm-path modf)))
    (for-each compile1 gerbil-modules-core)
    (for-each (cut for-each compile1+static <>)
              [gerbil-modules-runtime gerbil-modules-expander gerbil-modules-compiler])
    (for-each compile1 gerbil-modules-base)))
