(import :std/test :gerbil/expander
        (only-in :gerbil/runtime/table raw-table-ref)
        :gerbil/compiler/base :gerbil/compiler/optimize-ann)
(export annotation-lookup-test)

(module TerminalVisibility
  (export early-head late-head)
  (module Before
    (export early-head)
    (def (early-head x) (car x)))
  (def (car x) 'parent)
  (module After
    (export late-head)
    (def (late-head x) (car x)))
  (import Before After))
(import TerminalVisibility)

(def (with-block-context thunk)
  (parameterize ((current-compile-symbol-table (make-symbol-table)))
    (thunk)))

(def (test-block id answer)
  `(,id restart: (%#lambda () (%#quote ,answer)) ()))

(def (test-block-call id blocks)
  (syntax->datum
   (optimize-match-block `(%#call (%#ref ,id)) [] [] blocks)))

(def annotation-lookup-test
  (test-suite "annotation block runtime names"
    (test-case "distinct gensyms with identical printed names get stable runtime names"
      (with-block-context
       (lambda ()
         (let* ((a (string->uninterned-symbol "b15562"))
                (b (string->uninterned-symbol "b15562"))
                (c (string->uninterned-symbol "b15562_"))
                (ids (map generate-runtime-gensym-reference [a b c])))
           (check (memq (car ids) (cdr ids)) => #f)
           (check (eq? (cadr ids) (caddr ids)) => #f)
           (check (map generate-runtime-gensym-reference [c b a]) => (reverse ids))))))

    (test-case "same spelling in distinct lexical scopes stays distinct"
      (with-block-context
       (lambda ()
         (let ((first (let (label #f) (quote-syntax label)))
               (second (let (label #f) (quote-syntax label))))
           (check (runtime-identifier=? first second) => #f)
           (let (blocks (list (test-block first 'first) (test-block second 'second)))
             (check (test-block-call first blocks) => '(%#quote first))
             (check (test-block-call second blocks) => '(%#quote second)))))))
    (test-case "a nested module sees the parent bindings present at its definition"
      (check (early-head '(original)) => 'original)
      (check (late-head '(original)) => 'parent))
    (test-case "inspecting a shared quote leaves later expansions free to resolve it"
      (with-block-context
       (lambda ()
         (let* ((parent (make-local-context))
                (child (make-local-context parent))
                (id (core-quote-syntax 'value #f child [])))
           (core-bind-runtime-reference! 'value 'outer #f 0 parent)
           (let* ((outer (resolve-identifier id))
                  (early (core-quote-runtime-ref id id)))
             (core-bind-runtime-reference! 'value 'inner #f 0 child)
             (let (late (core-quote-runtime-ref id id))
               (check (binding-id (resolve-identifier id)) => 'inner)
               (check (resolve-identifier early) => outer)
               (check (generate-runtime-binding-id id) => 'inner)
               (check (generate-runtime-binding-id early) => 'outer)
               (check (generate-runtime-binding-id late) => 'inner)))))))
    (test-case "a sealed identifier can name different bindings at successive phases"
      (with-block-context
       (lambda ()
         (let* ((ctx (make-local-context))
                (id (core-quote-syntax 'value #f ctx [])))
           (core-bind-runtime-reference! 'value 'runtime-value #f 0 ctx)
           (core-bind-runtime-reference! 'value 'syntax-value #f 1 ctx)
           (check (generate-runtime-binding-id id) => 'runtime-value)
           (parameterize ((current-expander-phi 1))
             (check (generate-runtime-binding-id id) => 'syntax-value))
           (check (generate-runtime-binding-id (core-quote-syntax 'value #f ctx []))
                  => 'runtime-value)))))
    (test-case "lifting a fresh name preserves existing resolutions and rejects rebinding"
      (with-block-context
       (lambda ()
         (parameterize ((current-expander-context (make-local-context)))
           (let ((id (core-quote-syntax 'cache-probe))
                 (other (core-quote-syntax 'cache-other)))
             (check (compile-resolve-identifier id) => #f)
             (compile-bind-runtime! id)
             (let (binding (compile-resolve-identifier id))
               (compile-bind-runtime! other)
               (check (raw-table-ref (symbol-table-resolutions (current-compile-symbol-table))
                                     (core-quote-syntax 'cache-probe) #f)
                      => binding)
               (check (with-catch CompilerBug? (lambda () (compile-bind-runtime! id) #f))
                      => #t)))))))
    (test-case "runtime aliases preserve first-match order"
      (with-block-context
       (lambda ()
         (let* ((id (let (label #f) (quote-syntax label)))
                (alias (identifier-symbol id)))
           (check (runtime-identifier=? id alias) => #t)
           (check (test-block-call alias (list (test-block id 'first)
                                               (test-block alias 'second)))
                  => '(%#quote first))
           (check (test-block-call id (list (test-block alias 'first)
                                            (test-block id 'second)))
                  => '(%#quote first))))))
    (test-case "missing targets and separate candidate sets"
      (with-block-context
       (lambda ()
         (check (test-block-call 'missing []) => '(%#call (%#ref missing)))
         (check (test-block-call 'missing (list (test-block 'target 'value)))
                => '(%#call (%#ref missing)))
         (check (test-block-call 'target (list (test-block 'target 'first)))
                => '(%#quote first))
         (check (test-block-call 'target (list (test-block 'target 'second)))
                => '(%#quote second)))))
    (test-case "finding a nonlinear block does not inline it"
      (with-block-context
       (lambda ()
         (check
           (test-block-call 'target
             '((target restart:
                (%#lambda () (%#letrec-values () (%#quote value))) ())))
           => '(%#call (%#ref target))))))))
