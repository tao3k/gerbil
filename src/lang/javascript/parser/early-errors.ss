;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the Early Error rules of ECMAScript, for a tree of grammar.ss
;;;
;;; The quotes are from ECMA-262, 17th edition. 5.2.5: “A special kind of static semantic
;;; rule is an Early Error Rule. [...] A conforming implementation must, prior to the first
;;; evaluation of a |Script| or |Module|, validate all of the early error rules of the
;;; productions used to parse that |Script| or |Module|.”
;;;
;;; This goes through the tree once. What a rule has to know of the nodes around it, such
;;; as IsStrict, is in a `context`. Each struct with rules of its own has a method
;;; `early-errors`, and for the others it's that of Node: only go on with the children.
(import (only-in :gerbil/runtime/hash HashTable)
        (for-syntax :gerbil/expander)
        ./ast
        ./cover
        ./regular-expression)
(export check-early-errors)

;; Raises a ParsecError for the first Syntax Error in a tree. `module?` and `strict?` are for a
;; tree that isn't a whole Module or Script.
(def (check-early-errors (node : Node) module?: (module? #f) strict?: (strict? #f))
  => :void
  (visit node
         (make-context (or module? strict?) module? #f #f #f #f
                       (new-scope 'function #f)
                       [] #f #f
                       #f #f #f #f [])))

;; `strict?` is IsStrict, and `module?` whether the goal symbol is Module.
;; `generator?` and `async?` are for the function around it.
;; `parameters?` is whether this is in the parameters of one, where there can't be a
;; YieldExpression or AwaitExpression, and `static-block?` whether it's in a ClassStaticBlock.
;; `labels` is a list of (name . loop?); `loop?` and `switch?` are whether there's one around it.
;; `super-call?`, `super-property?` and `new-target?` are whether these can be here.
;; `no-arguments?` is for ContainsArguments.
;; `private-names` is a list of symbols, or #f in what isn't a whole Script or Module
(defstruct context (strict? module? generator? async? parameters? static-block?
                    scope labels loop? switch?
                    super-call? super-property? new-target? no-arguments?
                    private-names)
  final: #t)

;; (context-with ctx (slot value) ...): a copy with other values
(defsyntax (context-with stx)
  (syntax-case stx ()
    ((_ ctx (slot value) ...)
     (with-syntax (((setter ...)
                    (stx-map (lambda (slot) (stx-identifier slot "context-" slot "-set!"))
                             #'(slot ...))))
       #'(let (new (struct-copy ctx))
           (setter new value) ...
           (:- new context))))))

(def (visit (node : Node) (ctx : context))
  {node.early-errors ctx})

(def (visit-all (nodes : :list) (ctx : context))
  (for-each (lambda (node) (when node (visit node ctx))) nodes))

(defmethod {early-errors Node}
  (lambda (self ctx)
    (for-each-child (lambda (node) (visit node ctx)) self)))

;; (def-early-errors (Struct self ctx) body ...)
(defrule (def-early-errors (type self ctx) body ...)
  (defmethod {early-errors type}
    (lambda (self ctx)
      (using ((self :- type)
              (ctx :- context))
        body ...))))

(defrule (visit-children self ctx)
  (for-each-child (cut visit <> ctx) self))

(defrule (error-if test node message)
  (when test (raise-syntax-error-at node message)))

;;; scopes: LexicallyDeclaredNames and VarDeclaredNames
;;;
;;; The spec has these as lists for each StatementList, and forbids duplicate entries in the
;;; first, and names that are in both. Here, `names` has what each name is at this place:
;;;
;;;   lexical    a `let`, `const`, class or import, or a function in a block
;;;   function   a FunctionDeclaration in a block of non-strict code
;;;   var        a `var`, here or in a block in this one; or a function that isn't in a block
;;;   parameter  one of the BoundNames of the FormalParameters
;;;   catch      the BindingIdentifier of a Catch
;;;
;;; `kind` is function (also for a Script), module or block.
(defstruct scope (kind outer names)
  final: #t)

(def (new-scope (kind : :symbol) outer)
  => scope
  (make-scope kind outer (make-hash-table-eq)))

(def (raise-duplicate (node : BindingIdentifier))
  (raise-syntax-error-at
   node (string-append "`" (symbol->string node.name) "` is declared already")))

;; `what` is lexical or function. 14.2.1, for B.3.2: “It is a Syntax Error if the
;; LexicallyDeclaredNames of |StatementList| contains any duplicate entries, unless [...] both of
;; the following conditions are true: IsStrict(this production) is *false*. The duplicate entries
;; are only bound by FunctionDeclarations.”
(def (declare-lexical (here : scope) (node : BindingIdentifier) (what : :symbol))
  (let (before (hash-get here.names node.name))
    (if (or (not before) (and (eq? before 'function) (eq? what 'function)))
      (hash-put! here.names node.name what)
      (raise-duplicate node))))

;; “It is a Syntax Error if any element of the LexicallyDeclaredNames of |StatementList| also
;; occurs in the VarDeclaredNames of |StatementList|.” Those are also the ones of the blocks in it.
(def (declare-var (here : scope) (node : BindingIdentifier))
  (case (hash-get here.names node.name)
    ((lexical function) (raise-duplicate node))
    ((parameter catch)  (void))
    (else               (hash-put! here.names node.name 'var)))
  (when (eq? here.kind 'block)
    (declare-var here.outer node)))

(def (inner-block (ctx : context))
  => context
  (context-with ctx (scope (new-scope 'block ctx.scope))))

;; BoundNames: the BindingIdentifiers of a target, of what has one, or of a list of these
(def (bound-names node)
  => :list
  (let recur ((x node) (rest []))
    => :list
    (cond
     ((BindingIdentifier? x)  [x . rest])
     ((BindingElement? x)     (recur (BindingElement-target x) rest))
     ((BindingRestElement? x) (recur (BindingRestElement-target x) rest))
     ((BindingProperty? x)    (recur (BindingProperty-element x) rest))
     ((ObjectBindingPattern? x)
      (recur (ObjectBindingPattern-properties x) (recur (ObjectBindingPattern-rest x) rest)))
     ((ArrayBindingPattern? x)
      (recur (ArrayBindingPattern-elements x) (recur (ArrayBindingPattern-rest x) rest)))
     ((VariableDeclaration? x) (recur (VariableDeclaration-target x) rest))
     ((LexicalBinding? x)      (recur (LexicalBinding-target x) rest))
     ((pair? x)                (recur (car x) (recur (cdr x) rest)))
     (else                     (: rest :list)))))

;;; 13.1 Identifiers

;; 13.1.1: “Identifier : IdentifierName but not ReservedWord. It is a Syntax Error if
;; IsStrict(this phrase) is *true* and the StringValue of |IdentifierName| is one of
;; *"implements"*, *"interface"*, *"let"*, *"package"*, *"private"*, *"protected"*, *"public"*,
;; *"static"*, or *"yield"*.”
(def strict-reserved-words
  '(implements interface let package private protected public static yield))

(def (check-name (node : Node) (name : :symbol) (ctx : context))
  (def (forbidden)
    (raise-syntax-error-at
     node (string-append "`" (symbol->string name) "` can't be a name here")))
  (case name
    ((yield)
     ;; “It is a Syntax Error if this production has a [Yield] parameter and the StringValue of
     ;; |Identifier| is *"yield"*.”
     (when (or ctx.generator? ctx.strict?) (forbidden)))
    ((await)
     ;; “It is a Syntax Error if the goal symbol of the syntactic grammar is |Module| and the
     ;; StringValue of |IdentifierName| is *"await"*.” And as for yield.
     (when (or ctx.async? ctx.module? ctx.static-block?) (forbidden)))
    (else
     (when (and ctx.strict? (memq name strict-reserved-words)) (forbidden)))))

(def-early-errors (IdentifierReference self ctx)
  (check-name self self.name ctx)
  ;; “It is a Syntax Error if |Initializer| is present and ContainsArguments of |Initializer| is
  ;; *true*.” And for a ClassStaticBlockStatementList.
  (error-if (and ctx.no-arguments? (eq? self.name 'arguments))
            self "`arguments` can't be here"))

(def-early-errors (LabelIdentifier self ctx)
  (check-name self self.name ctx))

;; “BindingIdentifier : Identifier. It is a Syntax Error if IsStrict(this production) is *true* and
;; the StringValue of |Identifier| is either *"arguments"* or *"eval"*.”
(def-early-errors (BindingIdentifier self ctx)
  (check-name self self.name ctx)
  (check-strict-binding self ctx))

(def (check-strict-binding (node : BindingIdentifier) (ctx : context))
  (error-if (and ctx.strict? (memq node.name '(eval arguments)))
            node "`eval` and `arguments` can't be bound in strict mode code"))

;;; 13.2 Primary Expression

;; 12.9.3.1: “NumericLiteral :: LegacyOctalIntegerLiteral, DecimalIntegerLiteral ::
;; NonOctalDecimalIntegerLiteral. It is a Syntax Error if IsStrict(this production) is *true*.”
(def-early-errors (NumericLiteral self ctx)
  (error-if (and ctx.strict?
                 (fx> (string-length self.raw) 1)
                 (eqv? (string-ref self.raw 0) #\0)
                 (char-numeric? (string-ref self.raw 1)))
            self "a number can't start with a 0 in strict mode code"))

;; 12.9.4.1: “EscapeSequence :: LegacyOctalEscapeSequence, NonOctalDecimalEscapeSequence. It is a
;; Syntax Error if IsStrict(this production) is *true*.”
(def-early-errors (StringLiteral self ctx)
  (error-if (and ctx.strict? (legacy-escape? self.raw))
            self "an octal escape sequence can't be in strict mode code"))

;; a `\` with a digit after it, except a 0 without another digit
(def (legacy-escape? (raw : :string))
  => :boolean
  (def last (fx1- (string-length raw)))
  (let loop ((i 0))
    => :boolean
    (cond
     ((fx>= i last) #f)
     ((not (eqv? (string-ref raw i) #\\)) (loop (fx1+ i)))
     (else
      (let (c (string-ref raw (fx1+ i)))
        (if (char<=? #\0 c #\9)
          (or (not (eqv? c #\0))
              (char<=? #\0 (string-ref raw (fx+ i 2)) #\9)
              (loop (fx+ i 2)))
          (loop (fx+ i 2))))))))

;; “PrimaryExpression : RegularExpressionLiteral. It is a Syntax Error if
;; IsValidRegularExpressionLiteral(|RegularExpressionLiteral|) is *false*.”
(def-early-errors (RegularExpressionLiteral self ctx)
  (let (wrong (regular-expression-error self.body self.flags))
    (error-if wrong self wrong)))

(def-early-errors (ObjectLiteral self ctx)
  ;; “It is a Syntax Error if the PropertyNameList of |PropertyDefinitionList| contains any
  ;; duplicate entries for *"__proto__"* and at least two of those entries were obtained from
  ;; productions of the form PropertyDefinition : PropertyName `:` AssignmentExpression.”
  (let (protos (filter (lambda (x)
                         (and (PropertyDefinition? x)
                              (equal? (property-name (PropertyDefinition-name x)) "__proto__")))
                       self.properties))
    (error-if (and (pair? protos) (pair? (cdr protos)))
              (cadr protos) "there can be only one `__proto__:`"))
  (visit-children self ctx))

;; “PropertyDefinition : CoverInitializedName. It is a Syntax Error if any source text is matched by
;; this production.” Those in a pattern aren't there anymore.
(def-early-errors (CoverInitializedName self ctx)
  (raise-syntax-error-at self "`=` can only be here in a pattern"))

;; PropName: a string, or #f if it's computed
(def (property-name (name : Node))
  (cond
   ((IdentifierName? name) (symbol->string (IdentifierName-name name)))
   ((StringLiteral? name)  (StringLiteral-value name))
   (else #f)))

;;; 13.3 Left-Hand-Side Expressions

;; AllPrivateIdentifiersValid: “MemberExpression : MemberExpression `.` PrivateIdentifier. If
;; _names_ contains the StringValue of |PrivateIdentifier|, then [...]. Return *false*.”
(def-early-errors (PrivateIdentifier self ctx)
  (unless (memq self.name ctx.private-names)
    (raise-syntax-error-at
     self (string-append "no class here has a `#" (symbol->string self.name) "`"))))

;; “It is a Syntax Error if |FunctionBody| Contains |SuperProperty| is *true*.” And so on, for where
;; there isn't a method around it.
(def-early-errors (SuperProperty self ctx)
  (error-if (not ctx.super-property?) self "`super` can only be in a method")
  (visit-children self ctx))

;; “It is a Syntax Error if |ClassHeritage| is not present and [...]”, “It is a Syntax Error if the
;; PropName of |MethodDefinition| is not *"constructor"* and HasDirectSuper of |MethodDefinition| is
;; *true*.” And so on.
(def-early-errors (SuperCall self ctx)
  (error-if (not ctx.super-call?)
            self "`super()` can only be in the constructor of a class with `extends`")
  (visit-children self ctx))

;; “It is a Syntax Error if |StatementList| Contains |NewTarget|”
(def-early-errors (NewTarget self ctx)
  (error-if (not ctx.new-target?) self "`new.target` can only be in a function"))

;; “ImportMeta : `import` `.` `meta`. It is a Syntax Error if the syntactic goal symbol is not
;; |Module|.”
(def-early-errors (ImportMeta self ctx)
  (error-if (not ctx.module?) self "`import.meta` can only be in a module"))

;;; 13.4 - 13.15 Operators

;; AssignmentTargetType: simple, web-compat or invalid
(def (assignment-target-type (node : Node) (ctx : context))
  => :symbol
  (cond
   ((IdentifierReference? node)
    ;; “If IsStrict(this |IdentifierReference|) is *true* and the StringValue of |Identifier| is
    ;; either *"eval"* or *"arguments"*, return ~invalid~.”
    (if (and ctx.strict? (memq (IdentifierReference-name node) '(eval arguments)))
      'invalid
      'simple))
   ((or (MemberExpression? node) (SuperProperty? node))
    'simple)
   ((ParenthesizedExpression? node)
    (assignment-target-type (ParenthesizedExpression-expression node) ctx))
   ;; “If the host is a web browser or otherwise supports [it] and IsStrict(this |CallExpression|)
   ;; is *false*, then [...] Return ~web-compat~.”
   ((and (CallExpression? node) (not ctx.strict?))
    'web-compat)
   (else
    'invalid)))

(def (check-target (node : Node) (ctx : context) (types : :list))
  (unless (memq (assignment-target-type node ctx) types)
    (raise-syntax-error-at node "this can't be assigned to")))

(def (pattern? (node : Node))
  => :boolean
  (or (ObjectAssignmentPattern? node) (ArrayAssignmentPattern? node)))

;; “It is an early Syntax Error if the AssignmentTargetType of |LeftHandSideExpression| is
;; ~invalid~.”
(def-early-errors (UpdateExpression self ctx)
  (check-target self.argument ctx '(simple web-compat))
  (visit-children self ctx))

;; “UnaryExpression : `delete` UnaryExpression. It is a Syntax Error if IsStrict(the
;; |UnaryExpression|) is *true* and the derived |UnaryExpression| is PrimaryExpression :
;; IdentifierReference, MemberExpression : MemberExpression `.` PrivateIdentifier, [...]”
(def-early-errors (UnaryExpression self ctx)
  (when (eq? self.operator 'delete)
    (let loop ((e self.argument))
      (cond
       ;; “This rule is recursively applied.”
       ((ParenthesizedExpression? e)
        (loop (ParenthesizedExpression-expression e)))
       ((IdentifierReference? e)
        (error-if ctx.strict? self "a name can't be deleted in strict mode code"))
       ((or (and (MemberExpression? e)
                 (PrivateIdentifier? (MemberExpression-property e)))
            (and (OptionalExpression? e)
                 (PrivateIdentifier? (last (OptionalExpression-chain e)))))
        (raise-syntax-error-at self "a private name can't be deleted")))))
  (visit-children self ctx))

(def-early-errors (AssignmentExpression self ctx)
  (cond
   ;; “If |LeftHandSideExpression| is neither an |ObjectLiteral| nor an |ArrayLiteral|, it is a
   ;; Syntax Error if the AssignmentTargetType of |LeftHandSideExpression| is ~invalid~.”
   ((eq? self.operator '=)
    (unless (pattern? self.target)
      (check-target self.target ctx '(simple web-compat))))
   ;; “LeftHandSideExpression `&&=` AssignmentExpression [...]. It is a Syntax Error if the
   ;; AssignmentTargetType of |LeftHandSideExpression| is not ~simple~.”
   ((memq self.operator logical-assignments)
    (check-target self.target ctx '(simple)))
   (else
    (check-target self.target ctx '(simple web-compat))))
  (visit-children self ctx))

(def logical-assignments (map string->symbol '("&&=" "||=" "??=")))

;; 13.15.5.1: “DestructuringAssignmentTarget : LeftHandSideExpression. [...] it is a Syntax Error if
;; the AssignmentTargetType of |LeftHandSideExpression| is not ~simple~.”
(def (check-destructuring-target (target :? Node) (ctx : context))
  (when (and target (not (pattern? target)))
    (check-target target ctx '(simple))))

(def-early-errors (AssignmentElement self ctx)
  (check-destructuring-target self.target ctx)
  (visit-children self ctx))

(def-early-errors (ObjectAssignmentPattern self ctx)
  (check-destructuring-target self.rest ctx)
  (visit-children self ctx))

(def-early-errors (ArrayAssignmentPattern self ctx)
  (check-destructuring-target self.rest ctx)
  (visit-children self ctx))

;; “It is a Syntax Error if |ArrowParameters| Contains |YieldExpression| is *true*.” And for other
;; parameters.
(def-early-errors (YieldExpression self ctx)
  (error-if ctx.parameters? self "`yield` can't be in the parameters")
  (visit-children self ctx))

;; “It is a Syntax Error if |ArrowParameters| Contains |AwaitExpression| is *true*.” And “if
;; |ClassStaticBlockStatementList| Contains `await` is *true*.”
(def-early-errors (AwaitExpression self ctx)
  (error-if ctx.parameters? self "`await` can't be in the parameters")
  (error-if ctx.static-block? self "`await` can't be in a static block")
  (visit-children self ctx))

;;; 14 Statements and Declarations

(def-early-errors (Block self ctx)
  (visit-all self.statements (inner-block ctx)))

(def-early-errors (LexicalDeclaration self ctx)
  (declare-lexical-names (bound-names self.bindings) ctx)
  (visit-children self ctx))

;; “It is a Syntax Error if the BoundNames of |BindingList| contains *"let"*. It is a Syntax Error if
;; the BoundNames of |BindingList| contains any duplicate entries.”
(def (declare-lexical-names (names : :list) (ctx : context))
  (for-each
    (lambda (name)
      (error-if (eq? (BindingIdentifier-name name) 'let)
                name "`let` can't be declared with `let` or `const`")
      (declare-lexical ctx.scope name 'lexical))
    names))

(def-early-errors (VariableDeclaration self ctx)
  (for-each (cut declare-var ctx.scope <>) (bound-names self.target))
  (visit-children self ctx))

;; “It is a Syntax Error if IsLabelledFunction(|Statement|) is *true*.”
(def (check-body (statement : Node))
  (let loop ((item statement))
    (when (LabelledStatement? item)
      (let (item (LabelledStatement-item item))
        (error-if (FunctionDeclaration? item) item "a function can't be here")
        (loop item)))))

(def-early-errors (IfStatement self ctx)
  (visit self.test ctx)
  (for-each
    (lambda (clause)
      (when clause
        (check-body clause)
        ;; B.3.3: “This production only applies when parsing non-strict code. Source text matched
        ;; by this production is processed as if each matching occurrence of
        ;; |FunctionDeclaration[?Yield, ?Await, ~Default]| was the sole |StatementListItem| of a
        ;; |BlockStatement|”
        (if (FunctionDeclaration? clause)
          (begin
            (error-if ctx.strict? clause "a function can't be here in strict mode code")
            (visit clause (inner-block ctx)))
          (visit clause ctx))))
    [self.consequent self.alternate]))

(def (visit-loop-body (body : Node) (ctx : context))
  (check-body body)
  (visit body (context-with ctx (loop? #t))))

(def-early-errors (DoWhileStatement self ctx)
  (visit-loop-body self.body ctx)
  (visit self.test ctx))

(def-early-errors (WhileStatement self ctx)
  (visit self.test ctx)
  (visit-loop-body self.body ctx))

;; “It is a Syntax Error if any element of the BoundNames of |LexicalDeclaration| also occurs in the
;; VarDeclaredNames of |Statement|.” So what the loop declares is in a block around its body.
(def-early-errors (ForStatement self ctx)
  (let (ctx (inner-block ctx))
    (visit-all [self.initializer self.test self.update] ctx)
    (visit-loop-body self.body ctx)))

(def-early-errors (ForInStatement self ctx)
  ;; B.3.5: “This production only applies when parsing non-strict code.”
  (error-if (and ctx.strict?
                 (VariableDeclaration? self.left)
                 (VariableDeclaration-initializer self.left))
            self.left "a variable of this loop can't have an initializer in strict mode code")
  (visit-for self.left self.right self.body ctx))

(def-early-errors (ForOfStatement self ctx)
  (visit-for self.left self.right self.body ctx))

(def (visit-for (left : Node) (right : Node) (body : Node) (ctx : context))
  ;; “it is a Syntax Error if the AssignmentTargetType of |LeftHandSideExpression| is ~invalid~.”
  (unless (or (VariableDeclaration? left) (ForDeclaration? left) (pattern? left))
    (check-target left ctx '(simple web-compat)))
  (let (ctx (inner-block ctx))
    ;; “It is a Syntax Error if the BoundNames of |ForDeclaration| contains *"let"*. It is a Syntax
    ;; Error if any element of the BoundNames of |ForDeclaration| also occurs in the
    ;; VarDeclaredNames of |Statement|. It is a Syntax Error if the BoundNames of |ForDeclaration|
    ;; contains any duplicate entries.”
    (when (ForDeclaration? left)
      (declare-lexical-names (bound-names (ForDeclaration-target left)) ctx))
    (visit left ctx)
    (visit right ctx)
    (visit-loop-body body ctx)))

;; 14.8.1: “It is a Syntax Error if this |ContinueStatement| is not nested, directly or indirectly
;; (but not crossing function or `static` initialization block boundaries), within an
;; |IterationStatement|.” And ContainsUndefinedContinueTarget.
(def-early-errors (ContinueStatement self ctx)
  (error-if (not ctx.loop?) self "`continue` can only be in a loop")
  (when self.label
    (visit self.label ctx)
    (let (found (assq (LabelIdentifier-name self.label) ctx.labels))
      (error-if (not (and found (cdr found))) self.label "there is no loop with this label here"))))

;; 14.9.1: “It is a Syntax Error if this |BreakStatement| is not nested, directly or indirectly (but
;; not crossing function or `static` initialization block boundaries), within an
;; |IterationStatement| or a |SwitchStatement|.” With a label, ContainsUndefinedBreakTarget.
(def-early-errors (BreakStatement self ctx)
  (if self.label
    (begin
      (visit self.label ctx)
      (error-if (not (assq (LabelIdentifier-name self.label) ctx.labels))
                self.label "there is no such label here"))
    (error-if (not (or ctx.loop? ctx.switch?))
              self "`break` can only be in a loop or `switch`")))

;; 14.11.1: “It is a Syntax Error if IsStrict(this production) is *true*.”
(def-early-errors (WithStatement self ctx)
  (error-if ctx.strict? self "`with` can't be in strict mode code")
  (check-body self.body)
  (visit-children self ctx))

;; “It is a Syntax Error if the LexicallyDeclaredNames of |CaseBlock| contains any duplicate entries”:
;; the clauses are one block together
(def-early-errors (SwitchStatement self ctx)
  (visit self.discriminant ctx)
  (visit-all self.clauses (context-with (inner-block ctx) (switch? #t))))

(def-early-errors (LabelledStatement self ctx)
  (visit self.label ctx)
  (let (name (LabelIdentifier-name self.label))
    ;; ContainsDuplicateLabels
    (error-if (assq name ctx.labels) self.label "this label is there already")
    ;; 14.13.1: “LabelledItem : FunctionDeclaration. It is a Syntax Error if any source text is
    ;; matched by this production, unless that source text is non-strict code”
    (error-if (and ctx.strict? (FunctionDeclaration? self.item))
              self.item "a function can't have a label in strict mode code")
    (visit self.item
           (context-with ctx (labels [(cons name (labelled-loop? self.item)) . ctx.labels])))))

(def (labelled-loop? (item : Node))
  => :boolean
  (if (LabelledStatement? item)
    (labelled-loop? (LabelledStatement-item item))
    (or (DoWhileStatement? item) (WhileStatement? item) (ForStatement? item)
        (ForInStatement? item) (ForOfStatement? item))))

(def-early-errors (Catch self ctx)
  (let ((ctx (inner-block ctx))
        (statements (Block-statements self.block)))
    (when self.parameter
      ;; 14.15.1: “It is a Syntax Error if the BoundNames of |CatchParameter| contains any duplicate
      ;; elements. It is a Syntax Error if any element of the BoundNames of |CatchParameter| also
      ;; occurs in the LexicallyDeclaredNames of |Block|. It is a Syntax Error if any element of the
      ;; BoundNames of |CatchParameter| also occurs in the VarDeclaredNames of |Block|, unless
      ;; |CatchParameter| is CatchParameter : BindingIdentifier”
      (if (BindingIdentifier? self.parameter)
        (hash-put! (scope-names (context-scope ctx)) (BindingIdentifier-name self.parameter) 'catch)
        (for-each (cut declare-lexical (context-scope ctx) <> 'lexical) (bound-names self.parameter)))
      (visit self.parameter ctx))
    (visit-all statements ctx)))

;;; 15 Functions and Classes

;; 11.2.1: “A Directive Prologue is the longest sequence of |ExpressionStatement|s occurring as the
;; initial |StatementListItem|s or |ModuleItem|s [...] and where each |ExpressionStatement| in the
;; sequence consists entirely of a |StringLiteral| token followed by a semicolon. [...] A Use Strict
;; Directive is an |ExpressionStatement| in a Directive Prologue whose |StringLiteral| is either of
;; the exact code point sequences `"use strict"` or `'use strict'`.”
(def (use-strict? (statements : :list))
  => :boolean
  (match statements
    ([(? ExpressionStatement? statement) . rest]
     (let (e (ExpressionStatement-expression statement))
       (and (StringLiteral? e)
            (or (and (member (StringLiteral-raw e) '("\"use strict\"" "'use strict'")) #t)
                (use-strict? rest)))))
    (else #f)))

;; IsSimpleParameterList
(def (simple-parameters? (parameters : :list))
  => :boolean
  (andmap (lambda (x)
            (and (BindingElement? x)
                 (BindingIdentifier? (BindingElement-target x))
                 (not (BindingElement-initializer x))))
          parameters))

;; The rules that all functions have. `unique?` is whether these are UniqueFormalParameters;
;; `inner` is the context of the body for what depends on the kind of function.
(def (visit-function (self : Function) (ctx : context) (inner : context) (unique? : :boolean))
  (let* ((statements (if (FunctionBody? self.body) (FunctionBody-statements self.body) []))
         (directive? (use-strict? statements))
         (strict? (or ctx.strict? directive?))
         (simple? (simple-parameters? self.parameters))
         (scope (new-scope 'function #f))
         (inner (context-with inner
                  (strict? strict?) (scope scope) (static-block? #f)
                  (labels []) (loop? #f) (switch? #f))))
    ;; “It is a Syntax Error if FunctionBodyContainsUseStrict of |FunctionBody| is *true* and
    ;; IsSimpleParameterList of |FormalParameters| is *false*.”
    (error-if (and directive? (not simple?))
              self "`use strict` can't be in a function with these parameters")
    (for-each
      (lambda (name)
        (using (name : BindingIdentifier)
          ;; “It is a Syntax Error if the BoundNames of |FormalParameters| contains any duplicate
          ;; elements.”
          (error-if (and (hash-get (scope-names scope) name.name)
                         (or unique? strict? (not simple?)))
                    name "there is a parameter with this name already")
          ;; “It is a Syntax Error if any element of the BoundNames of |FormalParameters| also
          ;; occurs in the LexicallyDeclaredNames of |FunctionBody|.”
          (hash-put! (scope-names scope) name.name 'parameter)))
      (bound-names self.parameters))
    (visit-all self.parameters
               (context-with inner
                 (parameters? #t)
                 ;; what isn't there after an arrow can be in its parameters
                 (generator? (or (context-generator? inner)
                                 (and (arrow? self) ctx.generator?)))
                 (async? (or (context-async? inner)
                             (and (arrow? self) ctx.async?)))))
    (if (FunctionBody? self.body)
      (visit-all statements inner)
      (visit self.body inner))))

(def (arrow? (self : Function))
  => :boolean
  (or (ArrowFunction? self) (AsyncArrowFunction? self)))

;; “It is a Syntax Error if |FormalParameters| Contains |SuperProperty| is *true*. [...]
;; |FunctionBody| Contains |SuperProperty| [...] |SuperCall|”: there's no `super` in these
(def (plain-function-context (ctx : context) (generator? : :boolean) (async? : :boolean))
  => context
  (context-with ctx
    (generator? generator?) (async? async?) (parameters? #f) (static-block? #f)
    (super-call? #f) (super-property? #f) (new-target? #t) (no-arguments? #f)))

;; “If |BindingIdentifier| is present and IsStrict(|BindingIdentifier|) is *true*, it is a Syntax
;; Error if the StringValue of |BindingIdentifier| is either *"eval"* or *"arguments"*.” That's
;; also strict mode code if the function makes it that.
(def (visit-function-name (self : Function) (ctx : context))
  (when self.name
    (visit self.name
           (context-with ctx
             (strict? (or ctx.strict?
                          (use-strict? (FunctionBody-statements self.body))))))))

(defrule (def-function-errors (expression declaration) generator? async?)
  (begin
    (def-early-errors (expression self ctx)
      (let (inner (plain-function-context ctx generator? async?))
        (visit-function-name self inner)
        (visit-function self ctx inner #f)))
    (def-early-errors (declaration self ctx)
      (declare-function self ctx)
      (visit-function-name self ctx)
      (visit-function self ctx (plain-function-context ctx generator? async?) #f))))

(def-function-errors (FunctionExpression       FunctionDeclaration)       #f #f)
(def-function-errors (GeneratorExpression      GeneratorDeclaration)      #t #f)
(def-function-errors (AsyncFunctionExpression  AsyncFunctionDeclaration)  #f #t)
(def-function-errors (AsyncGeneratorExpression AsyncGeneratorDeclaration) #t #t)

;; TopLevelLexicallyDeclaredNames: “At the top level of a function, or script, function declarations
;; are treated like var declarations rather than like lexical declarations.” LexicallyDeclaredNames of
;; a ModuleItemList: “At the top level of a |Module|, function declarations are treated like lexical
;; declarations rather than like var declarations.”
(def (declare-function (self : Function) (ctx : context))
  (when self.name
    (if (eq? (scope-kind ctx.scope) 'function)
      (declare-var ctx.scope self.name)
      (declare-lexical ctx.scope self.name
                       (if (and (FunctionDeclaration? self) (not ctx.strict?))
                         'function
                         'lexical)))))

;; 15.3: an arrow function has the `super`, `new.target` and `arguments` of what is around it
(def-early-errors (ArrowFunction self ctx)
  (visit-function self ctx
                  (context-with ctx (generator? #f) (async? #f) (parameters? #f))
                  #t))

(def-early-errors (AsyncArrowFunction self ctx)
  (visit-function self ctx
                  (context-with ctx (generator? #f) (async? #t) (parameters? #f))
                  #t))

;; a method in an object; for those in a class, see visit-method
(def-early-errors (MethodDefinition self ctx)
  (visit-method self ctx #f))

(def (visit-method (self : MethodDefinition) (ctx : context) (super-call? : :boolean))
  (visit self.name ctx)
  (visit-function self ctx
                  (context-with (plain-function-context
                                 ctx
                                 (and (memq self.kind '(generator async-generator)) #t)
                                 (and (memq self.kind '(async async-generator)) #t))
                    (super-property? #t)
                    (super-call? super-call?))
                  #t))

(def-early-errors (ClassDeclaration self ctx)
  (when self.name (declare-lexical ctx.scope self.name 'lexical))
  (visit-class self ctx))

(def-early-errors (ClassExpression self ctx)
  (visit-class self ctx))

;; 11.2.2: “All parts of a |ClassDeclaration| or a |ClassExpression| are strict mode code.”
(def (visit-class (self : Class) (ctx : context))
  (let* ((ctx (context-with ctx (strict? #t)))
         (names (private-bound-identifiers self.elements))
         (body (context-with ctx (private-names (append names (context-private-names ctx))))))
    (visit-all [self.name self.heritage] ctx)
    (check-constructors self.elements)
    (for-each (cut visit-class-element <> body (and self.heritage #t)) self.elements)))

;; PrivateBoundIdentifiers: “It is a Syntax Error if the PrivateBoundIdentifiers of
;; |ClassElementList| contains any duplicate entries, unless the name is used once for a getter and
;; once for a setter and in no other entries, and the getter and setter are either both static or
;; both non-static.”
(def (private-bound-identifiers (elements : :list))
  => :list
  (def uses (make-hash-table-eq))
  (for-each
    (lambda (element)
      (let ((values name use)
            (cond
             ((MethodDefinition? element)
              (values (Function-name element)
                      (cons (MethodDefinition-kind element) (MethodDefinition-static? element))))
             ((FieldDefinition? element)
              (values (FieldDefinition-name element) '(field . #f)))
             (else (values #f #f))))
        (when (PrivateIdentifier? name)
          (using (name :- PrivateIdentifier)
            ;; “It is a Syntax Error if the StringValue of |PrivateIdentifier| is *"#constructor"*.”
            (error-if (eq? name.name 'constructor) name "`#constructor` can't be the name")
            (let (before (hash-get uses name.name))
              (error-if (and before
                             (not (member before
                                          (case (car use)
                                            ((get) [(cons 'set (cdr use))])
                                            ((set) [(cons 'get (cdr use))])
                                            (else  [])))))
                        name "there is a private name like this already")
              ;; after a getter and a setter, nothing else can have the name
              (hash-put! uses name.name (if before 'both use)))))))
    elements)
  (hash-keys uses))

;; “It is a Syntax Error if the PrototypePropertyNameList of |ClassElementList| contains more than one
;; occurrence of *"constructor"*.”
(def (check-constructors (elements : :list))
  (let (constructors (filter constructor? elements))
    (error-if (and (pair? constructors) (pair? (cdr constructors)))
              (cadr constructors) "there can be only one constructor")))

(def (constructor? element)
  => :boolean
  (and (MethodDefinition? element)
       (not (MethodDefinition-static? element))
       (equal? (property-name (Function-name element)) "constructor")))

(def (visit-class-element (element : Node) (ctx : context) (derived? : :boolean))
  (cond
   ((MethodDefinition? element)
    (using (element :- MethodDefinition)
      ;; “It is a Syntax Error if the PropName of |MethodDefinition| is *"constructor"* and
      ;; SpecialMethod of |MethodDefinition| is *true*.”
      (error-if (and (constructor? element) (not (eq? element.kind 'method)))
                element "a constructor has to be a normal method")
      ;; “ClassElement : `static` MethodDefinition. [...] It is a Syntax Error if the PropName of
      ;; |MethodDefinition| is *"prototype"*.”
      (error-if (and element.static? (equal? (property-name element.name) "prototype"))
                element "`prototype` can't be a static method")
      (visit-method element ctx (and derived? (constructor? element)))))
   ((FieldDefinition? element)
    (using (element :- FieldDefinition)
      (let (name (property-name element.name))
        ;; “ClassElement : FieldDefinition `;`. It is a Syntax Error if the PropName of
        ;; |FieldDefinition| is *"constructor"*. ClassElement : `static` FieldDefinition `;`. It is a
        ;; Syntax Error if the PropName of |FieldDefinition| is either *"prototype"* or
        ;; *"constructor"*.”
        (error-if (or (equal? name "constructor")
                      (and element.static? (equal? name "prototype")))
                  element "a field can't have this name"))
      (visit element.name ctx)
      (when element.initializer
        (visit element.initializer (initializer-context ctx)))))
   (else
    (using (element :- ClassStaticBlock)
      (let (inner (initializer-context ctx))
        (visit-all element.statements
                   (context-with inner
                     (static-block? #t)
                     (scope (new-scope 'function #f)))))))))

;; An Initializer and a ClassStaticBlock: “It is a Syntax Error if |Initializer| is present and
;; |Initializer| Contains |SuperCall| is *true*.” They are evaluated as the body of a method.
(def (initializer-context (ctx : context))
  => context
  (context-with ctx
    (generator? #f) (async? #f) (parameters? #f) (static-block? #f)
    (super-call? #f) (super-property? #t) (new-target? #t) (no-arguments? #t)
    (labels []) (loop? #f) (switch? #f)))

;;; 16 Scripts and Modules

(def-early-errors (Script self ctx)
  (visit-all self.statements
             (context-with ctx (strict? (or ctx.strict? (use-strict? self.statements))))))

(def-early-errors (Module self ctx)
  ;; “Module code is always strict mode code.”
  (let (ctx (context-with ctx (strict? #t) (module? #t) (scope (new-scope 'module #f))))
    (visit-all self.items ctx)
    (check-exports self.items (scope-names (context-scope ctx)))))

(def-early-errors (ImportDeclaration self ctx)
  ;; “It is a Syntax Error if the BoundNames of |ImportDeclaration| contains any duplicate entries.”
  (for-each
    (lambda (name)
      (when name (declare-lexical ctx.scope name 'lexical)))
    [self.default self.namespace (map ImportSpecifier-local (or self.named [])) ...])
  (check-attributes self.attributes)
  (visit-children self ctx))

(def-early-errors (ExportFromDeclaration self ctx)
  (check-attributes self.attributes)
  (visit-children self ctx))

;; “It is a Syntax Error if WithClauseToAttributes of |WithClause| has two different entries _a_ and
;; _b_ such that _a_.[[Key]] is _b_.[[Key]].”
(def (check-attributes (entries : :list))
  (let loop ((entries entries) (keys []))
    (match entries
      ([entry . rest]
       (let (key (property-name (WithEntry-key entry)))
         (error-if (member key keys) entry "this attribute is there already")
         (loop rest [key . keys])))
      (else (void)))))

;; the StringValue of a ModuleExportName
(def (export-name (node : Node))
  => :symbol
  (if (IdentifierName? node)
    (:- (IdentifierName-name node) :symbol)
    (let (value (StringLiteral-value node))
      ;; “ModuleExportName : StringLiteral. It is a Syntax Error if IsStringWellFormedUnicode(SV of
      ;; |StringLiteral|) is *false*.”
      (if (string? value)
        (string->symbol value)
        (:- (raise-syntax-error-at node "this name isn't well-formed Unicode") :symbol)))))

(def-early-errors (ImportSpecifier self ctx)
  (export-name self.imported)
  (visit self.local ctx))

;; `declared` is the names of the scope of the module
(def (check-exports (items : :list) (declared : HashTable))
  (def exported (make-hash-table-eq))
  ;; “It is a Syntax Error if the ExportedNames of |ModuleItemList| contains any duplicate entries.”
  (def (add (node : Node) (name : :symbol))
    (error-if (hash-get exported name) node "this name is exported already")
    (hash-put! exported name #t))
  (for-each
    (lambda (item)
      (cond
       ((ExportDefaultDeclaration? item)
        (add item 'default))
       ((ExportDeclaration? item)
        (for-each (lambda (name) (add name (BindingIdentifier-name name)))
                  (declared-names (ExportDeclaration-declaration item))))
       ((ExportNamedDeclaration? item)
        (for-each
          (lambda (specifier)
            (using (specifier : ExportSpecifier)
              (check-local-export specifier.local declared)
              (add specifier (export-name specifier.exported))))
          (ExportNamedDeclaration-specifiers item)))
       ((ExportFromDeclaration? item)
        (let (exports (ExportFromDeclaration-exports item))
          (if (NameSpaceExport? exports)
            (when (NameSpaceExport-name exports)
              (add exports (export-name (NameSpaceExport-name exports))))
            (for-each
              (lambda (specifier)
                (using (specifier : ExportSpecifier)
                  (export-name specifier.local)
                  (add specifier (export-name specifier.exported))))
              exports))))))
    items))

;; BoundNames of a declaration
(def (declared-names (node : Node))
  => :list
  (cond
   ((VariableStatement? node)  (bound-names (VariableStatement-declarations node)))
   ((LexicalDeclaration? node) (bound-names (LexicalDeclaration-bindings node)))
   ((Class? node)              [(Class-name node)])
   (else                       [(Function-name node)])))

(def (check-local-export (local : Node) (declared : HashTable))
  ;; “ExportDeclaration : `export` NamedExports `;`. It is a Syntax Error if the ReferencedBindings of
  ;; |NamedExports| contains any |StringLiteral|s. For each |IdentifierName| _n_ in the
  ;; ReferencedBindings of |NamedExports|: It is a Syntax Error if the StringValue of _n_ is a
  ;; |ReservedWord|”. Such a word can't be declared either, so that is the next rule.
  (error-if (StringLiteral? local) local "a string can only be here with `from`")
  ;; “It is a Syntax Error if any element of the ExportedBindings of |ModuleItemList| does not also
  ;; occur in either the VarDeclaredNames of |ModuleItemList|, or the LexicallyDeclaredNames of
  ;; |ModuleItemList|.”
  (error-if (not (hash-get declared (IdentifierName-name local)))
            local "there is nothing with this name in the module"))
