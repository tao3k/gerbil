;;; -*- Gerbil -*-
;;; Differential coverage for migration from structured AST flow to the IR.
(import :std/test :gerbil/expander/ast :gerbil/expander :gerbil/compiler/base
        :gerbil/compiler/optimize-base :gerbil/compiler/optimize-top
        :gerbil/compiler/optimize-flow :gerbil/compiler/optimize)
(export flow-analysis-test)

;; Frozen increment-4 oracle. Keep this in tests, not in the production analyzer.
(def (ast-normal-path stx)
  (ast-case stx (%#begin %#if %#begin-annotation %#quote @abort)
    ((%#begin expr ...)
     (let loop ((rest #'(expr ...)) (path (current-compile-path-type)))
       (if (or (not path) (null? rest))
         path
         (loop (cdr rest)
               (parameterize ((current-compile-path-type path))
                 (ast-normal-path (car rest)))))))
    ((%#if (%#quote value) K E)
     (ast-normal-path (if (stx-e #'value) #'K #'E)))
    ((%#if test K E)
     (alet (path (ast-normal-path #'test))
       (parameterize ((current-compile-path-type path))
         (let-values (((true-path false-path) (expression-path-types #'test)))
           (normal-path-join
            (parameterize ((current-compile-path-type true-path))
              (ast-normal-path #'K))
            (parameterize ((current-compile-path-type false-path))
              (ast-normal-path #'E)))))))
    ((%#begin-annotation (@abort) _) #f)
    ((%#begin-annotation _ expr) (ast-normal-path #'expr))
    (_ (and (not (!abort? (apply-basic-expression-type stx)))
            (current-compile-path-type)))))

(def (with-flow-types thunk)
  (parameterize ((current-compile-optimizer-info (make-optimizer-info))
                 (current-compile-local-type (make-hash-table-eq))
                 (current-expander-context (make-local-context))
                 (current-compile-path-type []))
    (core-bind-runtime-reference! 'value 'value)
    (core-bind-runtime-reference! 'fixnum? 'fixnum?)
    (optimizer-load-builtin-ssxi (current-expander-context))
    (optimizer-declare-type! 'value (optimizer-resolve-class 'test 't::t))
    (optimizer-declare-type! 'maybe
      (nullable-type (optimizer-resolve-class 'test 'fixnum::t)))
    (thunk)))

(def (flow-guard predicate)
  `(%#if (%#call (%#ref ,predicate) (%#ref value))
         (%#quote #t)
         (%#call (%#ref raise) (%#ref value))))

(def (check-flow-equivalence code)
  (let* ((incoming (current-compile-path-type))
         (expected (ast-normal-path code))
         (actual (expression-normal-path/ir code)))
    (unless (equal? expected actual)
      (error "IR/AST normal-flow mismatch" code expected actual))
    (check (expression-normal-path code) => expected)
    (check (current-compile-path-type) => incoming)))

(def flow-analysis-test
  (test-suite "IR stable-binding flow analysis"
    (test-case "native bindings can be read but cannot be assigned"
      (parameterize ((current-expander-context (make-top-context)))
        (core-expand-top '(extern (a foreign#cell) (b foreign#cell)))
        (check (binding-id (resolve-identifier 'a)) => 'foreign#cell)
        (check (binding-id (resolve-identifier 'b)) => 'foreign#cell)
        (for-each
         (lambda (id)
           (check (with-catch
                   (lambda (e) (and (SyntaxError? e) (SyntaxError-message e)))
                   (lambda () (core-expand-expression `(%#set! ,id #f)) #f))
                  => "Cannot assign an extern binding"))
         '(a b foreign#cell))))
    (test-case "captured assignment marks the defining lexical binding"
      (let (code (core-expand-expression
                   '(lambda (x)
                      (begin x (lambda () (set! x 42)) (lambda (x) x)))))
        (ast-case code (%#lambda %#begin %#ref %#set!)
          ((%#lambda (outer)
             (%#begin (%#ref earlier)
                      (%#lambda () (%#set! target _))
                      (%#lambda (inner) (%#ref shadow))))
           (let ((assigned (resolve-identifier #'target))
                 (fixed (resolve-identifier #'shadow)))
             (check (eq? assigned (resolve-identifier #'outer)) => #t)
             (check (eq? assigned (resolve-identifier #'earlier)) => #t)
             (check (runtime-binding-mutable? assigned) => #t)
             (check (eq? fixed (resolve-identifier #'inner)) => #t)
             (check (runtime-binding-mutable? fixed) => #f))))))
    (test-case "bounded AST/IR differential corpus"
      (with-flow-types
       (lambda ()
         (def stop '(%#call (%#ref raise) (%#quote stop)))
         (def seeds
           (list '(%#begin) '(%#quote #f) '(%#ref value) '(%#ref maybe)
                 stop '(%#call (%#ref unknown))
                 '(%#call (%#ref raise-continuable) (%#quote signal))
                 '(%#call (%#ref ##raise) (%#quote signal))
                 (flow-guard 'fixnum?) (flow-guard 'string?) (flow-guard 'list?)
                 `(%#if (%#ref maybe) (%#quote #t) ,stop)
                 `(%#lambda () ,stop)
                 `(%#call (%#ref with-catch) (%#ref handler) (%#lambda () ,stop))
                 '(%#begin-annotation (@abort) (%#call (%#ref unknown)))
                 `(%#begin-annotation (@flow-test) ,(flow-guard 'fixnum?))))
         (def (compare)
           (for-each
             (lambda (left)
               (check-flow-equivalence left)
               (for-each
                 (lambda (right)
                   (for-each check-flow-equivalence
                     (list `(%#begin ,left ,right (%#ref value))
                           `(%#if (%#ref flag) ,left ,right)
                           `(%#if (%#quote #t) ,left ,right)
                           `(%#if (%#quote #f) ,left ,right)
                           `(%#if (%#begin ,left (%#ref flag)) ,right ,stop))))
                 seeds))
             seeds))
         (compare)
         ;; The same AST observes changes to the resolved binding.
         (core-expand-expression '(set! value #f))
         (compare)
         (runtime-binding-mutable?-set! (resolve-identifier 'value) #f)
         (core-expand-expression '(set! fixnum? #f))
         (compare)
         (runtime-binding-mutable?-set! (resolve-identifier 'fixnum?) #f)
         ;; Include shadowed incoming facts; a join must not revive older ones.
         (parameterize ((current-compile-path-type
                         (list (cons 'value (optimizer-resolve-class 'test 'string::t))
                               (cons 'value (optimizer-resolve-class 'test 't::t)))))
           (compare)))))
    (test-case "analysis rechecks incoming facts, mutators and callee summaries"
      (with-flow-types
       (lambda ()
         (let (code '(%#if (%#call (%#ref fixnum?) (%#ref value))
                          (%#quote #t) (%#call (%#ref callee) (%#ref value))))
           (check (expression-normal-path code) => [])
           ;; No call-site annotation: nonreturn comes from the callee summary.
           (optimizer-declare-type! 'callee (optimizer-lookup-type 'raise))
           (check (optimizer-type-expression (agetq 'value (expression-normal-path code)))
                  => 'fixnum::t)
           (let (type (optimizer-resolve-class 'test 'string::t))
             (parameterize ((current-compile-path-type (list (cons 'other type))))
               (check (agetq 'other (expression-normal-path code)) => type)))
           (core-expand-expression '(set! value #f))
           (check (expression-normal-path code) => [])
           (runtime-binding-mutable?-set! (resolve-identifier 'value) #f)
           (optimizer-declare-type! 'callee (optimizer-lookup-type 'raise-continuable))
           (check (expression-normal-path code) => [])
           (check (optimizer-type-expression (optimizer-resolve-type 'value)) => 't::t)))))
    (test-case "public analysis reverifies caller-owned mutable graphs"
      (with-flow-types
       (lambda ()
         (let (graph (lower-flow-graph '(%#quote value)))
           (check (flow-analysis-normal
                   (analyze-flow-graph graph [] expression-flow-transfer
                                       expression-flow-split normal-path-join)) => [])
           (flow-graph-entry-set! graph 99)
           (check-exception
             (analyze-flow-graph graph [] expression-flow-transfer
                                 expression-flow-split normal-path-join)
             CompilerBug?)))))
    (test-case "surviving guards reach successors without leaking global types"
      (with-flow-types
       (lambda ()
         (def graph (lower-flow-graph
                     `(%#begin ,(flow-guard 'fixnum?)
                               (%#call (%#ref unknown)) (%#ref value))))
         (def analysis (analyze-flow-graph graph [] expression-flow-transfer
                                          expression-flow-split normal-path-join))
         (check (optimizer-type-expression (agetq 'value (flow-analysis-normal analysis)))
                => 'fixnum::t)
         (for-each
           (lambda ((block : flow-block))
             (when (equal? (syntax->datum block.expression) '(%#ref value))
               (check (optimizer-type-expression
                       (agetq 'value (hash-get (flow-analysis-entries analysis) block.id)))
                      => 'fixnum::t)))
           (flow-graph-blocks graph))
         (check (optimizer-type-expression (optimizer-resolve-type 'value)) => 't::t)
         (check (current-compile-path-type) => []))))
    (test-case "abort continuations and dead conditional arms are not visited"
      (with-flow-types
       (lambda ()
         (for-each
           (lambda (prefix)
             (let* ((graph (lower-flow-graph `(%#begin ,prefix (%#ref unreachable))))
                    (analysis (analyze-flow-graph graph [] expression-flow-transfer
                                                 expression-flow-split normal-path-join)))
               (check (flow-analysis-normal analysis) => #f)
               (for-each
                 (lambda ((block : flow-block))
                   (when (equal? (syntax->datum block.expression) '(%#ref unreachable))
                     (check (hash-get (flow-analysis-entries analysis) block.id) => #f)))
                 (flow-graph-blocks graph))))
           '((%#begin-annotation (@abort) (%#call (%#ref unknown)))
             (%#call (%#ref raise) (%#quote stop))))
         (let* ((graph (lower-flow-graph
                       '(%#if (%#quote #t) (%#quote yes) (%#ref unreachable))))
                (analysis (analyze-flow-graph graph [] expression-flow-transfer
                                             expression-flow-split normal-path-join)))
           (check (flow-analysis-normal analysis) => [])
           (for-each
             (lambda ((block : flow-block))
               (when (equal? (syntax->datum block.expression) '(%#ref unreachable))
                 (check (hash-get (flow-analysis-entries analysis) block.id) => #f)))
             (flow-graph-blocks graph))))))
    (test-case "joins visit their continuation once"
      (with-flow-types
       (lambda ()
         (let ((visits 0)
               (graph (lower-flow-graph
                       `(%#begin
                         (%#if (%#ref flag) ,(flow-guard 'fixnum?) ,(flow-guard 'fixnum?))
                         (%#ref value)))))
           (let (analysis
                 (analyze-flow-graph graph []
                   (lambda (expr path)
                     (when (equal? (syntax->datum expr) '(%#ref value))
                       (set! visits (+ visits 1)))
                     (expression-flow-transfer expr path))
                   expression-flow-split normal-path-join))
             (check visits => 1)
             (check (optimizer-type-expression (agetq 'value (flow-analysis-normal analysis)))
                    => 'fixnum::t))))))
    (test-case "unreachable input and malformed graphs do not invoke transfers"
      (let ((visits 0) (graph (lower-flow-graph '(%#quote value))))
        (def (transfer expr path) (set! visits (+ visits 1)) path)
        (def (split expr path) (values path path))
        (let (analysis (analyze-flow-graph graph #f transfer split normal-path-join))
          (check (flow-analysis-normal analysis) => #f)
          (check (hash-length (flow-analysis-entries analysis)) => 0))
        (check-exception
          (analyze-flow-graph (make-flow-graph 0 []) [] transfer split normal-path-join)
          CompilerBug?)
        (check visits => 0)))))
