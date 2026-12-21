;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; from the structs of ./parser to the code of a Gerbil module
;;;
;;; Names
;;;
;;; A variable of JavaScript is the variable of Gerbil with the same name. The forms and
;;; procedures in the result all start with js%, as the prelude exports them. Neither these nor
;;; the variables that are made here, such as %k1, can be names in JavaScript, so nothing in a
;;; program can clash with them.
;;;
;;; Statements
;;;
;;; There are no continuations for `return`, `break` and `continue`. A statement is compiled
;;; together with `next`, the code for what comes after it, which is in tail position. So `return`
;;; only leaves `next` out, and `break` is the `next` of the loop. As it can be needed in more
;;; than one place, `next` is always small, and has no names that a program can have: when there
;;; is more to do, it's a call of a procedure that was bound before.
(import :std/error
        (only-in :gerbil/expander raise-syntax-error)
        (only-in :gerbil/expander/ast AST? AST-e make-AST)
        (only-in :std/list/list append-map)
        ./parser
        ./types
        (only-in :std/text/parser/base location-line location-col)
        (only-in ./object string->key name->string)
        (only-in ./operator normalize to-key))
(export compile-module module-namespaces current-source-path at-location)

(def current-source-path (make-parameter #f))

;;; what is around a piece of code

;; `return` takes the code of the value, and gives the code that returns it. `breaks` and
;; `continues` are lists of (label . code), where #f is for those without a label. `unset` are
;; the variables to check before use, `constants` those that can't be assigned, and `namespaces`
;; those of an `import * as`. `coroutine?` is async, generator or async-generator if there's a
;; co%, and `derived?` is whether `this` has to be checked. `types` is for the next part.
(defstruct context (return breaks continues unset constants namespaces coroutine? derived? types)
  final: #t)

(defrule (context-with ctx (slot value) ...)
  (let (new (struct-copy ctx))
    (slot-set! new 'slot value) ...
    new))

(def (new-context)
  (make-context identity [] [] [] [] [] #f #f []))

(def (function-context (ctx : context) coroutine? (derived? #f))
  (context-with ctx (return identity) (breaks []) (continues [])
                (coroutine? coroutine?) (derived? derived?)))

;; for code where each way out has to do something first, such as in a `try`
(def (wrap-exits (ctx : context) wrap)
  (def (wrap-all exits)
    (map (lambda (exit) (cons (car exit) (wrap (cdr exit)))) exits))
  (context-with ctx
                (return (lambda (value)
                          (let (v (fresh "r"))
                            `(js%let ((,v ,value)) ,(wrap (ctx.return v))))))
                (breaks (wrap-all ctx.breaks))
                (continues (wrap-all ctx.continues))))

;; the context for code where `names` are new variables
(def (declare-names (ctx : context) names (unset []) (constants []))
  (context-with ctx
                (unset (append unset (remove-all names ctx.unset)))
                (constants (append constants (remove-all names ctx.constants)))
                (namespaces (remove-all names ctx.namespaces))
                (types (filter (lambda (p) (not (memq (car p) names))) ctx.types))))

(def (remove-all names lst)
  (if (null? lst) lst (filter (lambda (x) (not (memq x names))) lst)))

(def fresh-counter 0)
(def (fresh (prefix "v"))
  (set! fresh-counter (1+ fresh-counter))
  (string->symbol (string-append "%" prefix (number->string fresh-counter))))

(def VOID '(js%void))

;; The names that are used for more than a call. A function with another name doesn't need a
;; description, and without one Gambit knows all its calls. It's #f when nothing is known.
(def value-names (make-parameter #f))
(def (value-name? name)
  (or (not (value-names)) (hash-get (value-names) name)))
(def (find-value-names x)
  (let (names (make-hash-table-eq))
    (def (visit node)
      (cond
       ((IdentifierReference? node) (hash-put! names (IdentifierReference-name node) #t) #f)
       ((and (CallExpression? node) (IdentifierReference? (CallExpression-callee node)))
        (walk visit (CallExpression-arguments node))
        #f)
       (else #t)))
    (walk visit x)
    names))

(def (delete-duplicates lst)
  (let loop ((rest lst) (seen []))
    (match rest
      ([x . rest] (loop rest (if (memq x seen) seen [x . seen])))
      (else (reverse seen)))))

;;; errors, and the location of code

(def (at-location location code)
  (let (path (current-source-path))
    (if path
      (make-AST code (##make-locat (##path->container path)
                                   (##make-filepos (location-line location) (location-col location) 0)
                                   #f))
      code)))

(def (at node code)
  (at-location (Node-start node) code))

(def (unsupported node what)
  (raise-syntax-error #f (string-append what " isn't supported yet") (at node (car (Node->list node)))))

;;; what is in a tree

(defrule (function-node? x)
  (Function? x))

(def (declaration-function? x)
  (or (FunctionDeclaration? x) (GeneratorDeclaration? x)
      (AsyncFunctionDeclaration? x) (AsyncGeneratorDeclaration? x)))

(def (arrow? x)
  (or (ArrowFunction? x) (AsyncArrowFunction? x)))

;; `types` of variables are from types.ss. The new ones among `names`, which get a value where they're
;; declared, are the ones that all assignments in `scope` have.
(def (declare-types (ctx : context) names scope)
  (if (null? names)
    ctx
    (context-with ctx (types (append (infer-types names scope ctx.types) ctx.types)))))
(def (type-of x (ctx : context))
  (expression-type x (lambda (name)
                       (and (not (memq name ctx.unset))
                            (cond ((assq name ctx.types) => cdr) (else #f))))))

;; all the names that are used in `x`. It's more than the free variables, which is safe for what
;; it's for.
(def (referenced-names x (names (make-hash-table-eq)))
  (walk (lambda (node)
          (when (IdentifierReference? node)
            (hash-put! names (IdentifierReference-name node) #t))
          #t)
        x)
  names)

;; whether (test node) is true for a node in `x`, but not in a function or class with a `this` of
;; its own
(def (contains? x test)
  (let/cc return
    (walk (lambda (node)
            (cond
             ((test node) (return #t))
             ((Class? node)
              (walk (lambda (node) (when (test node) (return #t)) #t)
                    [(Class-heritage node)
                     (filter ComputedPropertyName?
                             (map (lambda (e)
                                    (cond
                                     ((MethodDefinition? e) (Function-name e))
                                     ((FieldDefinition? e) (FieldDefinition-name e))
                                     (else #f)))
                                  (Class-elements node)))
                     ...])
              #f)
             ((function-node? node) (arrow? node))
             (else #t)))
          x)
    #f))

(def (uses-this? (f : Function))
  (contains? [f.parameters f.body]
             (lambda (x) (or (This? x) (SuperProperty? x) (SuperCall? x)))))

(def (uses-super? (f : Function))
  (contains? [f.parameters f.body] SuperProperty?))

(def (uses-new-target? (f : Function))
  (contains? [f.parameters f.body] NewTarget?))

(def (uses-arguments? (f : Function))
  (contains? [f.parameters f.body]
             (lambda (x) (and (IdentifierReference? x) (eq? (IdentifierReference-name x) 'arguments)))))

;; whether a `return`, `break` or `continue` in `x` goes out of it
(def (escapes? x)
  (let/cc return
    (let visit ((x x) (break? #f) (continue? #f) (labels []))
      (def (label-inside? label)
        (memq (LabelIdentifier-name label) labels))
      (def (visit-children x break? continue? labels)
        (for-each-child (cut visit <> break? continue? labels) x))
      (cond
       ((or (function-node? x) (Class? x)) (void))
       ((ReturnStatement? x) (return #t))
       ((BreakStatement? x)
        (let (label (BreakStatement-label x))
          (unless (if label (label-inside? label) break?) (return #t))))
       ((ContinueStatement? x)
        (let (label (ContinueStatement-label x))
          (unless (if label (label-inside? label) continue?) (return #t))))
       ((loop-statement? x) (visit-children x #t #t labels))
       ((SwitchStatement? x) (visit-children x #t continue? labels))
       ((LabelledStatement? x)
        (visit-children x break? continue?
                        [(LabelIdentifier-name (LabelledStatement-label x)) . labels]))
       ((Node? x) (visit-children x break? continue? labels))))
    #f))

(def (loop-statement? x)
  (or (ForStatement? x) (ForInStatement? x) (ForOfStatement? x)
      (WhileStatement? x) (DoWhileStatement? x)))

;; 8.2.1 BoundNames
(def (bound-names x)
  (cond
   ((BindingIdentifier? x) [(BindingIdentifier-name x)])
   ((ObjectBindingPattern? x)
    (append (append-map bound-names (ObjectBindingPattern-properties x))
            (bound-names (ObjectBindingPattern-rest x))))
   ((ArrayBindingPattern? x)
    (append (append-map bound-names (ArrayBindingPattern-elements x))
            (bound-names (ArrayBindingPattern-rest x))))
   ((BindingProperty? x) (bound-names (BindingProperty-element x)))
   ((BindingElement? x) (bound-names (BindingElement-target x)))
   ((BindingRestElement? x) (bound-names (BindingRestElement-target x)))
   (else [])))

;; 8.2.6 VarDeclaredNames, without the functions
(def (var-names x)
  (let (names [])
    (walk (lambda (node)
            (cond
             ((or (function-node? node) (Class? node)) #f)
             ((VariableDeclaration? node)
              (for-each (lambda (name) (unless (memq name names) (set! names [name . names])))
                        (bound-names (VariableDeclaration-target node)))
              #f)
             (else #t)))
          x)
    (reverse names)))

;;; functions

;; The description of a function, for `described` in object.ss. `new` works for #t, and for a
;; generator it's only a name.
(def (function-info (f : Function) name)
  (function-info* name (expected-arguments f)
                  (cond
                   ((coroutine-kind f) #f)
                   (else (or (FunctionDeclaration? f) (FunctionExpression? f))))))
(def (function-info* name length constructor?)
  `(js%quote ,(vector #f (name->string (or name "")) length (and constructor? #t) (fresh "i"))))

;; 15.1.5 ExpectedArgumentCount
(def (expected-arguments (f : Function))
  (let loop ((ps f.parameters) (n 0))
    (match ps
      ([(? BindingElement? p) . ps] (if (BindingElement-initializer p) n (loop ps (1+ n))))
      (else n))))

(def (coroutine-kind (f : Function))
  (def (method? kind) (and (MethodDefinition? f) (eq? (MethodDefinition-kind f) kind)))
  (cond
   ((or (AsyncFunctionDeclaration? f) (AsyncFunctionExpression? f) (AsyncArrowFunction? f) (method? 'async)) 'async)
   ((or (GeneratorDeclaration? f) (GeneratorExpression? f) (method? 'generator)) 'generator)
   ((or (AsyncGeneratorDeclaration? f) (AsyncGeneratorExpression? f) (method? 'async-generator)) 'async-generator)
   (else #f)))

;; For a binding of the name to a function: the lambda itself, so that Gambit knows it, and a list
;; with the code for the description, if it's needed.
(def (split-described name code (needed? (value-name? name)))
  (match code
    (['js%described (and fn ['js%lambda . _]) info]
     (values fn (if needed? [['js%described name info]] [])))
    (else (values code []))))

;; around `body`, for function declarations
(def (bind-functions functions ctx more body)
  (let loop ((fs functions) (bindings []) (descriptions []))
    (match fs
      ([f . fs]
       (let* ((name (function-name f)) ((values code description) (split-described name (compile-function-value f ctx))))
         (loop fs [[name code] . bindings] (append description descriptions))))
      (else
       `(js%letrec* (,@(reverse bindings) ,@more) ,@(reverse descriptions) ,body)))))

;; the same for a definition in a module
(def (define-forms name code)
  (let ((values code description) (split-described name code #t))
    `((js%def ,name ,code) ,@description)))

(def (parameter-names (f : Function))
  (append-map bound-names f.parameters))

;; The code of the procedure. `first` are the parameters before those of the program, such as
;; `this`, and `wrap` gets the code of the body.
(def (compile-function (f : Function) (ctx : context) (first []) (wrap identity) (derived? #f))
  (let* ((coroutine? (coroutine-kind f))
         (arguments? (and (not (arrow? f)) (uses-arguments? f)))
         (derived? (if (arrow? f) ctx.derived? derived?))
         (names (parameter-names f))
         (inner (declare-names (function-context ctx coroutine? derived?) names))
         (inner (if (eq? coroutine? 'async-generator)
                  ;; 14.10.1: “If GetGeneratorKind() is async, set exprValue to ? Await(exprValue)”
                  (context-with inner (return (lambda (value) (compile-await value inner))))
                  inner)))
    (let* (((values formals rest bindings)
            (if arguments?
              (values [] 'args% [['arguments '(js%list->array args%)] (argument-bindings f.parameters inner) ...])
              (compile-parameters f.parameters inner)))
           (body (compile-body f names inner))
           (bind (lambda (body) (if (null? bindings) body `(js%let* ,bindings ,body))))
           ;; an error in the parameters of an async function is for its promise, and one of a
           ;; generator for the caller
           (body (if (memq coroutine? '(generator async-generator)) body (bind body)))
           (body (case coroutine?
                   ((async)     `(js%run-async (js%lambda (co%) ,body)))
                   ((generator) `(js%new-generator (js%lambda (co%) ,body)))
                   ((async-generator) `(js%new-async-generator (js%lambda (co%) ,body)))
                   (else body)))
           (body (if (memq coroutine? '(generator async-generator)) (bind body) body)))
      `(js%lambda (,@first ,@(map (lambda (name) `(,name ,VOID)) formals) . ,rest) ,(wrap body)))))

;; The list of parameters, the variable for more arguments, and bindings for what isn't only a name
(def (compile-parameters parameters ctx)
  (let loop ((rest parameters) (formals []) (bindings []))
    (def (finish tail bindings)
      (values (reverse formals) tail bindings))
    (match rest
      ([] (finish '_% bindings))
      ([(? BindingRestElement? p) . _]
       (finish 'rest%
               (append bindings
                       (pattern-bindings (BindingRestElement-target p) '(js%list->array rest%) ctx))))
      ([p . rest]
       (using (p :- BindingElement)
         (if (and (BindingIdentifier? p.target) (not p.initializer))
           (loop rest [(BindingIdentifier-name p.target) . formals] bindings)
           (let (v (fresh "p"))
             (loop rest [v . formals]
                   (append bindings (parameter-bindings p v (append-map bound-names rest) ctx))))))))))

;; In an initializer, this parameter and the ones after it have no value yet
(def (parameter-bindings (p : BindingElement) value later ctx)
  (let (early (if p.initializer
                (let (names (append (bound-names p.target) later))
                  (filter (cut memq <> names) (direct-names p.initializer)))
                []))
    (if (null? early)
      (pattern-bindings p value ctx)
      (pattern-bindings p.target
                        `(js%default ,value
                                     (js%let ,(map (lambda (name) [name 'js%unset]) early)
                                       ,(compile-named p.initializer (target-name p.target)
                                                       (declare-names ctx early early))))
                        ctx))))

;; the names that are used when `x` is evaluated, so not those in its functions
(def (direct-names x)
  (let (names [])
    (walk (lambda (node)
            (cond
             ((or (function-node? node) (Class? node)) #f)
             ((IdentifierReference? node)
              (unless (memq (IdentifierReference-name node) names)
                (set! names [(IdentifierReference-name node) . names]))
              #f)
             (else #t)))
          x)
    names))

;; the same when all arguments are in a list, for `arguments`
(def (argument-bindings parameters ctx)
  (let loop ((rest parameters) (i 0))
    (match rest
      ([] [])
      ([(? BindingRestElement? p) . _]
       (pattern-bindings (BindingRestElement-target p) `(js%list->array (js%arguments-after args% ,i)) ctx))
      ([p . rest]
       (append (if (BindingElement-initializer p)
                 (let (v (fresh "p"))
                   [[v `(js%argument-ref args% ,i)] (parameter-bindings p v (append-map bound-names rest) ctx) ...])
                 (pattern-bindings p `(js%argument-ref args% ,i) ctx))
               (loop rest (1+ i)))))))

(def (compile-body (f : Function) parameters (ctx : context))
  (if (FunctionBody? f.body)
    (let* ((statements (FunctionBody-statements f.body))
           (functions (map function-name (filter declaration-function? statements)))
           (vars (remove-all (append parameters functions) (var-names statements)))
           (direct (direct-vars statements vars))
           (hoisted (remove-all direct vars))
           (body (compile-statements statements VOID (declare-names ctx vars) direct)))
      (if (null? hoisted)
        body
        `(js%let ,(map (lambda (name) [name VOID]) hoisted) ,body)))
    (compile-expression f.body ctx)))

(def (function-name f)
  (BindingIdentifier-name (Function-name f)))

;; Those of `vars` that can be bound where they're declared, like a `let`: it's once, not in
;; another statement, and nothing before it uses the name.
(def (direct-vars statements vars)
  (if (null? vars)
    []
    (let ((seen (referenced-names (filter declaration-function? statements)))
          (counts (make-hash-table-eq)))
      (walk (lambda (node)
              (cond
               ((or (function-node? node) (Class? node)) #f)
               ((VariableDeclaration? node)
                (for-each (cut hash-update! counts <> 1+ 0) (bound-names (VariableDeclaration-target node)))
                #f)
               (else #t)))
            statements)
      (let loop ((rest statements) (direct []))
        (match rest
          ([] direct)
          ([(? VariableStatement? s) . rest]
           (let each ((ds (VariableStatement-declarations s)) (direct direct))
             (match ds
               ([] (loop rest direct))
               ([d . ds]
                (referenced-names d seen)
                (each ds
                      (append (filter (lambda (name)
                                        (and (eqv? (hash-get counts name) 1)
                                             (not (hash-get seen name))
                                             (memq name vars)))
                                      (bound-names (VariableDeclaration-target d)))
                              direct))))))
          ([s . rest]
           (referenced-names s seen)
           (loop rest direct)))))))

;;; patterns
;;;
;;; A pattern becomes a list of bindings for let*, in the order of evaluation. One that only has
;;; an effect is for the name %_.

(def (effect code) ['%_ code])

;; whether the code can't throw, except by a step of the iterator `it`, which is finished then
(def (safe? code it)
  (or (simple-code? code)
      (match code
        ([(or 'js%next-or-undefined 'js%rest->array) x] (eq? x it))
        ([(or 'js%default 'js%set!) . rest] (andmap (cut safe? <> it) rest))
        (else #f))))

;; `leaf` takes a target that isn't a pattern and the code of its value, and returns a binding
(def (destructure target value ctx leaf)
  (def (element target initializer value)
    (destructure target
                 (if initializer `(js%default ,value ,(compile-named initializer (target-name target) ctx)) value)
                 ctx leaf))
  (def (object properties rest)
    (let (source (fresh "o"))
      (let loop ((ps properties) (bindings [[source value] (effect `(js%check-object ,source))]) (keys []))
        (match ps
          ([] (append bindings
                      (if rest
                        (destructure rest `(js%rest-properties ,source ,@(reverse keys)) ctx leaf)
                        [])))
          ([p . ps]
           (let* (((values key initializer target) (property p))
                  (constant? (or (not (pair? key)) (eq? (car key) 'js%quote)))
                  (k (if constant? key (fresh "k"))))
             (loop ps
                   (append bindings
                           (if constant? [] [[k key]])
                           (element target initializer (get-code source k)))
                   [k . keys])))))))
  ;; the key, the initializer and the target
  (def (property p)
    (cond
     ((BindingProperty? p)
      (using (e (BindingProperty-element p) :- BindingElement)
        (values (compile-key (BindingProperty-name p) ctx) e.initializer e.target)))
     ((AssignmentProperty? p)
      (using (e (AssignmentProperty-element p) :- AssignmentElement)
        (values (compile-key (AssignmentProperty-name p) ctx) e.initializer e.target)))
     ((BindingElement? p)
      (let (target (BindingElement-target p))
        (values `(js%quote ,(BindingIdentifier-name target)) (BindingElement-initializer p) target)))
     (else
      (let (target (AssignmentElement-target p))
        (values `(js%quote ,(IdentifierReference-name target)) (AssignmentElement-initializer p) target)))))
  (def (array elements rest)
    (let (it (fresh "it"))
      ;; an error between the steps stops the iterator
      (def (closing binding)
        (with ([name code] binding)
          (if (safe? code it) binding [name `(js%stopping ,it ,code)])))
      (append [[it `(js%iterate ,value)]]
              (append-map
               (lambda (e)
                 (cond
                  ((not e) [(effect `(js%next-value ,it))])
                  ((BindingElement? e)
                   (map closing
                        (element (BindingElement-target e) (BindingElement-initializer e)
                                 `(js%next-or-undefined ,it))))
                  (else
                   (map closing
                        (element (AssignmentElement-target e) (AssignmentElement-initializer e)
                                 `(js%next-or-undefined ,it))))))
               elements)
              (if rest
                (map closing (destructure rest `(js%rest->array ,it) ctx leaf))
                [(effect `(js%stop! ,it))]))))
  (cond
   ((BindingElement? target)
    (element (BindingElement-target target) (BindingElement-initializer target) value))
   ((ObjectBindingPattern? target)
    (object (ObjectBindingPattern-properties target) (ObjectBindingPattern-rest target)))
   ((ObjectAssignmentPattern? target)
    (object (ObjectAssignmentPattern-properties target) (ObjectAssignmentPattern-rest target)))
   ((ArrayBindingPattern? target)
    (array (ArrayBindingPattern-elements target) (ArrayBindingPattern-rest target)))
   ((ArrayAssignmentPattern? target)
    (array (ArrayAssignmentPattern-elements target) (ArrayAssignmentPattern-rest target)))
   (else
    [(leaf target value)])))

;; for new variables
(def (pattern-bindings target value ctx)
  (destructure target value ctx
               (lambda (target value) [(BindingIdentifier-name target) value])))

;; for variables that are there, and other targets of an assignment
(def (pattern-assignments target value ctx)
  (destructure target value ctx
               (lambda (target value) (effect (compile-assign target value ctx)))))

;; the assignment of the code `value` to a target
(def (compile-assign target value (ctx : context))
  (cond
   ((BindingIdentifier? target)
    `(js%set! ,(BindingIdentifier-name target) ,value))
   ((IdentifierReference? target)
    (assign-variable target value ctx))
   ((or (ObjectAssignmentPattern? target) (ArrayAssignmentPattern? target)
        (ObjectBindingPattern? target) (ArrayBindingPattern? target))
    `(js%let* ,(pattern-assignments target value ctx) ,VOID))
   (else
    (with-reference target ctx (lambda (ref set) (set value))))))

(def (assign-variable (target : IdentifierReference) value (ctx : context))
  (if (memq target.name ctx.constants)
    `(js%begin ,value (js%assign-constant (js%quote ,target.name)))
    (begin
      (note-assigned! target.name)
      `(js%set! ,(at target target.name) ,value))))

;; The names that a module assigns, in a box. Gerbil doesn't assign imported names, and the builtins
;; are imported, so `own-global` gives the module a variable for such a builtin.
(def assigned-names (make-parameter #f))
(def (note-assigned! name)
  (let (names (assigned-names))
    (unless (memq name (unbox names))
      (set-box! names (cons name (unbox names))))))

;; Calls (f ref set) for an assignment that also reads the target. `ref` is the code of the
;; value, `set` takes the code of the new one, and the object and the key are evaluated once.
(def (with-reference target (ctx : context) f)
  (cond
   ((IdentifierReference? target)
    (f (compile-expression target ctx)
       (lambda (value) (assign-variable target value ctx))))
   ((MemberExpression? target)
    (let* ((object (fresh "o"))
           (property (MemberExpression-property target))
           (key (if (ComputedPropertyName? property) (fresh "k") #f)))
      `(js%let* ((,object ,(compile-expression (MemberExpression-object target) ctx))
                 ,@(if key
                     [[key (compile-expression (ComputedPropertyName-expression property) ctx)]]
                     []))
         ,(cond
           ((PrivateIdentifier? property)
            (let (name (private-name property))
              (f (site-code 'js%cached-private-get object name)
                 (lambda (value) (site-code 'js%cached-private-set! object name value)))))
           (key
            (f `(js%get-index ,object ,key)
               (lambda (value) `(js%put-index! ,object ,key ,value))))
           (else
            (let (key `(js%quote ,(IdentifierName-name property)))
              (f (get-code object key)
                 (lambda (value) (put-code object key value)))))))))
   ((SuperProperty? target)
    (let (key (compile-property (SuperProperty-property target) ctx))
      (f (super-get-code key ctx)
         (lambda (value) (put-code (compile-this ctx) key value)))))
   ((ParenthesizedExpression? target)
    (with-reference (ParenthesizedExpression-expression target) ctx f))
   (else
    (raise-syntax-error #f "this can't be assigned to" (at target 'target)))))

;;; statements

;; The statements of a block or function, where `direct` are the `var`s to bind here.
(def (compile-statements statements next (ctx : context) (direct []))
  (let* ((functions (filter declaration-function? statements))
         ((values names unset constants) (lexical-names statements functions))
         (function-names (map function-name functions))
         (ctx (declare-names ctx (append function-names names) unset constants))
         (body (compile-sequence statements next ctx (remove-all unset (append names direct)))))
    (let* ((body (if (null? functions)
                   body
                   (bind-functions functions ctx [] body)))
           (body (if (null? unset)
                   body
                   `(js%let ,(map (lambda (name) [name 'js%unset]) unset) ,body))))
      body)))

;; 8.2.4 LexicallyDeclaredNames, those of them that can be used before their declaration ran, and
;; the constants
(def (lexical-names statements functions)
  (let ((seen (referenced-names functions)) (names []) (unset []) (constants []))
    (def (declare! new value)
      (let (own (and value (not (function-value? value)) (referenced-names value)))
        (for-each (lambda (name)
                    (set! names [name . names])
                    (when (or (hash-get seen name) (and own (hash-get own name)))
                      (set! unset [name . unset])))
                  new)))
    (for-each
     (lambda (s)
       (cond
        ((LexicalDeclaration? s)
         (for-each (lambda (b)
                     (using (b :- LexicalBinding)
                       (let (new (bound-names b.target))
                         (declare! new (if (BindingIdentifier? b.target) b.initializer b))
                         (when (eq? (LexicalDeclaration-kind s) 'const)
                           (set! constants (append new constants))))
                       (referenced-names b seen)))
                   (LexicalDeclaration-bindings s)))
        ((ClassDeclaration? s)
         (declare! (bound-names (Class-name s)) #f)
         (referenced-names s seen))
        (else
         (referenced-names s seen))))
     statements)
    (values names unset constants)))

;; whether evaluating it doesn't use any variable yet
(def (function-value? x)
  (and x (function-node? x)))

;; `direct` are the names to bind where they're declared
(def (compile-sequence statements next (ctx : context) direct)
  (match statements
    ([] next)
    ([s . rest]
     (def (compile-rest (ctx ctx)) (compile-sequence rest next ctx direct))
     (def (compile-declared ds lexical?)
       (let* ((names (filter (cut memq <> direct) (append-map bound-names (map car ds))))
              (ctx (declare-types ctx names statements)))
         (compile-declarations ds lexical? direct ctx (cut compile-rest ctx))))
     (cond
      ((declaration-function? s) (compile-rest))
      ((EmptyStatement? s) (compile-rest))
      ((put-group statements ctx)
       => (lambda (group)
            `(js%begin ,(car group)
                       ,(if (null? (cdr group)) next (compile-sequence (cdr group) next ctx direct)))))
      ((LexicalDeclaration? s)
       (compile-declared (map (lambda (b) (cons (LexicalBinding-target b) (LexicalBinding-initializer b)))
                              (LexicalDeclaration-bindings s))
                         #t))
      ((VariableStatement? s)
       (compile-declared (map (lambda (b) (cons (VariableDeclaration-target b) (VariableDeclaration-initializer b)))
                              (VariableStatement-declarations s))
                         #f))
      ((ClassDeclaration? s)
       (let ((name (BindingIdentifier-name (Class-name s))) (value (compile-class s ctx)))
         (if (memq name direct)
           `(js%let ((,name ,value)) ,(compile-rest))
           `(js%begin (js%set! ,name ,value) ,(compile-rest)))))
      ((not (escapes? s))
       (let (code (compile-statement s VOID ctx))
         (if (and (null? rest) (equal? next VOID))
           `(js%begin ,code ,VOID)
           `(js%begin ,code ,(compile-rest)))))
      ((null? rest)
       (compile-statement s next ctx))
      (else
       (let (k (fresh "k"))
         `(js%let ((,k (js%lambda () ,(compile-rest))))
            ,(compile-statement s [k] ctx))))))))

;; Statements such as `this.a = 1; this.b = x;`, if there are at least two at the start, as
;; (code . other statements), or #f. The values can't do anything, so the object can be checked once.
(def (put-group statements ctx)
  (def (assignment s)
    (let (e (and (ExpressionStatement? s) (ExpressionStatement-expression s)))
      (and (AssignmentExpression? e)
           (eq? (AssignmentExpression-operator e) '=)
           (MemberExpression? (AssignmentExpression-target e))
           (IdentifierName? (MemberExpression-property (AssignmentExpression-target e)))
           e)))
  (def (key-of e)
    (IdentifierName-name (MemberExpression-property (AssignmentExpression-target e))))
  (def (object-of e)
    (let (object (MemberExpression-object (AssignmentExpression-target e)))
      (cond
       ((This? object) #t)
       ((IdentifierReference? object) (IdentifierReference-name object))
       (else #f))))
  (let* ((first (assignment (car statements))) (object (and first (object-of first))))
    (and object
         (let loop ((rest statements) (keys []) (codes []) (bindings []))
           (let* ((e (and (pair? rest) (assignment (car rest))))
                  (key (and e (eq? (object-of e) object) (key-of e)))
                  (value (and key (not (eq? key 'length)) (not (memq key keys))
                              (AssignmentExpression-value e))))
             (cond
              ((and value (makes-object? value))
               (let (name (fresh "v"))
                 (loop (cdr rest) [key . keys] [name . codes]
                       [[name (compile-expression value ctx)] . bindings])))
              ((and value (pure-value value ctx))
               => (lambda (code) (loop (cdr rest) [key . keys] [code . codes] bindings)))
              ((and (pair? keys) (pair? (cdr keys)))
               (let ((keys (reverse keys)) (codes (reverse codes)))
                 (cons `(js%let ,(reverse bindings)
                          (js%cached-put-all!
                           ,(new-site)
                           ,(compile-expression
                             (MemberExpression-object (AssignmentExpression-target first)) ctx)
                           (js%quote ,keys) ,(length keys)
                           ,@(map (lambda (i key code) [i `(js%quote ,key) (new-site) code])
                                  (iota (length keys)) keys codes)))
                       rest)))
              (else #f)))))))

;; a function, or an empty array or object
(def (makes-object? x)
  (or (function-value? x)
      (and (ArrayLiteral? x) (null? (ArrayLiteral-elements x)))
      (and (ObjectLiteral? x) (null? (ObjectLiteral-properties x)))))

;; the code of `x` if that's a literal, a variable, or a calculation with numbers, and otherwise #f
(def (pure-value x ctx)
  (and (let/cc return
         (walk (lambda (node)
                 (or (NumericLiteral? node) (StringLiteral? node) (BooleanLiteral? node) (NullLiteral? node)
                     (IdentifierReference? node) (ParenthesizedExpression? node)
                     (BinaryExpression? node) (UnaryExpression? node)
                     (return #f)))
               x)
         #t)
       (let (code (compile-expression x ctx))
         (and (pure-code? code) code))))

;; `declarations` are (target . initializer)
(def (compile-declarations declarations lexical? direct ctx compile-rest)
  (let loop ((ds declarations))
    (match ds
      ([] (compile-rest))
      ([[target . initializer] . ds]
       (let* ((name (and (BindingIdentifier? target) (BindingIdentifier-name target)))
              (direct? (andmap (cut memq <> direct) (bound-names target)))
              (value (cond
                      (initializer (compile-named initializer name ctx))
                      (else VOID))))
         (cond
          ((and name direct?)
           (if (function-value? initializer)
             (let ((values value description) (split-described name value))
               `(js%letrec* ((,name ,value)) ,@description ,(loop ds)))
             `(js%let ((,name ,value)) ,(loop ds))))
          (direct?
           `(js%let* ,(pattern-bindings target value ctx) ,(loop ds)))
          ;; `var a` without a value does nothing
          ((and (not initializer) (not lexical?)) (loop ds))
          (name
           `(js%begin (js%set! ,name ,value) ,(loop ds)))
          (else
           `(js%let* ,(assign-bindings target value ctx) ,(loop ds)))))))))

;; a pattern for variables that are there already
(def (assign-bindings target value ctx)
  (map (lambda (binding)
         (with ([name value] binding)
           (if (memq name (bound-names target))
             (effect `(js%set! ,name ,value))
             binding)))
       (pattern-bindings target value ctx)))

(def (compile-statement s next (ctx : context))
  (cond
   ((ExpressionStatement? s)
    `(js%begin ,(compile-effect (ExpressionStatement-expression s) ctx) ,next))
   ((Block? s)
    (compile-statements (Block-statements s) next ctx))
   ((IfStatement? s)
    (using (s :- IfStatement)
      `(js%if ,(compile-test s.test ctx)
         ,(compile-substatement s.consequent next ctx)
         ,(if s.alternate (compile-substatement s.alternate next ctx) next))))
   ((ReturnStatement? s)
    (let (argument (ReturnStatement-argument s))
      (ctx.return (if argument (compile-expression argument ctx) VOID))))
   ((loop-statement? s) (compile-loop s [] next ctx))
   ((BreakStatement? s) (exit (BreakStatement-label s) ctx.breaks))
   ((ContinueStatement? s) (exit (ContinueStatement-label s) ctx.continues))
   ((ThrowStatement? s)
    `(js%throw ,(compile-expression (ThrowStatement-argument s) ctx)))
   ((TryStatement? s) (compile-try s next ctx))
   ((SwitchStatement? s) (compile-switch s next ctx))
   ((LabelledStatement? s)
    (let loop ((s s) (labels []))
      (if (LabelledStatement? s)
        (loop (LabelledStatement-item s)
              [(LabelIdentifier-name (LabelledStatement-label s)) . labels])
        (if (loop-statement? s)
          (compile-loop s labels next ctx)
          (compile-substatement s next
                                (context-with ctx (breaks (append (map (cut cons <> next) labels)
                                                                  ctx.breaks))))))))
   ((EmptyStatement? s) next)
   ((DebuggerStatement? s) next)
   (else
    (compile-statements [s] next ctx))))

(def (compile-substatement s next ctx)
  (compile-statements (if (Block? s) (Block-statements s) [s]) next ctx))

(def (exit label exits)
  (cdr (assq (and label (LabelIdentifier-name label)) exits)))

;;; 14.7 loops

(def (loop-context (ctx : context) labels break continue)
  (let (names [#f . labels])
    (context-with ctx
                  (breaks (append (map (cut cons <> break) names) ctx.breaks))
                  (continues (append (map (cut cons <> continue) names) ctx.continues)))))

(def (compile-loop s labels next (ctx : context))
  (let ((loop (fresh "loop")) (continue (fresh "c")))
    (def (body statement next ctx)
      (compile-substatement statement next (loop-context ctx labels next-break next)))
    (def next-break next)
    (cond
     ((WhileStatement? s)
      `(js%let ,loop ()
         (js%if ,(compile-test (WhileStatement-test s) ctx)
           ,(body (WhileStatement-body s) [loop] ctx)
           ,next)))
     ((DoWhileStatement? s)
      `(js%let ,loop ()
         (js%let ((,continue (js%lambda ()
                               (js%if ,(compile-test (DoWhileStatement-test s) ctx) (,loop) ,next))))
           ,(body (DoWhileStatement-body s) [continue] ctx))))
     ((ForStatement? s) (compile-for s labels next ctx))
     (else
      (let* ((of? (ForOfStatement? s))
             ((values left right statement)
              (if of?
                (values (ForOfStatement-left s) (ForOfStatement-right s) (ForOfStatement-body s))
                (values (ForInStatement-left s) (ForInStatement-right s) (ForInStatement-body s))))
             (it (fresh "it"))
             (v (fresh "v"))
             (names (if (ForDeclaration? left) (bound-names (ForDeclaration-target left)) []))
             (await? (and of? (ForOfStatement-await? s)))
             (stop (if await? (compile-await `(js%async-stop! ,it) ctx) `(js%stop! ,it)))
             (right (compile-expression right ctx))
             (inner (declare-names ctx names []
                                   (if (and (ForDeclaration? left) (eq? (ForDeclaration-kind left) 'const))
                                     names [])))
             ;; leaving the loop stops the iterator
             (inner (if of?
                      (wrap-exits inner (lambda (code) `(js%begin ,stop ,code)))
                      inner))
             (break (if of? `(js%begin ,stop ,next) next))
             (code (compile-substatement statement [loop] (loop-context inner labels break [loop])))
             (code (cond
                    ((ForDeclaration? left)
                     `(js%let* ,(pattern-bindings (ForDeclaration-target left) v ctx) ,code))
                    ((VariableDeclaration? left)
                     `(js%let* ,(assign-bindings* (VariableDeclaration-target left) v ctx) ,code))
                    (else
                     `(js%begin ,(compile-assign left v ctx) ,code)))))
        `(js%let ((,it ,(cond
                         (await? `(js%async-iterate ,right))
                         (of?    `(js%iterate ,right))
                         (else   `(js%iterate (js%enumerate-keys ,right))))))
           (js%let ,loop ()
             (js%let ((,v ,(if await?
                             `(js%async-result ,it ,(compile-await `(js%async-next ,it) ctx))
                             `(js%next-value ,it))))
               (js%if (js%done? ,v) ,next ,code)))))))))

(def (assign-bindings* target value ctx)
  (if (BindingIdentifier? target)
    [(effect `(js%set! ,(BindingIdentifier-name target) ,value))]
    (assign-bindings target value ctx)))

;; 14.7.4 The for Statement. The variables of a `let` are the arguments of the loop, so each
;; iteration has new ones, as CreatePerIterationEnvironment wants.
(def (compile-for (s : ForStatement) labels next (ctx : context))
  (let* ((loop (fresh "loop"))
         (continue (fresh "c"))
         (init s.initializer)
         (lexical? (LexicalDeclaration? init))
         (names (if lexical? (append-map (lambda (b) (bound-names (LexicalBinding-target b)))
                                         (LexicalDeclaration-bindings init))
                    []))
         (constant? (and lexical? (eq? (LexicalDeclaration-kind init) 'const)))
         (inner (declare-types (declare-names ctx names [] (if constant? names [])) names s))
         (variables (if constant? [] names))
         (update s.update)
         ((values updated new) (simple-update update variables inner))
         (step (cond
                (updated
                 [loop (map (lambda (name) (if (eq? name updated) new name)) variables) ...])
                (else
                 `(js%let ,(map (lambda (name) [name name]) variables)
                    ,@(if update [(compile-effect update inner)] [])
                    (,loop ,@variables)))))
         (body (compile-substatement s.body [continue] (loop-context inner labels next [continue])))
         (code `(js%let ,loop ,(map (lambda (name) [name name]) variables)
                  (js%if ,(if s.test (compile-test s.test inner) '(js%quote #t))
                    (js%let ((,continue (js%lambda () ,step))) ,body)
                    ,next))))
    (cond
     ((not init) code)
     (lexical?
      (compile-declarations (map (lambda (b) (cons (LexicalBinding-target b) (LexicalBinding-initializer b)))
                                 (LexicalDeclaration-bindings init))
                            #t names inner (lambda () code)))
     ((VariableStatement? init)
      (compile-declarations (map (lambda (b) (cons (VariableDeclaration-target b)
                                              (VariableDeclaration-initializer b)))
                                 (VariableStatement-declarations init))
                            #f [] ctx (lambda () code)))
     (else
      `(js%begin ,(compile-effect init ctx) ,code)))))

;; For an update such as `i++` or `i += 2` of a variable of the loop: that one, and the code of
;; its new value. Then nothing has to be assigned.
(def (simple-update update variables ctx)
  (def (variable? x)
    (and (IdentifierReference? x) (memq (IdentifierReference-name x) variables) #t))
  (cond
   ((and (UpdateExpression? update) (variable? (UpdateExpression-argument update)))
    (let (name (IdentifierReference-name (UpdateExpression-argument update)))
      (values name (step-code update name ctx))))
   ((and (AssignmentExpression? update) (variable? (AssignmentExpression-target update))
         (not (logical-assignment? (AssignmentExpression-operator update))))
    (using (update :- AssignmentExpression)
      (let ((name (IdentifierReference-name update.target))
            (value (compile-expression update.value ctx)))
        (values name
                (if (eq? update.operator '=)
                  value
                  (compound-code update name value ctx))))))
   (else (values #f #f))))

;;; 14.12 switch

;; Each clause is a procedure that goes on with the next one.
(def (compile-switch (s : SwitchStatement) next (ctx : context))
  (let* ((statements (append-map (lambda (c) (if (CaseClause? c) (CaseClause-statements c)
                                            (DefaultClause-statements c)))
                                 s.clauses))
         (functions (filter declaration-function? statements))
         ((values names _ constants) (lexical-names statements functions))
         (ctx* (declare-names ctx (append (map function-name functions) names) names constants))
         (ctx* (context-with ctx* (breaks (cons (cons #f next) (context-breaks ctx*)))))
         (labels (map (lambda (_) (fresh "case")) s.clauses))
         (value (fresh "s"))
         (procedures
          (let loop ((clauses s.clauses) (rest labels))
            (match clauses
              ([] [])
              ([c . clauses]
               (let (after (if (null? (cdr rest)) next [(cadr rest)]))
                 (cons [(car rest)
                   `(js%lambda ()
                      ,(compile-sequence (if (CaseClause? c) (CaseClause-statements c)
                                             (DefaultClause-statements c))
                                         after ctx* []))]
                  (loop clauses (cdr rest))))))))
         (default (let loop ((clauses s.clauses) (labels labels))
                    (match clauses
                      ([] next)
                      ([(? DefaultClause?) . _] [(car labels)])
                      ([_ . clauses] (loop clauses (cdr labels))))))
         (dispatch (let loop ((clauses s.clauses) (labels labels))
                     (match clauses
                       ([] default)
                       ([(? CaseClause? c) . clauses]
                        `(js%if (js%js=== ,value ,(compile-expression (CaseClause-test c) ctx*))
                           (,(car labels))
                           ,(loop clauses (cdr labels))))
                       ([_ . clauses] (loop clauses (cdr labels)))))))
    `(js%let ((,value ,(compile-expression s.discriminant ctx)))
       (js%let ,(map (lambda (name) [name 'js%unset]) names)
         ,(bind-functions functions ctx* procedures dispatch)))))

;;; 14.15 try

;; The code in it isn't in tail position, so every way out of it returns a procedure with what
;; to do then.
(def (compile-try (s : TryStatement) next (ctx : context))
  (def (later code) `(js%lambda () ,code))
  (let* ((finally? s.finalizer)
         (inner (wrap-exits ctx later))
         (after (later next))
         (body (compile-statement s.block after inner))
         (body (if s.handler
                 (using (handler s.handler :- Catch)
                   (let* ((e (fresh "e"))
                          (parameter handler.parameter)
                          (names (bound-names parameter))
                          (code (compile-statement handler.block after (declare-names inner names))))
                     `(js%try-catch ,body ,e
                        ,(if parameter
                           `(js%let* ,(pattern-bindings parameter e ctx) ,code)
                           code))))
                 body)))
    (if finally?
      (let (k (fresh "k"))
        `(js%let ((,k (js%try-finally ,body)))
           ,(compile-statement s.finalizer [k] ctx)))
      [body])))

;;; expressions

(def (compile-this (ctx : context))
  (if ctx.derived? '(js%check-set this this) 'this))

(def (private-name (p : PrivateIdentifier))
  (string->symbol (string-append "#" (symbol->string p.name))))

;; the key of a property, from any of the structs for a name
(def (compile-key name ctx)
  (cond
   ((IdentifierName? name) `(js%quote ,(IdentifierName-name name)))
   ((StringLiteral? name)  `(js%quote ,(string->key (string-value name))))
   ((NumericLiteral? name) `(js%quote ,(to-key (NumericLiteral-value name))))
   (else `(js%to-key ,(compile-expression (ComputedPropertyName-expression name) ctx)))))

(def (compile-property property ctx)
  (compile-key property ctx))

(def (string-value (node : StringLiteral))
  (if (string? node.value)
    node.value
    (unsupported node "a string with one half of a surrogate pair")))

;; Code that can be evaluated at any time
(def (constant-code? code)
  (or (number? code) (string? code) (boolean? code)
      (and (pair? code) (memq (car code) '(js%quote js%lambda js%described js%void)))))

;; the same, or a variable
(def (simple-code? code)
  (or (constant-code? code) (symbol? (if (AST? code) (AST-e code) code))))

;; Calls `f` with code for the values of `codes`, which are evaluated from left to right. In Gerbil
;; the order of arguments isn't defined.
(def (in-order codes f)
  (if (or (fx<= (length (filter (lambda (code) (not (constant-code? code))) codes)) 1)
          (andmap pure-code? codes))
    (f codes)
    (in-variables codes f)))

;; The same, but `f` only gets simple code. It's for macros that use an argument twice, as nested
;; calls would otherwise double the code at each level.
(def (in-variables codes f)
  (if (andmap simple-code? codes)
    (f codes)
    (let* ((names (map (lambda (code) (if (constant-code? code) #f (fresh "a"))) codes))
           (bindings (filter car (map list names codes))))
      `(js%let* ,bindings ,(f (map (lambda (name code) (or name code)) names codes))))))

(def (compile-await value (ctx : context))
  (case ctx.coroutine?
    ((async) `(js%await co% ,value))
    ((async-generator) `(js%async-generator-await co% ,value))
    (else `(js%await-now ,value))))

;; For the condition of a statement. What is known to be a boolean isn't converted.
(def (compile-test e ctx)
  (cond
   ((ParenthesizedExpression? e) (compile-test (ParenthesizedExpression-expression e) ctx))
   ((and (BinaryExpression? e) (memq (BinaryExpression-operator e) '(< > <= >= === !== == != in instanceof)))
    (compile-expression e ctx))
   ((and (BinaryExpression? e) (eq? (BinaryExpression-operator e) '&&))
    `(js%and ,(compile-test (BinaryExpression-left e) ctx) ,(compile-test (BinaryExpression-right e) ctx)))
   ((and (BinaryExpression? e) (eq? (BinaryExpression-operator e) or-operator))
    `(js%or ,(compile-test (BinaryExpression-left e) ctx) ,(compile-test (BinaryExpression-right e) ctx)))
   ((and (UnaryExpression? e) (eq? (UnaryExpression-operator e) '!))
    `(js%not ,(compile-test (UnaryExpression-argument e) ctx)))
   ((BooleanLiteral? e) `(js%quote ,(BooleanLiteral-value e)))
   (else `(js%truthy? ,(compile-expression e ctx)))))

;; for an expression whose value isn't used
(def (compile-effect e (ctx : context))
  (cond
   ((ParenthesizedExpression? e) (compile-effect (ParenthesizedExpression-expression e) ctx))
   ((UpdateExpression? e)
    (using (e :- UpdateExpression)
      (with-reference e.argument ctx
        (lambda (ref set)
          (set (step-code e ref ctx))))))
   ((and (AssignmentExpression? e) (not (logical-assignment? (AssignmentExpression-operator e))))
    (using (e :- AssignmentExpression)
      (if (eq? e.operator '=)
        (compile-assign-effect e.target e.value ctx)
        (with-reference e.target ctx
          (lambda (ref set)
            (set (compound-code e ref (compile-expression e.value ctx) ctx)))))))
   ((CommaExpression? e)
    `(js%begin ,@(map (cut compile-effect <> ctx) (CommaExpression-expressions e))))
   (else (compile-expression e ctx))))

(def (compile-assign-effect target value ctx)
  (let (name (and (IdentifierReference? target) (IdentifierReference-name target)))
    (compile-assign target (compile-named value name ctx) ctx)))

(def or-assign    (string->symbol "||="))

(def (logical-assignment? operator)
  (memq operator [or-assign '&&= '??=]))

(def (assignment-operator operator)
  (let (str (symbol->string operator))
    (string->symbol (substring str 0 (1- (string-length str))))))

(def binary-operators
  (list->hash-table-eq
   [['+ . 'js%js+] ['- . 'js%js-] ['* . 'js%js*] ['/ . 'js%js/] ['% . 'js%js%] ['** . 'js%js**]
    ['< . 'js%js<] ['> . 'js%js>] ['<= . 'js%js<=] ['>= . 'js%js>=]
    ['=== . 'js%js===] ['== . 'js%loosely-equal?]
    ['& . 'js%js&] [(string->symbol "|") . 'js%js-or] ['^ . 'js%js^]
    ['<< . 'js%js<<] ['>> . 'js%js>>] ['>>> . 'js%js>>>]
    ['in . 'js%js-in] ['instanceof . 'js%js-instanceof]]))

;; `a` and `b` are the types of the operands, or #f
(def (binary operator left right (a #f) (b #f))
  (case operator
    ((!==) `(js%not ,(binary '=== left right a b)))
    ((!=)  `(js%not ,(binary '== left right a b)))
    (else
     (in-order [left right]
       (lambda (codes)
         (cond
          ((and (eq? a 'int) (eq? b 'int) (assq operator int-operators))
           => (lambda (p) [(cdr p) codes ...]))
          ((and a b (or (eq? a 'float) (eq? b 'float)) (assq operator float-operators))
           => (lambda (p) [(cdr p) (float-code (car codes) a) (float-code (cadr codes) b)]))
          (else
           [(hash-ref binary-operators operator) codes ...])))))))

(def int-operators
  '((< . js%int<) (> . js%int>) (<= . js%int<=) (>= . js%int>=) (=== . js%int===) (== . js%int===)
    (+ . js%int+) (- . js%int-)))
(def float-operators
  '((< . js%float<) (> . js%float>) (<= . js%float<=) (>= . js%float>=) (=== . js%float===) (== . js%float===)
    (+ . js%float+) (- . js%float-) (* . js%float*) (/ . js%float/)))

;; a number as a flonum
(def (float-code code type)
  (match code
    (['js%quote (? fixnum? n)] `(js%quote ,(exact->inexact n)))
    (else
     (case type
       ((float) code)
       ((int) `(js%int->float ,code))
       (else  `(js%->fl ,code))))))

;; whether it's a variable, or only calculates with numbers, so nothing else can notice when it runs
(def (pure-code? code)
  (or (simple-code? code)
      (and (pair? code)
           (memq (car code) '(js%int+ js%int- js%int->float js%->fl js%float+ js%float- js%float* js%float/
                              js%float-negate js%int-step+ js%int-step-))
           (andmap pure-code? (cdr code)))))

;; the code of `ref` + 1 or - 1 for a ++ or --, and of the new value for an assignment such as +=.
;; A variable is only an `int` with a ++ or -- if types.ss knows that each step stays a safe
;; integer. Otherwise a sum can round to a flonum, so it's checked.
(def (step-code (update : UpdateExpression) ref ctx)
  (let (plus? (eq? update.operator '++))
    (case (type-of update.argument ctx)
      ((int) [(if plus? 'js%int-step+ 'js%int-step-) ref '(js%quote 1)])
      (else  [(if plus? 'js%increment 'js%decrement) `(js%to-numeric* ,ref)]))))
(def (compound-code (e : AssignmentExpression) ref value ctx)
  (binary (assignment-operator e.operator) ref value (type-of e.target ctx) (type-of e.value ctx)))

;; 8.4.5 NamedEvaluation: a function or class without a name gets that of the variable
(def (compile-named value name ctx)
  (cond
   ((not name) (compile-expression value ctx))
   ((and (ClassExpression? value) (not (Class-name value))) (compile-class value ctx name))
   ((and (function-node? value) (or (arrow? value) (not (Function-name value)))) (compile-function-value value ctx name))
   ((ParenthesizedExpression? value) (compile-named (ParenthesizedExpression-expression value) name ctx))
   (else (compile-expression value ctx))))

;; the name of a target, if it has one
(def (target-name target)
  (cond
   ((BindingIdentifier? target) (BindingIdentifier-name target))
   ((IdentifierReference? target) (IdentifierReference-name target))
   (else #f)))

;; what the code of a key is, if that's known: a symbol, a fixnum, or the text of a well-known symbol
(def (key-name name)
  (cond
   ((IdentifierName? name) (IdentifierName-name name))
   ((StringLiteral? name) (string->key (string-value name)))
   ((NumericLiteral? name) (to-key (NumericLiteral-value name)))
   ((PrivateIdentifier? name) (private-name name))
   ((ComputedPropertyName? name)
    (let (e (ComputedPropertyName-expression name))
      (if (and (MemberExpression? e) (IdentifierReference? (MemberExpression-object e))
               (eq? (IdentifierReference-name (MemberExpression-object e)) 'Symbol)
               (IdentifierName? (MemberExpression-property e)))
        (string-append "[Symbol." (symbol->string (IdentifierName-name (MemberExpression-property e))) "]")
        #f)))
   (else #f)))

(defmethod {->code Node}
  (lambda (self ctx) (unsupported self (symbol->string (car (Node->list self))))))

(def (compile-expression e ctx)
  {->code e ctx})

;; (def-code (Struct self ctx) body ...): the code for the value of an expression
(defrule (def-code (type self ctx) body ...)
  (defmethod {->code type}
    (lambda (self ctx)
      (using ((self :- type)
              (ctx :- context))
        body ...))))

(def-code (IdentifierReference self ctx)
  (cond
   ((eq? self.name 'undefined) VOID)
   ((memq self.name ctx.unset) `(js%check-set ,self.name ,self.name))
   ((memq self.name ctx.namespaces)
    (use-namespace! self.name)
    (at self self.name))
   (else (at self self.name))))

(def-code (This self ctx) (compile-this ctx))
(def-code (NullLiteral self ctx) '(js%quote ()))
(def-code (BooleanLiteral self ctx) `(js%quote ,self.value))
(def-code (NumericLiteral self ctx)
  (if (flonum? self.value)
    `(js%quote ,(normalize self.value))
    `(js%make-JSBigInt ,self.value)))
(def-code (StringLiteral self ctx) `(js%quote ,(string-value self)))
(def-code (ParenthesizedExpression self ctx) (compile-expression self.expression ctx))
(def-code (RegularExpressionLiteral self ctx) `(js%new-regexp ,self.body ,self.flags))

(def-code (TemplateLiteral self ctx)
  (let (strings (map (lambda (e) `(js%quote ,(TemplateElement-cooked e))) self.elements))
    (if (null? self.expressions)
      (car strings)
      (in-order (map (cut compile-expression <> ctx) self.expressions)
        (lambda (codes)
          `(js%template ,(car strings)
                        ,@(apply append (map list codes (cdr strings)))))))))

;; 13.3.11 Tagged Templates
(def-code (TaggedTemplate self ctx)
  (using (template self.template :- TemplateLiteral)
    (compile-call self.tag
                  [`(js%template-object
                     (js%quote ,(map (lambda (e) (or (TemplateElement-cooked e) #!void)) template.elements))
                     (js%quote ,(map TemplateElement-raw template.elements)))
                   (map (cut compile-expression <> ctx) template.expressions) ...]
                  ctx self)))

;;; arrays and objects

;; a list of arguments or elements, with a SpreadElement, as the code for a list
(def (compile-list elements ctx)
  (let loop ((rest elements) (parts []) (run []))
    (def (flush) (if (null? run) parts [`(js%list ,@(reverse run)) . parts]))
    (match rest
      ([]
       (in-order-parts (reverse (flush))))
      ([(? SpreadElement? e) . rest]
       (loop rest
             (cons `(js%iterable->list ,(compile-expression (SpreadElement-expression e) ctx)) (flush))
             []))
      ([e . rest]
       (loop rest parts [(if e (compile-expression e ctx) VOID) . run])))))

(def (in-order-parts parts)
  (let (parts (map (lambda (part)
                     (if (eq? (car part) 'js%list)
                       (in-order (cdr part) (lambda (codes) ['js%list codes ...]))
                       part))
                   parts))
    (if (and (pair? parts) (null? (cdr parts)))
      (car parts)
      (in-order parts (lambda (codes) ['js%append codes ...])))))

(def (spread? elements)
  (find (cut SpreadElement? <>) elements))

(def-code (ArrayLiteral self ctx)
  (if (spread? self.elements)
    `(js%list->array ,(compile-list self.elements ctx))
    (in-order (map (lambda (e) (if e (compile-expression e ctx) VOID)) self.elements)
      (lambda (codes) `(js%vector->array (js%vector ,@codes))))))

;; The first properties, up to one that isn't just a name and a value, are made with the object
(def-code (ObjectLiteral self ctx)
  (let*-values (((first rest) (literal-properties self.properties))
                ((new) (if (null? first) '(js%new-object) (literal-code first ctx))))
    (if (null? rest)
      new
      (let (o (fresh "o"))
        `(js%let ((,o ,new))
           ,@(map (cut compile-object-property <> o ctx) rest)
           ,o)))))

;; the properties at the start whose keys are different names, as (key . node), and the others
(def (literal-properties properties)
  (let loop ((rest properties) (first []) (n 0))
    (let (key (match rest
                ([(? IdentifierReference? p) . _] (IdentifierReference-name p))
                ([(? PropertyDefinition? p) . _]
                 (let (name (PropertyDefinition-name p))
                   (cond
                    ((IdentifierName? name) (IdentifierName-name name))
                    ((StringLiteral? name) (string->key (string-value name)))
                    (else #f))))
                (else #f)))
      (if (and (symbol? key) (not (eq? key '__proto__)) (not (assq key first)) (fx< n 32))
        (loop (cdr rest) (cons (cons key (car rest)) first) (fx1+ n))
        (values (reverse first) rest)))))

(def (literal-code properties ctx)
  (let (shape (new-module-variable "s" `(js%literal-shape (js%quote ,(map car properties)))))
    (in-order (map (lambda (p)
                     (with ([key . node] p)
                       (let (code (if (PropertyDefinition? node)
                                    (compile-named (PropertyDefinition-value node) key ctx)
                                    (compile-expression node ctx)))
                         ;; what isn't a function is stored as it is, and a new function has no `this`
                         (if (constant-code? code) code `(js%stored ,code)))))
                   properties)
      (lambda (codes) `(js%literal-object ,shape ,@codes)))))

(def (compile-object-property p o ctx)
  (cond
   ((IdentifierReference? p)
    `(js%define-own! ,o (js%quote ,(IdentifierReference-name p)) ,(compile-expression p ctx)))
   ((SpreadElement? p)
    `(js%copy-properties! ,o ,(compile-expression (SpreadElement-expression p) ctx)))
   ((PropertyDefinition? p)
    (using (p :- PropertyDefinition)
      (let* ((key (compile-key p.name ctx)) (proto? (equal? key '(js%quote __proto__)))
             (value (compile-named p.value (if proto? #f (key-name p.name)) ctx)))
        (if proto?
          `(js%set-literal-prototype! ,o ,value)
          `(js%define-own! ,o ,key ,value)))))
   (else (compile-method-definition p o ctx 'js%DEFAULT))))

;; a method of an object or class. `flags` are for the property
(def (compile-method-definition (m : MethodDefinition) o ctx flags)
  (let ((key (compile-key m.name ctx))
        (value (compile-method m o ctx)))
    (case m.kind
      ((get) `(js%define-accessor! ,o ,key ,value #f ,flags))
      ((set) `(js%define-accessor! ,o ,key #f ,value ,flags))
      (else  `(js%define-own! ,o ,key ,value ,flags)))))

;; the value to store: a JSFunction if it uses `this`, and a procedure otherwise
(def (compile-method (m : MethodDefinition) o ctx)
  (if (uses-new-target? m)
    `(js%let ((new.target ,VOID)) ,(compile-method* m o ctx))
    (compile-method* m o ctx)))
(def (compile-method* (m : MethodDefinition) o ctx)
  (let* ((name (key-name m.name))
         (info (function-info m (if (memq m.kind '(get set))
                                  (string-append (symbol->string m.kind) " " (name->string (or name "")))
                                  name))))
    (if (uses-this? m)
      `(js%let ((home% ,o))
         (js%method->property ,(compile-function m ctx '(this)) ,info))
      `(js%described ,(compile-function m ctx) ,info))))

;;; functions as values

(def (compile-function-value (f : Function) ctx (name #f))
  (let (info (function-info f (if (and (not (arrow? f)) f.name) (BindingIdentifier-name f.name) name)))
    (cond
     ((arrow? f) `(js%described ,(compile-function f ctx) ,info))
     ((uses-new-target? f) `(js%function-with-new-target ,(compile-function f ctx '(new.target this)) ,info))
     ((uses-this? f) `(js%method->function ,(compile-function f ctx '(this)) ,info))
     (else `(js%described ,(compile-function f ctx) ,info)))))

(defrule (def-function-code type ...)
  (begin
    (def-code (type self ctx)
      (if (and self.name (not (arrow? self)))
        ;; the name is only a variable in the function itself
        (let* ((name (BindingIdentifier-name self.name))
               ((values code description)
                (split-described name (compile-function-value self (declare-names ctx [name] [] [name])) #t)))
          `(js%letrec* ((,name ,code)) ,@description ,name))
        (compile-function-value self ctx)))
    ...))

(def-function-code FunctionExpression GeneratorExpression AsyncFunctionExpression
  AsyncGeneratorExpression ArrowFunction AsyncArrowFunction)

;;; 15.7 classes

(def-code (ClassExpression self ctx) (compile-class self ctx))

(def (compile-class (c : Class) (ctx : context) (default-name #f))
  (let* ((name (if c.name (BindingIdentifier-name c.name) #f))
         (class (fresh "class"))
         (proto (fresh "proto"))
         (parent (fresh "parent"))
         (fields (fresh "fields"))
         (derived? (and c.heritage #t))
         (ctx (if name (declare-names ctx [name] [] [name]) ctx))
         (constructor (find constructor? c.elements))
         (elements (filter (lambda (e) (not (constructor? e))) c.elements))
         (private-methods (filter (lambda (e) (and (MethodDefinition? e) (PrivateIdentifier? (Function-name e))))
                                  elements))
         (private-names (delete-duplicates
                         (append (map (lambda (m) (private-name (Function-name m))) private-methods)
                                 (filter-map (lambda (e)
                                               (and (FieldDefinition? e)
                                                    (PrivateIdentifier? (FieldDefinition-name e))
                                                    (private-name (FieldDefinition-name e))))
                                             elements))))
         (instance-fields (filter (lambda (e) (and (FieldDefinition? e) (not (FieldDefinition-static? e))))
                                  elements))
         (instance-methods (filter (lambda (m) (not (MethodDefinition-static? m))) private-methods))
         (field-ctx (function-context ctx #f))
         ;; computed names are evaluated once, with the class
         (computed (filter-map (lambda (f)
                                 (and (ComputedPropertyName? (FieldDefinition-name f))
                                      (list f (fresh "k") (compile-key (FieldDefinition-name f) ctx))))
                               instance-fields)))
    (def (field-code f this)
      (using (f :- FieldDefinition)
        (let (value (if f.initializer (compile-named f.initializer (key-name f.name) field-ctx) VOID))
          (if (PrivateIdentifier? f.name)
            (site-code 'js%cached-private-add! this (private-name f.name) value)
            (let (key (cond
                       ((assq f computed) => cadr)
                       (else (compile-key f.name field-ctx))))
              (key-code key 'js%define-own! 'js%cached-define-own! this key value))))))
    (def (private-method-code m this home)
      (using (m :- MethodDefinition)
        `(js%private-add-method! ,this ,(private-name m.name) (js%quote ,m.kind) ,(compile-method m home ctx))))
    (def (element-code e)
      (cond
       ((MethodDefinition? e)
        (let (o (if (MethodDefinition-static? e) class proto))
          (cond
           ((not (PrivateIdentifier? (Function-name e)))
            [(compile-method-definition e o ctx 'js%HIDDEN)])
           ((MethodDefinition-static? e) [(private-method-code e class class)])
           (else []))))
       ((FieldDefinition? e)
        (if (FieldDefinition-static? e)
          [`(js%let ((this ,class) (home% ,class)) ,(field-code e class))]
          []))
       (else
        [`(js%let ((this ,class) (home% ,class))
            ,(let* ((statements (ClassStaticBlock-statements e))
                    (vars (var-names statements)))
               `(js%let ,(map (lambda (v) [v VOID]) vars)
                  ,(compile-statements statements VOID (declare-names field-ctx vars)))))])))
    (let* ((fields? (not (and (null? instance-fields) (null? instance-methods))))
           (construct (compile-constructor constructor derived? class parent (if fields? fields #f) ctx))
           (definition
            `(js%make-class ,(function-info* (or name default-name) (if constructor (expected-arguments constructor) 0) #t) ,(if derived? '#t '#f)
                            ,(if derived? parent '(js%quote ())) ,construct))
           (body
            `(,@(append-map element-code (filter MethodDefinition? elements))
              ,@(if (not fields?)
                  []
                  [`(js%set! ,fields
                      (js%lambda (this)
                        (js%let ((home% ,proto))
                          ,@(map (lambda (m) (private-method-code m 'this proto)) instance-methods)
                          ,@(map (cut field-code <> 'this) instance-fields)
                          ,VOID)))])
              ,@(append-map element-code (filter (lambda (e) (not (MethodDefinition? e))) elements))
              ,class))
           (code
            `(js%letrec* (,@(if fields? [[fields #f]] []) (,class ,definition))
               (js%let* ((,proto (js%function-prototype ,class))
                         ,@(map cdr computed))
                 ,@body)))
           ;; the name is also a constant in the class
           (code (if name
                   `(js%letrec* ((,name js%unset)
                                 (%_ (js%void)))
                      ,(insert-name code name class))
                   code))
           (code (if (null? private-names)
                   code
                   `(js%let ,(map (lambda (n) [n `(js%make-private-name ,(symbol->string n))]) private-names)
                      ,code))))
      (if derived?
        `(js%let ((,parent ,(compile-expression c.heritage ctx))) ,code)
        code))))

;; (letrec* ((class definition)) body): sets the name after the definition
(def (insert-name code name class)
  (with ([form bindings . body] code)
    [form bindings ['js%set! name class] body ...]))

(def (constructor? e)
  (and (MethodDefinition? e)
       (not (MethodDefinition-static? e))
       (let (name (Function-name e))
         (or (and (IdentifierName? name) (eq? (IdentifierName-name name) 'constructor))
             (and (StringLiteral? name) (equal? (StringLiteral-value name) "constructor"))))))

;; `fields` is the variable with the procedure for them, or #f without any
(def (initialize-code fields)
  (if fields [`(js%initialize-fields! ,fields this)] []))

;; [[Construct]], which takes new.target and the arguments
(def (compile-constructor m derived? class parent fields ctx)
  (cond
   (m
    (compile-function m ctx '(new.target)
                      (lambda (body)
                        (def home (if (uses-super? m) [`(home% (js%function-prototype ,class))] []))
                        (if derived?
                          `(js%let ((this js%unset) (fields% ,(or fields 'js%no-fields)) (parent% ,parent) ,@home)
                             (js%constructed-derived ,body (js%check-set this this)))
                          `(js%let ((this ,(site-code 'js%cached-allocate 'new.target)) ,@home)
                             ,@(initialize-code fields)
                             (js%constructed ,body this))))
                      derived?))
   (derived?
    `(js%lambda (new.target . args%)
       (js%let ((this (js%apply js%construct-function ,(new-site) ,parent new.target args%)))
         ,@(initialize-code fields)
         this)))
   (else
    `(js%lambda (new.target . _%)
       (js%let ((this ,(site-code 'js%cached-allocate 'new.target)))
         ,@(initialize-code fields)
         this)))))

;;; 13.3 left-hand-side expressions

;; `ns.name` is the variable ns%name, if `ns` is from an `import * as`, or #f
(def (namespace-member object property (ctx : context))
  (and (IdentifierReference? object) (IdentifierName? property)
       (memq (IdentifierReference-name object) ctx.namespaces)
       (at property (namespace-variable (IdentifierReference-name object) (IdentifierName-name property)))))
(def (namespace-variable ns name)
  (string->symbol (string-append (symbol->string ns) "%" (symbol->string name))))

(def-code (MemberExpression self ctx)
  (or (namespace-member self.object self.property ctx)
      (let (object (compile-expression self.object ctx))
        (compile-get object self.property ctx))))

(def (compile-get object property ctx)
  (cond
   ((PrivateIdentifier? property)
    (site-code 'js%cached-private-get object (private-name property)))
   ((ComputedPropertyName? property)
    (in-order [object (compile-expression (ComputedPropertyName-expression property) ctx)]
      (lambda (codes) `(js%get-index ,@codes))))
   (else (get-code object `(js%quote ,(IdentifierName-name property))))))

(def-code (SuperProperty self ctx)
  (super-get-code (compile-property self.property ctx) ctx))

(def-code (NewTarget self ctx) 'new.target)
;; 13.3.12.1.1: an object for the whole module
(def-code (ImportMeta self ctx)
  (add-definition! 'meta% (lambda () [`(js%def meta% (js%import-meta (js%quote ,(current-source-path))))]))
  'meta%)

;; 13.3.10 Import Calls. All modules are loaded before this one runs, so it's an `import * as`.
(def-code (ImportCall self ctx)
  (let (specifier self.specifier)
    (if (StringLiteral? specifier)
      (let (name (string->symbol (string-append "import%" (string-value specifier))))
        (add-definition! name
          (lambda () (namespace-forms name (module-specifier specifier) #t)))
        `(js%->promise ,name))
      `(js%import-failed ,(compile-expression specifier ctx)))))

;;; inline caches, see cache.ss

;; The variables for these in the module, as a list of definitions. Their names are never used again,
;; so they also work in the REPL.
(def caches (make-parameter #f))

(def (new-module-variable prefix value)
  (let (name (fresh prefix))
    (set-box! (caches) (cons `(js%def ,name ,value) (unbox (caches))))
    name))
(def (new-site)
  (new-module-variable "c" '(js%make-site)))

;; a call of `cached`, which takes a site first
(def (site-code cached . args)
  [cached (new-site) args ...])
;; the same if the key is a literal, and otherwise a call of `name`
(def (key-code key name cached . args)
  (if (literal-symbol? key)
    [cached (new-site) args ...]
    [name args ...]))

(def (literal-symbol? code)
  (match code
    (['js%quote key] (symbol? key))
    (else #f)))

(def (get-code object key)
  (cond
   ((not (literal-symbol? key)) `(js%get ,object ,key))
   ((eq? (cadr key) 'length) `(js%cached-get-length ,(new-site) ,object))
   (else (site-code 'js%cached-get object key))))
(def (put-code object key value)
  (key-code key 'js%put! 'js%cached-put! object key value))
(def (super-get-code key ctx)
  (key-code key 'js%super-get 'js%cached-super-get
   'home% key (compile-this ctx)))
(def (call-property-code object key arguments)
  (apply key-code key 'js%call-property 'js%cached-call-property
         object key arguments))

;; What the module needs once, for an expression in it: a list of (name . forms)
(def definitions (make-parameter #f))
(def (add-definition! name make-forms)
  (let (all (definitions))
    (unless (assq name (unbox all))
      ;; the name first, as make-forms can add others
      (set-box! all (cons [name] (unbox all)))
      (set-box! all (map (lambda (p) (if (eq? (car p) name) (cons name (make-forms)) p)) (unbox all))))))

(def (use-namespace! name)
  (add-definition! name (lambda () (cdr (assq name (namespace-sources))))))
;; (name . forms) for the object of each `import * as`
(def namespace-sources (make-parameter []))

;; the import of all names of a module as name%..., and the object with them
(def (namespace-import name from)
  `(js%import (js%prefix-in ,from ,(namespace-variable name '||))))
(def (namespace-object name from)
  `(js%def ,name (js%namespace ,from ,(namespace-variable name '||))))
(def (namespace-forms name from import?)
  (if import?
    [(namespace-import name from) (namespace-object name from)]
    [(namespace-object name from)]))

(def-code (NewExpression self ctx)
  (let ((callee (compile-expression self.callee ctx))
        (arguments (or self.arguments [])))
    (at self
        (if (spread? arguments)
          (in-order [callee (compile-list arguments ctx)]
            (lambda (codes) `(js%apply js%js-new ,@codes)))
          (in-variables [callee (map (cut compile-expression <> ctx) arguments) ...]
            (lambda (codes) (apply site-code 'js%cached-new codes)))))))

(def-code (SuperCall self ctx)
  `(js%begin
     (js%bind-this! this
              ,(if (spread? self.arguments)
                 `(js%apply js%super-construct parent% new.target ,(compile-list self.arguments ctx))
                 (in-variables (map (cut compile-expression <> ctx) self.arguments)
                   (lambda (codes)
                     (apply site-code 'js%cached-construct 'parent% 'new.target codes)))))
     (js%initialize-fields! fields% this)
     this))

(def-code (CallExpression self ctx)
  (if (spread? self.arguments)
    (compile-apply self.callee (compile-list self.arguments ctx) ctx self)
    (compile-call self.callee (map (cut compile-expression <> ctx) self.arguments) ctx self)))

;; the callee decides what `this` is
(def (compile-call callee arguments ctx node)
  (cond
   ((ParenthesizedExpression? callee)
    (compile-call (ParenthesizedExpression-expression callee) arguments ctx node))
   ((MemberExpression? callee)
    (using (callee :- MemberExpression)
      (cond
       ((namespace-member callee.object callee.property ctx)
        => (lambda (f) (in-order arguments (lambda (codes) (at node [f codes ...])))))
       (else
        (compile-member-call (compile-expression callee.object ctx) callee.property arguments ctx node)))))
   ((SuperProperty? callee)
    (in-variables arguments
      (lambda (codes)
        (let (key (compile-property (SuperProperty-property callee) ctx))
          (apply key-code key 'js%super-call 'js%cached-super-call
                 'home% key (compile-this ctx) codes)))))
   ((or (IdentifierReference? callee) (function-node? callee))
    (let* ((f (compile-expression callee ctx)) (f (if (IdentifierReference? callee) `(js%callee ,f) f)))
      (in-order arguments (lambda (codes) (at node [f codes ...])))))
   (else
    (in-order [(compile-expression callee ctx) arguments ...]
      (lambda (codes) (at node `(js%call-value ,@codes)))))))

(def (compile-member-call object property arguments ctx node)
  (cond
   ((PrivateIdentifier? property)
    (in-variables [object arguments ...]
      (lambda (codes)
        (apply site-code 'js%cached-private-call (car codes) (private-name property) (cdr codes)))))
   (else
    (let (key (compile-property property ctx))
      (if (andmap simple-code? arguments)
        (in-order [object key]
          (lambda (codes) (at node (call-property-code (car codes) (cadr codes) arguments))))
        ;; the property is read before the arguments are evaluated
        (let ((o (fresh "o")) (k (if (constant-code? key) key (fresh "k"))) (f (fresh "f")))
          `(js%let* ((,o ,object)
                     ,@(if (eq? k key) [] [[k key]])
                     (,f ,(if (literal-symbol? k)
                            `(js%cached-get-stored ,o ,k ,(new-site))
                            `(js%get-method ,o ,k))))
             ,(in-variables arguments
                (lambda (codes) (at node `(js%call-stored ,f ,o ,k ,@codes)))))))))))

(def (compile-apply callee arguments ctx node)
  (cond
   ((ParenthesizedExpression? callee)
    (compile-apply (ParenthesizedExpression-expression callee) arguments ctx node))
   ((and (MemberExpression? callee) (not (PrivateIdentifier? (MemberExpression-property callee))))
    (in-order [(compile-expression (MemberExpression-object callee) ctx)
               (compile-property (MemberExpression-property callee) ctx)
               arguments]
      (lambda (codes) (at node `(js%apply-property ,@codes)))))
   ((SuperProperty? callee)
    `(js%apply js%super-call home% ,(compile-property (SuperProperty-property callee) ctx)
               ,(compile-this ctx) ,arguments))
   (else
    (in-order [(compile-expression callee ctx) arguments]
      (lambda (codes) (at node `(js%apply-value ,@codes)))))))

;; 13.3.9 Optional Chains: undefined if the base is undefined or null, without the rest
(def-code (OptionalExpression self ctx)
  (let (base (fresh "o"))
    (def (chain object rest)
      (match rest
        ([] object)
        ([(? Arguments? x) . rest]
         (chain (call-code x (lambda (codes) `(js%call-value ,object ,@codes))
                           (lambda (code) `(js%apply-value ,object ,code)))
                rest))
        ([(? TemplateLiteral? x) . rest] (unsupported x "a template in an optional chain"))
        ([property (? Arguments? x) . rest]
         (chain
          (if (PrivateIdentifier? property)
            (call-code x (lambda (codes) `(js%private-call ,object ,(private-name property) ,@codes))
                       (lambda (code) (unsupported x "a spread argument of a private method")))
            (let (key (compile-property property ctx))
              (call-code x (lambda (codes) (call-property-code object key codes))
                         (lambda (code) `(js%apply-property ,object ,key ,code)))))
          rest))
        ([property . rest]
         (chain (compile-get object property ctx) rest))))
    (def (call-code (x : Arguments) call apply)
      (if (spread? x.arguments)
        (apply (compile-list x.arguments ctx))
        (in-variables (map (cut compile-expression <> ctx) x.arguments) call)))
    ;; a.b?.(c) calls it with `a` as `this`
    (match* (self.base self.chain)
      (((? MemberExpression? m) [(? Arguments? x) . rest])
       (let ((this (fresh "o")) (f (fresh "f")))
         `(js%let* ((,this ,(compile-expression (MemberExpression-object m) ctx))
                    (,f ,(compile-get this (MemberExpression-property m) ctx)))
            (js%if (js%nullish? ,f) ,VOID
                   ,(chain (call-code x (lambda (codes) `(js%call-with-this ,f ,this ,@codes))
                                      (lambda (code) `(js%apply js%call-with-this ,f ,this ,code)))
                           rest)))))
      ((_ _)
       `(js%let ((,base ,(compile-expression self.base ctx)))
          (js%if (js%nullish? ,base) ,VOID ,(chain base self.chain)))))))

;;; 13.4 - 13.16 operators

(def-code (UpdateExpression self ctx)
  (let (old (fresh "n"))
    (with-reference self.argument ctx
      (lambda (ref set)
        (if self.prefix?
          `(js%let ((,old ,(step-code self ref ctx))) ,(set old) ,old)
          `(js%let ((,old (js%to-numeric* ,ref))) ,(set (step-code self old ctx)) ,old))))))

(def-code (UnaryExpression self ctx)
  (let (argument self.argument)
    (case self.operator
      ((delete)
       (let (target (if (ParenthesizedExpression? argument) (ParenthesizedExpression-expression argument) argument))
         (cond
          ((SuperProperty? target)
           `(js%begin ,(compile-expression target ctx) (js%throw-reference-error "can't delete a property of super")))
          ((MemberExpression? target)
           `(js%delete! ,(compile-expression (MemberExpression-object target) ctx)
                        ,(compile-property (MemberExpression-property target) ctx)))
          (else
           `(js%begin ,(compile-expression target ctx) (js%quote #t))))))
      ((void) `(js%begin ,(compile-effect argument ctx) ,VOID))
      ((typeof)
       (let (code (compile-expression argument ctx))
         ;; a name that isn't bound is fine here
         (if (IdentifierReference? argument)
           `(js%typeof-variable ,code)
           `(js%typeof ,code))))
      ((!) `(js%not ,(compile-test argument ctx)))
      ((-) (if (and (NumericLiteral? argument) (flonum? (NumericLiteral-value argument)))
             `(js%quote ,(normalize (- (NumericLiteral-value argument))))
             (let (code (compile-expression argument ctx))
               (if (eq? (type-of argument ctx) 'float) `(js%float-negate ,code) `(js%negate ,code)))))
      ((+) `(js%to-number ,(compile-expression argument ctx)))
      (else `(js%bitwise-complement ,(compile-expression argument ctx))))))

(def-code (BinaryExpression self ctx)
  (let (operator self.operator)
    (cond
     ((memq operator ['&& or-operator '??])
      (let (v (fresh))
        `(js%let ((,v ,(compile-expression self.left ctx)))
           ,(logical operator v (compile-expression self.right ctx)))))
     ((PrivateIdentifier? self.left)
      `(js%private-has? ,(compile-expression self.right ctx) ,(private-name self.left)))
     (else
      (at self
          (binary operator (compile-expression self.left ctx) (compile-expression self.right ctx)
                  (type-of self.left ctx) (type-of self.right ctx)))))))

;; `v` is the variable with the left value
(def (logical operator v right)
  (cond
   ((eq? operator '&&) `(js%if (js%truthy? ,v) ,right ,v))
   ((eq? operator '??) `(js%if (js%nullish? ,v) ,right ,v))
   (else `(js%if (js%truthy? ,v) ,v ,right))))

(def-code (ConditionalExpression self ctx)
  `(js%if ,(compile-test self.test ctx)
     ,(compile-expression self.consequent ctx)
     ,(compile-expression self.alternate ctx)))

(def-code (AssignmentExpression self ctx)
  (let ((v (fresh)) (operator self.operator))
    (cond
     ((and (eq? operator '=) (MemberExpression? self.target))
      (with-reference self.target ctx
        (lambda (ref set)
          `(js%let ((,v ,(compile-expression self.value ctx))) ,(set v) ,v))))
     ((eq? operator '=)
      `(js%let ((,v ,(compile-named self.value
                                    (and (IdentifierReference? self.target)
                                         (IdentifierReference-name self.target))
                                    ctx)))
         ,(compile-assign self.target v ctx)
         ,v))
     ((logical-assignment? operator)
      (with-reference self.target ctx
        (lambda (ref set)
          (let (new (fresh))
            `(js%let ((,v ,ref))
               ,(logical (assignment-operator operator) v
                         `(js%let ((,new ,(compile-named self.value (target-name self.target) ctx))) ,(set new) ,new)))))))
     (else
      (with-reference self.target ctx
        (lambda (ref set)
          `(js%let ((,v ,(compound-code self ref (compile-expression self.value ctx) ctx)))
             ,(set v)
             ,v)))))))

(def-code (CommaExpression self ctx)
  (let loop ((rest self.expressions))
    (match rest
      ([e] (compile-expression e ctx))
      ([e . rest] `(js%begin ,(compile-effect e ctx) ,(loop rest))))))

(def-code (AwaitExpression self ctx)
  (compile-await (compile-expression self.argument ctx) ctx))

(def-code (YieldExpression self ctx)
  (let (value (if self.argument (compile-expression self.argument ctx) VOID))
    (if (eq? ctx.coroutine? 'async-generator)
      (if self.delegate?
        `(js%async-yield-all co% ,value)
        `(js%async-yield co% ,value))
      (if self.delegate?
        `(js%yield-all co% ,value)
        `(js%suspend co% ,value)))))

;;; 16.2 modules

;; An association list of the names from `import * as` to the code for their objects. `earlier` has
;; those of other inputs in a REPL, which go when the name is declared again.
(def (module-namespaces (module : Module) (earlier []))
  (let* ((imports (filter ImportDeclaration? module.items))
         (declared (module-names module)))
    (append (filter-map (lambda (item)
                          (and (ImportDeclaration-namespace item)
                               (let (name (BindingIdentifier-name (ImportDeclaration-namespace item)))
                                 (cons name
                                       (namespace-forms name (module-specifier (ImportDeclaration-specifier item))
                                                        #f)))))
                        imports)
            (filter (lambda (p) (not (memq (car p) declared))) earlier))))

;; what a statement declares, other than with `var`
(def (statement-names s)
  (cond
   ((LexicalDeclaration? s)
    (append-map (lambda (b) (bound-names (LexicalBinding-target b))) (LexicalDeclaration-bindings s)))
   ((or (declaration-function? s) (ClassDeclaration? s)) [(declared-name s)])
   (else [])))

;; what a module declares or imports
(def (module-names (module : Module))
  (let (statements (append-map declared-statement module.items))
    (append (append-map import-names (filter ImportDeclaration? module.items))
            (var-names statements)
            (append-map statement-names statements))))

;; a list of forms
(def (compile-module (module : Module) (result? #f) (earlier []))
  (parameterize ((definitions (box []))
                 (caches (box []))
                 (assigned-names (box []))
                 (value-names (find-value-names module.items))
                 (namespace-sources (module-namespaces module earlier)))
    (let ((values imports forms) (compile-items module result?))
      (append imports
              (map (lambda (name) `(js%own-global ,name))
                   (remove-all (module-names module) (unbox (assigned-names))))
              (append-map cdr (reverse (unbox (definitions))))
              (reverse (unbox (caches)))
              forms))))

;; With `result?` the last form has the value of the module, if it ends with an expression. The event
;; loop doesn't run then.
(def (compile-items (module : Module) result?)
  (let* ((ctx (context-with (new-context) (namespaces (map car (namespace-sources)))))
         (statements (append-map declared-statement module.items))
         (functions (filter declaration-function? statements))
         (constants (append-map (lambda (s)
                                  (if (and (LexicalDeclaration? s) (eq? (LexicalDeclaration-kind s) 'const))
                                    (append-map (lambda (b) (bound-names (LexicalBinding-target b)))
                                                (LexicalDeclaration-bindings s))
                                    []))
                                statements))
         (imported (append-map import-names (filter ImportDeclaration? module.items)))
         (ctx (context-with ctx (constants (append constants imported (map car (namespace-sources))))))
         (ctx (declare-types ctx (early-constants statements functions) statements))
         (vars (var-names statements))
         (direct (module-direct-vars statements vars))
         (hoisted (remove-all (append direct (map function-name functions)) vars)))
    (values
     (append (append-map (cut compile-import <> ctx) module.items)
             (append-map compile-export module.items))
     (append
     (map (lambda (name) `(js%def ,name ,VOID)) hoisted)
     (append-map (lambda (f) (define-forms (function-name f) (compile-function-value f ctx))) functions)
     (let loop ((items module.items) (defined hoisted))
       (match items
         ([] [])
         ([(? (lambda (item) (and result? (ExpressionStatement? item))) item)]
          [(compile-expression (ExpressionStatement-expression item) ctx)])
         ([item . items]
          (let ((values forms defined) (compile-item item ctx defined))
            (append forms (loop items defined))))))
     (if result? [] ['(js%run-event-loop!)])))))

;; the names from `const` that nothing uses before
(def (early-constants statements functions)
  (let (seen (referenced-names functions))
    (append-map
     (lambda (s)
       (let (names (if (and (LexicalDeclaration? s) (eq? (LexicalDeclaration-kind s) 'const))
                     (filter (lambda (name) (not (hash-get seen name))) (statement-names s))
                     []))
         (referenced-names s seen)
         names))
     statements)))

;; `direct-vars`, and the ones with a function that are only used in functions before. So a call of
;; those is still one of a known function.
(def (module-direct-vars statements vars)
  (let loop ((rest statements) (early []) (direct (direct-vars statements vars)))
    (match rest
      ([] direct)
      ([(? VariableStatement? s) . rest]
       (loop rest
             (append (direct-names s) early)
             (append (filter-map (lambda (d)
                                   (using (d :- VariableDeclaration)
                                     (and (BindingIdentifier? d.target)
                                          d.initializer
                                          (function-value? d.initializer)
                                          (not (memq (BindingIdentifier-name d.target) early))
                                          (BindingIdentifier-name d.target))))
                                 (VariableStatement-declarations s))
                     direct)))
      ([s . rest]
       (loop rest (append (direct-names s) (var-names s) early) direct)))))

;; the declaration in an export, with its name
(def (declared-statement item)
  (cond
   ((ExportDeclaration? item) [(ExportDeclaration-declaration item)])
   ((ExportDefaultDeclaration? item)
    (let (d (ExportDefaultDeclaration-declaration item))
      (if (and (or (declaration-function? d) (ClassDeclaration? d)) (declared-name d)) [d] [])))
   ((or (ImportDeclaration? item) (ExportFromDeclaration? item) (ExportNamedDeclaration? item)) [])
   (else [item])))

(def (declared-name d)
  (let (name (if (Class? d) (Class-name d) (Function-name d)))
    (and name (BindingIdentifier-name name))))

;; The definitions of one item, and the names that are defined now. A `var` can be declared twice.
(def (compile-item item ctx defined)
  (def (declarations ds defined)
    (let loop ((ds ds) (forms []) (defined defined))
      (match ds
        ([] (values forms defined))
        ([[target initializer . lexical?] . ds]
         (let* ((name (and (BindingIdentifier? target) (BindingIdentifier-name target)))
                (value (if initializer (compile-named initializer name ctx) VOID))
                (names (bound-names target))
                (bindings (if name [[name value]] (pattern-bindings target value ctx)))
                (bindings (if (and (not initializer) (not lexical?) (memq name defined)) [] bindings)))
           (loop ds
                 (append forms
                         (append-map (lambda (b)
                                       (with ([n v] b)
                                         (cond
                                          ((eq? n '%_) [v])
                                          ((memq n defined) [`(js%set! ,n ,v)])
                                          (else (define-forms n v)))))
                                     bindings))
                 (append names defined)))))))
  (cond
   ((or (ImportDeclaration? item) (ExportFromDeclaration? item) (ExportNamedDeclaration? item))
    (values [] defined))
   ((ExportDeclaration? item)
    (compile-item (ExportDeclaration-declaration item) ctx defined))
   ((ExportDefaultDeclaration? item)
    (let (d (ExportDefaultDeclaration-declaration item))
      (cond
       ((declaration-function? d)
        (values (if (Function-name d) [] (define-forms 'default (compile-function-value d ctx 'default))) defined))
       ((ClassDeclaration? d)
        (if (Class-name d)
          (compile-item d ctx defined)
          (values [`(js%def default ,(compile-class d ctx 'default))] defined)))
       (else
        (values (define-forms 'default (compile-named d 'default ctx)) defined)))))
   ((declaration-function? item) (values [] defined))
   ((LexicalDeclaration? item)
    (declarations (map (lambda (b) [(LexicalBinding-target b) (LexicalBinding-initializer b) . #t])
                       (LexicalDeclaration-bindings item))
                  defined))
   ((VariableStatement? item)
    (declarations (map (lambda (b) [(VariableDeclaration-target b) (VariableDeclaration-initializer b) . #f])
                       (VariableStatement-declarations item))
                  defined))
   ((ClassDeclaration? item)
    (values [`(js%def ,(declared-name item) ,(compile-class item ctx))] defined))
   (else
    (values [(compile-statement item VOID ctx)] defined))))

;; ":std/iter" is a module of a library, and "./a" a file
(def (module-specifier (s : StringLiteral))
  (let (str (string-value s))
    (if (string-prefix? ":" str) (string->symbol str) (at s str))))

(def (module-export-name x)
  (if (StringLiteral? x) (string->symbol (string-value x)) (IdentifierName-name x)))

(def (import-names (d : ImportDeclaration))
  (append (bound-names d.default) (bound-names d.namespace)
          (append-map (lambda (s) (bound-names (ImportSpecifier-local s))) (or d.named []))))

(def (compile-import item ctx)
  (cond
   ((ImportDeclaration? item)
    (using (d item :- ImportDeclaration)
      (let* ((from (module-specifier d.specifier))
             (names (append (if d.default [['default (BindingIdentifier-name d.default)]] [])
                            (map (lambda (s)
                                   (using (s :- ImportSpecifier)
                                     [(module-export-name s.imported) (BindingIdentifier-name s.local)]))
                                 (or d.named [])))))
        (append
         (cond
          ((pair? names) [(import-form from names)])
          (d.namespace [])
          (else [`(js%import ,from)]))
         (if d.namespace
           [(namespace-import (BindingIdentifier-name d.namespace) from)]
           [])))))
   ((ExportFromDeclaration? item)
    (using (d item :- ExportFromDeclaration)
      (let (from (module-specifier d.specifier))
        (if (NameSpaceExport? d.exports)
          (if (NameSpaceExport-name d.exports)
            (let (name (fresh "ns"))
              [(namespace-forms name from #t) ...
               `(js%export (rename: ,name ,(module-export-name (NameSpaceExport-name d.exports))))])
            [`(js%import ,from) `(js%export (import: ,from))])
          (let (names (map (lambda (s)
                             (using (s :- ExportSpecifier)
                               (list (module-export-name s.local) (fresh "e") (module-export-name s.exported))))
                           d.exports))
            [(import-form from (map (lambda (n) [(car n) (cadr n)]) names))
             `(js%export ,@(map (lambda (n) `(rename: ,(cadr n) ,(caddr n))) names))])))))
   (else [])))

(def (import-form from names)
  (let (renamed (filter (lambda (n) (not (eq? (car n) (cadr n)))) names))
    (if (null? renamed)
      `(js%import (js%only-in ,from ,@(map car names)))
      `(js%import (js%rename-in (js%only-in ,from ,@(map car names)) ,@renamed)))))

(def (compile-export item)
  (cond
   ((ExportDeclaration? item)
    (let (d (ExportDeclaration-declaration item))
      [`(js%export
         ,@(cond
            ((LexicalDeclaration? d)
             (append-map (lambda (b) (bound-names (LexicalBinding-target b))) (LexicalDeclaration-bindings d)))
            ((VariableStatement? d)
             (append-map (lambda (b) (bound-names (VariableDeclaration-target b)))
                         (VariableStatement-declarations d)))
            (else [(declared-name d)])))]))
   ((ExportDefaultDeclaration? item)
    (let* ((d (ExportDefaultDeclaration-declaration item))
           (name (and (or (declaration-function? d) (ClassDeclaration? d)) (declared-name d))))
      [(if name `(js%export (rename: ,name default)) '(js%export default))]))
   ((ExportNamedDeclaration? item)
    [`(js%export
       ,@(map (lambda (s)
                (using (s :- ExportSpecifier)
                  (let ((local (module-export-name s.local)) (exported (module-export-name s.exported)))
                    (if (eq? local exported) local `(rename: ,local ,exported)))))
              (ExportNamedDeclaration-specifiers item)))])
   (else [])))
