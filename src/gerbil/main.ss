;;; -*- Gerbil -*-
;;; © vyzo
;;; gerbil universal binary (aka "BACH") main function
prelude: :gerbil/core
package: gerbil
(import :gerbil/runtime
        :gerbil/expander
        :gerbil/compiler
        :gerbil/interpreter)
(include "gxi-main.ss")
(include "gxc-main.ss")

(def builtin-modules
  '(;; :gerbil/runtime
    "gerbil/runtime/gambit"
    "gerbil/runtime/util"
    "gerbil/runtime/table"
    "gerbil/runtime/control"
    "gerbil/runtime/system"
    "gerbil/runtime/c3"
    "gerbil/runtime/mop"
    "gerbil/runtime/mop-system-classes"
    "gerbil/runtime/error"
    "gerbil/runtime/interface"
    "gerbil/runtime/hash"
    "gerbil/runtime/thread"
    "gerbil/runtime/readtable"
    "gerbil/runtime/repl"
    "gerbil/runtime/loader"
    "gerbil/runtime/init"
    "gerbil/runtime"
    ;; :gerbil/expander
    "gerbil/expander/ast"
    "gerbil/expander/common"
    "gerbil/expander/stx"
    "gerbil/expander/index"
    "gerbil/expander/core"
    "gerbil/expander/top"
    "gerbil/expander/module"
    "gerbil/expander/compile"
    "gerbil/expander/root"
    "gerbil/expander/stxcase"
    "gerbil/expander/bootstrap"
    "gerbil/expander/init"
    "gerbil/expander"
    ;; :gerbil/compiler
    "gerbil/compiler/base"
    "gerbil/compiler/method"
    "gerbil/compiler/contract"
    "gerbil/compiler/compile"
    "gerbil/compiler/inference"
    "gerbil/compiler/optimize-base"
    "gerbil/compiler/optimize-xform"
    "gerbil/compiler/optimize-flow"
    "gerbil/compiler/optimize-lift"
    "gerbil/compiler/optimize-top"
    "gerbil/compiler/optimize-spec"
    "gerbil/compiler/optimize-ann"
    "gerbil/compiler/optimize-loop"
    "gerbil/compiler/optimize-predicates"
    "gerbil/compiler/optimize-proof"
    "gerbil/compiler/optimize-inference"
    "gerbil/compiler/optimize-arithmetic"
    "gerbil/compiler/optimize-call"
    "gerbil/compiler/optimize"
    "gerbil/compiler/js"
    "gerbil/compiler/driver"
    "gerbil/compiler/ssxi"
    "gerbil/compiler"
    "gerbil/interpreter"))

(def builtin-tool-commands
  '(("new"         "gxpkg" "new")
    ("build"       "gxpkg" "build")
    ("deps"        "gxpkg" "deps")
    ("clean"       "gxpkg" "clean")
    ("env"         "gxpkg" "env")
    ("pkg"         "gxpkg")
    ("run"         "gxrun")
    ("test"        "gxtest")
    ("doc"         "gxdoc")
    ("tags"        "gxtags")
    ("prof"        "gxprof")
    ("ensemble"    "gxensemble")
    ("httpd"       "gxhttpd")
    ("interactive" "gxi")
    ("compile"     "gxc")))

(def builtin-tool-help
  '(("new"         "gxpkg" "help" "new")
    ("build"       "gxpkg" "help" "build")
    ("deps"        "gxpkg" "help" "deps")
    ("clean"       "gxpkg" "help" "clean")
    ("env"         "gxpkg" "help" "env")
    ("pkg"         "gxpkg" "help")
    ("run"         "gxrun" "-h")
    ("test"        "gxtest" "-h")
    ("doc"         "gxdoc" "-h")
    ("tags"        "gxtags" "-h")
    ("prof"        "gxprof" "-h")
    ("ensemble"    "gxensemble" "help")
    ("httpd"       "gxhttpd" "-h")
    ("interactive" "gxi" "-h")
    ("compile"     "gxc" "-h")))

(def (print-usage! program-name)
  (displayln "Usage: " program-name " [option ...] arguments ...")
  (displayln)
  (displayln "Options: ")
  (displayln "  -h|--help                        display this help message exit")
  (displayln "  -v|--version                     display the system version and exit")
  (displayln)
  (displayln "Arguments: ")
  (displayln "  <cmd> cmd-arg ...                execute a builtin tool command")
  (displayln "  arg ...                          drop to the gerbil interpreter")
  (displayln)
  (displayln "Commands:")
  (displayln "  new                              create a new project template (gxpkg new)")
  (displayln "  build                            build a gerbil package (gxpkg build)")
  (displayln "  deps                             manage dependencies for a package (gxpkg deps)")
  (displayln "  clean                            clean build artifactacts for a package (gxpkg clean)")
  (displayln "  env                              eval a shell command in the local package environment (gxpkg env)")
  (displayln "  pkg                              invoke the gerbil package manager (gxpkg)")
  (displayln "  run                              run a compiled Gerbil module (gxrun)")
  (displayln "  test                             run tests (gxtest)")
  (displayln "  doc                              show the documentation of a binding (gxdoc)")
  (displayln "  tags                             create emacs tags (gxtags)")
  (displayln "  prof                             profile a dynamic executable module (gxprof)")
  (displayln "  ensemble                         invoke the gerbil actor ensemble manager (gxensemble)")
  (displayln "  httpd                            invoke the gerbil httpd (gxhttpd)")
  (displayln "  interactive                      invoke the gerbil interpreter (gxi)")
  (displayln "  compile                          invoke the gerbil compiler (gxc)")
  (displayln "  help <cmd>                       display help for a tool command")
  (displayln)
  (displayln "Try " program-name " help <cmd> for help on tool command usage" )
  (force-output))

(extern namespace: #f
  gerbil-runtime-init!)

(def (init!)
  (gerbil-runtime-init! builtin-modules)
  (gerbil-load-expander!)
  (current-expander-compile interpreter-compile)
  ;; hook ##begin -- gambit wraps it around scripts
  (eval '(define-alias ##begin begin)))

(def +current-lang+ 'gerbil/core)
(def (set-lang! lang)
  (unless (equal? +current-lang+ lang)
    (let ((top (make-top-context))
          (lang-readtable #f)
          (lang-prelude #f))
      (parameterize ((current-expander-context top))
        (case lang
          ((gerbil/core)
           (eval-syntax '(import :gerbil/core))
           (set! lang-prelude (import-module ':gerbil/core))
           (set! lang-readtable __*readtable*))
          ((gerbil/base)
           (eval-syntax '(import :gerbil/base))
           (set! lang-prelude (import-module ':gerbil/base))
           (set! lang-readtable  __*readtable*))
          ((polydactyl)
           (eval-syntax '(import :gerbil/polydactyl))
           (set! lang-prelude (import-module ':gerbil/polydactyl))
           (set! lang-readtable (eval-syntax '|gerbil/polydactyl[1]#*readtable*|)))
          (else
           (eval-syntax `(import ,lang))
           (set! lang-prelude (import-module lang))
           (let (readtable
                 (try (eval-syntax+1 '(lang-readtable))
                      (catch (e) __*readtable*)))
             (set! lang-readtable readtable)))))
      (current-expander-context top)
      (current-expander-module-prelude (make-prelude-context lang-prelude))
      ;; The script wrapper alias installed by init! belongs to the old top.
      (eval '(define-alias ##begin begin))
      (set! +current-lang+ lang)
      ;; Gambit's script reader and Gerbil's source reader consult different
      ;; settings. Keep both in step, including ports opened by -e.
      (current-readtable lang-readtable)
      (##main-readtable-set! lang-readtable)
      (for-each
        (lambda (port)
          (input-port-readtable-set! port lang-readtable))
        [##stdin-port ##console-port]))))

(def (init-interactive!)
  (def (load-init! path)
    (when (file-exists? path)
      (eval-syntax `(include ,path))))

  (when (memq +current-lang+ '(gerbil gerbil/core polydactyl))
    (load-init! (path-expand "lib/init.ss" (gerbil-home)))
    (load-init! (path-expand "init.ss" "~/.gerbil"))))

(def (tool-main program-name args)
  (cond
   ((equal? program-name "gxi")
    (apply gxi-main args))
   ((equal? program-name "gxc")
    (apply gxc-main args))
   (else
    ;; Built-in tools define main in the module's runtime namespace.
    ;; Follow :std/dynamic's convention without importing the tool into
    ;; the expander or introducing a dependency from Bach to the stdlib.
    (let (modpath (string-append "gerbil/tools/" program-name))
      (load-module modpath)
      (apply (eval (make-symbol modpath "#main")) args)))))

(def (bach-main program-name args)
  (match args
    ([hd . rest]
     (cond
      ((member hd '("-h" "--help"))
       (print-usage! program-name))
      ((equal? "help" hd)
       (match rest
         ([cmd]
          (cond
           ((assoc cmd builtin-tool-help)
            => (lambda (help-cmd) (tool-main (cadr help-cmd) (cddr help-cmd))))
           (else
            (displayln "no help for topic " cmd)
            (print-usage! program-name))))
         (else
          (print-usage! program-name))))
      ((assoc hd builtin-tool-commands)
       => (lambda (cmd) (tool-main (cadr cmd) (append (cddr cmd) rest))))
      ((member hd '("-v" "--version" "version"))
       (displayln (gerbil-system-version-string)))
      (else
       ;; do gxi by default
       (apply gxi-main hd rest))))
    (else
     (gxi-main))))

(cond-expand
  ((or windows mingw64 mingw32 visualc)
   (def (try-dispatch-sibling-tool!) #f))
  (else
   (extern namespace: #f __bach_execv)
   (begin-foreign
     (c-declare "#include <unistd.h>")
     (define __bach_execv
       (c-lambda (nonnull-UTF-8-string nonnull-UTF-8-string-list) int
         "execv(___arg1, ___arg2); ___return(-1);")))

   ;; Pure Gambit helpers safe to call before (gerbil-runtime-init!).
   (def (bach-string-contains-slash? s)
     (let ((len (string-length s)))
       (let lp ((i 0))
         (and (< i len)
              (or (char=? (string-ref s i) #\/)
                  (lp (+ i 1)))))))

   (def (bach-regular-executable? path)
     (with-exception-catcher
       (lambda (_) #f)
       (lambda ()
         (and (file-exists? path)
              (let (fi (file-info path #t))
                (and (eq? (file-info-type fi) 'regular)
                     (not (zero? (bitwise-and (file-info-mode fi) #o111)))))))))

   (def (bach-resolve-self program)
     (if (bach-string-contains-slash? program)
       (and (file-exists? program) program)
       (let ((path-env (getenv "PATH" #f)))
         (and (string? path-env)
              (let ((len (string-length path-env)))
                (let lp ((start 0))
                  (and (<= start len)
                       (let scan ((i start))
                         (if (and (< i len) (not (char=? (string-ref path-env i) #\:)))
                           (scan (+ i 1))
                           (let* ((dir (substring path-env start i))
                                  (cand (if (zero? (string-length dir))
                                          program
                                          (path-expand program dir))))
                             (if (bach-regular-executable? cand)
                               cand
                               (and (< i len) (lp (+ i 1))))))))))))))

   (def (bach-same-file? p1 p2)
     (with-exception-catcher
       (lambda (_) #t)
       (lambda ()
         (let ((i1 (file-info p1 #t))
               (i2 (file-info p2 #t)))
           (and (= (file-info-device i1) (file-info-device i2))
                (= (file-info-inode i1) (file-info-inode i2)))))))

   ;; Dispatch `gerbil <subcmd> ...` directly to its sibling AOT tool binary
   ;; (e.g. `gxpkg`, `gxtest`) before initializing the expander, when that binary
   ;; exists next to `gerbil` and is distinct from `gerbil` itself.
   (def (try-dispatch-sibling-tool!)
     (let* ((cmdline (command-line))
            (program (car cmdline))
            (program-name (path-strip-directory program))
            (args (cdr cmdline)))
       (when (and (pair? args)
                  (not (and (>= (string-length program-name) 2)
                            (char=? (string-ref program-name 0) #\g)
                            (char=? (string-ref program-name 1) #\x))))
         (let* ((hd (car args))
                (rest (cdr args))
                (spec
                 (cond
                  ((and (string=? hd "help") (pair? rest) (null? (cdr rest)))
                   (let (entry (assoc (car rest) builtin-tool-help))
                     (and entry (cons (cadr entry) (cddr entry)))))
                  (else
                   (let (entry (assoc hd builtin-tool-commands))
                     (and entry (cons (cadr entry) (append (cddr entry) rest))))))))
           (when (and spec
                      (not (string=? (car spec) "gxi"))
                      (not (string=? (car spec) "gxc")))
             (let* ((self-path (bach-resolve-self program))
                    (tool-bin  (and self-path
                                    (path-expand (car spec) (path-directory self-path)))))
               (when (and tool-bin
                          (bach-regular-executable? tool-bin)
                          (not (bach-same-file? self-path tool-bin)))
                 ;; POSIX exec preserves interval timers while resetting caught
                 ;; signal handlers; suspend Gambit's heartbeat across execv and
                 ;; restore it if execv fails.
                 (let (interval (make-f64vector 1))
                   (##get-heartbeat-interval! interval 0)
                   (dynamic-wind
                     (lambda () (##set-heartbeat-interval! -1.0))
                     (lambda () (__bach_execv tool-bin (cons tool-bin (cdr spec))))
                     (lambda ()
                       (let (saved (f64vector-ref interval 0))
                         (##set-heartbeat-interval! (if (zero? saved) -1.0 saved)))))))))))))))

(def (main)
  (try-dispatch-sibling-tool!)
  (init!)
  (unwind-protect
    (let* ((cmdline      (command-line))
           (program      (car cmdline))
           (program-name (cond-expand
                           ((or windows mingw64 mingw32)
                            (let (name (string-downcase (path-strip-directory program)))
                              (if (equal? (path-extension name) ".exe")
                                (path-strip-extension name)
                                name)))
                           (else (path-strip-directory program))))
           (args         (cdr cmdline)))
      (if (string-prefix? "gx" program-name)
        ;; a gerbil tool
        (tool-main program-name args)
        ;; our main -- process arguments and dispatch
        (bach-main program-name args)))
    (with-catch void (cut force-output (current-output-port)))
    (with-catch void (cut force-output (current-error-port)))))

(##main-set! main)
