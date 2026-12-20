;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/cli/getopt
        :std/error)
(export main)

(def (module-path name)
  (let (path (if (string-prefix? ":" name)
               (substring name 1 (string-length name))
               name))
    (when (or (string-empty? path) (string-prefix? "-" path))
      (raise-bad-argument gxrun "module name" name))
    path))

(def (main . args)
  ;; TODO: Use getopt's multi-option for -L when available and drop the accumulator and reverse!.
  (def preloads [])
  (call-with-getopt
    (lambda (opt)
      (let ((version (hash-get opt 'version))
            (arch (hash-get opt 'arch)))
        (when (and version (not (hash-get opt 'allow-version-mismatch))
                   (not (equal? version (gerbil-version-string))))
          (raise-contract-violation gxrun "module Gerbil version mismatch"
                                    expected: (gerbil-version-string) actual: version))
        (when (and arch (not (equal? arch (system-type-string))))
          (raise-contract-violation gxrun "module architecture mismatch"
                                    expected: (system-type-string) actual: arch)))
      (run-module (or (hash-get opt 'module) (raise-bad-argument gxrun "module to run"))
                  (hash-get opt 'entry) (hash-get opt 'args) (reverse! preloads)))
    args
    program: "gxrun"
    help: "run a compiled Gerbil module"
    (option 'load "-L" "--load"
      help: "preload a runtime module (repeatable)"
      value: (lambda (name) (set! preloads (cons (module-path name) preloads))))
    (option 'entry "--entry"
      help: "runtime binding to call (default: module#main)"
      value: string->symbol)
    (option 'version "--require-version" help: "required Gerbil version")
    (flag 'allow-version-mismatch "--allow-version-mismatch"
      help: "allow a module built with a different Gerbil version")
    (option 'arch "--require-arch" help: "required native target system")
    (optional-argument 'module
      help: "compiled module to run"
      value: module-path)
    (rest-arguments 'args
      help: "arguments passed to the module entry point")))

(def (run-module path entry args preloads)
  (for-each load-module preloads)
  (load-module path)
  (let* ((id (or entry (string->symbol (string-append path "#main"))))
         (proc (and (##global-var? id) (##global-var-ref id))))
    (unless (procedure? proc)
      (raise-contract-violation gxrun "module entry point is not a procedure"
                                module: path entry: id))
    (apply proc args)))
