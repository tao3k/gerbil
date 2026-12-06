;; -*- Gerbil -*-
;;;; Support for building a single multicall binary.

(export #t)

(import
  (only-in :gerbil/runtime/util __cow-cell-load __cow-cell-store!)
  :std/cli/getopt
  :std/cli/print-exit
  :std/cli/shell
  :std/format
  :std/hash/misc
  :std/iter
  :std/list/list
  :std/string/misc)

(def current-program (make-parameter []))
(def __entry-points-mx (make-mutex 'cli/multicall-entry-points))
;; Immutable symbolic CoW snapshot of registered entry points; published
;; hash tables are never mutated in place.
(def entry-points (make-hash-table-symbolic))
(def __entry-points-cell (vector entry-points))

(def (current-program-string (program (current-program)))
  (string-join (reverse (flatten program)) " "))

(defstruct entry-point (name function help getopt) transparent: #t)

(def (entry-points-getopt-spec (h (__cow-cell-load __entry-points-cell)))
  (let ((entries (hash->list/sort h as-string<?)))
    (for/collect (([name . e] entries))
      (apply command name help: (entry-point-help e)
             (->getopt-spec (entry-point-getopt e))))))

;; TODO: allow registering a getopt: structure and/or other command information,
;; so we can show detailed help and automatically parse arguments?
;; TODO: also allow a preprocess: function to further process the result of getopt (if specified)
;; or the raw arguments (if no getopt specified).
(def (register-entry-point function
                           id: (id #f) name: (name #f) help: (help #f)
                           getopt: (getopt #f))
  (let (name (make-symbol (or name (string-filter easy-shell-character? (as-string id)))))
    (do-with-lock __entry-points-mx
      (let ((next (hash-copy (__cow-cell-load __entry-points-cell))))
        (hash-put! next name (make-entry-point name function help getopt))
        (__cow-cell-store! __entry-points-cell next)
        (set! entry-points next)))))

;; TODO: syntax to specify not just help, but getopt, etc.
(defrule (define-entry-point (id . formals) (options ...) body ...)
  (begin (def (id . formals) body ...)
         (register-entry-point id id: 'id options ...)))

(defmutable multicall-default 'help : :symbol)

(def set-default-entry-point!
  multicall-default-set!)

(define-entry-point (help (command #f))
  (help: "Print help about available commands"
   getopt: [(optional-argument 'command help: "subcommand for which to display help")])
  (display-build-manifest (build-manifest/head))
  (newline)
  (def gopt (apply getopt (entry-points-getopt-spec)))
  (def program (current-program-string (cdr (current-program))))
  (if command
    (getopt-display-help-topic gopt (make-symbol command) program)
    (getopt-display-help gopt program)))

;; TODO: also handle getopt specifications?
(define-entry-point (meta)
  (help: "Print meta-information for completion purposes"
   getopt: [])
  (displayln (string-join (list-sort string<?
                                     (map as-string
                                          (hash-keys (__cow-cell-load __entry-points-cell))))
                          " ")))

;; TODO: add a flag for shortening the layer names?
(define-entry-point (version all?: (all? #f) layer: (layer #f))
  (help: "Print software version"
   getopt: [(flag 'all? "-a" "--all" help: "also show versions of previous layers")
            (option 'layer "-l" "--layer" help: "show versions for specified layer")])
  (display-build-manifest (cond (all? (build-manifest))
                                (layer (build-manifest/layer layer))
                                (else (build-manifest/head))))
  (newline))

(def (call-entry-point/internal command args)
  (match (hash-get (__cow-cell-load __entry-points-cell) (make-symbol command))
    (#f (raise (format "Unknown command %s. Try command help.\n" command)))
    ((entry-point _name fun _help getopt)
     (parameterize ((current-program (cons command (current-program))))
       (call-with-processed-command-line getopt args fun)))))

(def (call-entry-point . args)
  (begin-print-exit
   (match args
     ([] (call-entry-point/internal multicall-default []))
     ([command . args] (call-entry-point/internal command args)))))

(defrules define-multicall-main ()
  ((_ ctx) (with-id ctx (main) (define main call-entry-point)))
  ((d) (d d)))

(def (call-with-processed-command-line processor command-line function)
  (cond
   ((getopt? processor)
    (call-with-getopt-parse processor (getopt-parse processor command-line) function))
   ((list? processor)
    (call-with-processed-command-line (apply getopt processor) command-line function))
   (else
    (apply function command-line))))

(def (->getopt-spec spec)
  (cond
   ((list? spec) (flatten spec))
   ((fixnum? spec) (for/collect ((i (in-range 1 (1+ spec)))) (argument (format "arg%d" i))))
   ((not spec) (rest-arguments "rest"))
   (else (error "Bad getopt spec"))))
