;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the structs of ECMAScript
;;;
;;; A struct has the name of the nonterminal of ECMA-262 that it is the parse of. The
;;; nonterminals that only choose or group, such as Statement or FormalParameterList,
;;; have none: there is the node that was chosen, or a list. The grammar of each is
;;; quoted in grammar.ss.
(export #t)

;; `start` is where the first token of the node is, and `end` is after the last one. Both
;; are a `location`.
;;
;; Slots here have no types on purpose: with these, every struct repeats the checks and
;; the types of all its slots. For this module, it made 9 MB of generated code instead of 1.4,
;; and took 2 minutes to compile instead of 20 seconds. The comments say what a slot has; what has a
;; ? at the end is a boolean, and an `operator` or `kind` a symbol.
(defstruct Node (start end))

;; (defnodes (Name slot ...) ...): a slot is as in defstruct
(defrules defnodes ()
  ((_ (name slot ...) ...)
   (begin (defstruct (name Node) (slot ...) final: #t) ...)))

;;; 13.1 Identifiers. Every `name` here is a symbol: the StringValue

(defnodes
  (IdentifierReference name)
  (BindingIdentifier   name)
  (LabelIdentifier     name)
  (IdentifierName      name)
  ;; the name is without the #
  (PrivateIdentifier   name))

;;; 13.2 Primary Expression

(defnodes
  (This)
  (NullLiteral)
  (BooleanLiteral value)
  ;; A Number is a flonum, and a BigInt is an exact integer. `raw` is the source
  ;; text, here and in the others
  (NumericLiteral value raw)
  ;; A string. Characters can't be surrogates, so if there's one without the other
  ;; half, `value` is a vector of all the UTF-16 code units.
  (StringLiteral value raw)
  (RegularExpressionLiteral body flags)
  ;; there is one TemplateElement more than there are expressions
  (TemplateLiteral elements expressions)
  ;; `cooked` is like the value of a StringLiteral. It's #f for what isn't an escape
  ;; sequence, as in String.raw`\u`
  (TemplateElement cooked raw)
  ;; expressions and SpreadElements, with #f for an elision
  (ArrayLiteral elements)
  ;; A SpreadElement is in an array, an object or arguments. With a comma after it, it
  ;; can't be the rest of a pattern
  (SpreadElement expression comma?)
  ;; a property is a PropertyDefinition, MethodDefinition, SpreadElement or, as in
  ;; {a, b}, an IdentifierReference
  (ObjectLiteral properties)
  ;; `name` is an IdentifierName, StringLiteral, NumericLiteral or ComputedPropertyName
  (PropertyDefinition name value)
  (ComputedPropertyName expression)
  ;; {a = 1}, which is only right if the object becomes a pattern
  (CoverInitializedName name initializer)
  (ParenthesizedExpression expression)
  ;; What is between the parentheses, when there's an arrow after it. `rest` is a
  ;; target or #f. These don't stay in the tree.
  (CoverParenthesizedExpressionAndArrowParameterList expressions rest))

;;; 13.3 Left-Hand-Side Expressions

(defnodes
  ;; `property` is an IdentifierName, PrivateIdentifier or ComputedPropertyName
  (MemberExpression object property)
  (SuperProperty property)
  (TaggedTemplate tag template)
  (NewTarget)
  (ImportMeta)
  ;; `arguments` is a list of expressions and SpreadElements, or #f in `new a`
  (NewExpression callee arguments)
  (CallExpression callee arguments)
  (SuperCall arguments)
  ;; `options` is an expression or #f
  (ImportCall specifier options)
  ;; base?.link. The chain is a list of what can be a `property` of MemberExpression
  ;; and Arguments
  (OptionalExpression base chain)
  (Arguments arguments))

;;; 13.4 - 13.16. An `operator` is a symbol, such as + or typeof

(defnodes
  (UpdateExpression operator prefix? argument)
  (UnaryExpression operator argument)
  (AwaitExpression argument)
  ;; all operators with a left and a right one, from ** to ??
  (BinaryExpression operator left right)
  (ConditionalExpression test consequent alternate)
  ;; `target` can be a pattern if the operator is =
  (AssignmentExpression operator target value)
  ;; `argument` can be #f; `delegate?` is for yield*
  (YieldExpression delegate? argument)
  ;; a, b, c
  (CommaExpression expressions))

;; 13.15.5 Destructuring Assignment. The targets are expressions and patterns
(defnodes
  ;; a property is an AssignmentElement, as in {a, b = 1}, or an AssignmentProperty;
  ;; `rest` is a target or #f
  (ObjectAssignmentPattern properties rest)
  ;; an element is an AssignmentElement or #f
  (ArrayAssignmentPattern elements rest)
  (AssignmentProperty name element)
  ;; `initializer` is an expression or #f
  (AssignmentElement target initializer))

;;; 14 Statements and Declarations

(defnodes
  (Block statements)
  ;; `kind` is let or const, and the bindings are LexicalBindings
  (LexicalDeclaration kind bindings)
  ;; `target` is a BindingIdentifier or a pattern, here and in the next ones;
  ;; `initializer` is an expression or #f
  (LexicalBinding target initializer)
  (VariableStatement declarations)
  (VariableDeclaration target initializer))

;; 14.3.3 Destructuring Binding Patterns
(defnodes
  ;; a property is a BindingElement, as in {a, b = 1}, or a BindingProperty
  (ObjectBindingPattern properties rest)
  ;; an element is a BindingElement or #f
  (ArrayBindingPattern elements rest)
  (BindingProperty name element)
  (BindingElement target initializer)
  ;; the last one of the parameters
  (BindingRestElement target))

(defnodes
  (EmptyStatement)
  (ExpressionStatement expression)
  ;; `alternate` is a statement or #f
  (IfStatement test consequent alternate)
  (DoWhileStatement body test)
  (WhileStatement test body)
  ;; `initializer` is a VariableStatement, a LexicalDeclaration or an expression. It,
  ;; `test` and `update` can be #f
  (ForStatement initializer test update body)
  ;; `left` is a ForDeclaration, a VariableDeclaration, an expression or a pattern
  (ForInStatement left right body)
  (ForOfStatement await? left right body)
  ;; `kind` is let or const
  (ForDeclaration kind target)
  ;; a LabelIdentifier or #f
  (ContinueStatement label)
  (BreakStatement label)
  ;; an expression or #f
  (ReturnStatement argument)
  (WithStatement object body)
  ;; CaseClauses and at most one DefaultClause
  (SwitchStatement discriminant clauses)
  (CaseClause test statements)
  (DefaultClause statements)
  (LabelledStatement label item)
  (ThrowStatement argument)
  ;; a Catch and a Block; one of them can be #f
  (TryStatement block handler finalizer)
  ;; `parameter` is a target or #f
  (Catch parameter block)
  (DebuggerStatement))

;;; 15 Functions and Classes

;; `name` is a BindingIdentifier or #f, or for a method what it is in an object or
;; class. `parameters` is a list of BindingElements, where the last one can be a
;; BindingRestElement. `body` is a FunctionBody, or any expression for an arrow.
(defstruct (Function Node) (name
                            parameters
                            body))

(defstruct (FunctionDeclaration       Function) () final: #t)
(defstruct (FunctionExpression        Function) () final: #t)
(defstruct (GeneratorDeclaration      Function) () final: #t)
(defstruct (GeneratorExpression       Function) () final: #t)
(defstruct (AsyncFunctionDeclaration  Function) () final: #t)
(defstruct (AsyncFunctionExpression   Function) () final: #t)
(defstruct (AsyncGeneratorDeclaration Function) () final: #t)
(defstruct (AsyncGeneratorExpression  Function) () final: #t)
(defstruct (ArrowFunction             Function) () final: #t)
(defstruct (AsyncArrowFunction        Function) () final: #t)

;; `kind` is method, get, set, generator, async or async-generator. `static?` is only
;; for classes.
(defstruct (MethodDefinition Function) (kind
                                        static?)
  final: #t)

(defnodes
  (FunctionBody statements))

;; `name` is a BindingIdentifier or #f, `heritage` an expression or #f. The elements
;; are MethodDefinitions, FieldDefinitions and ClassStaticBlocks
(defstruct (Class Node) (name heritage elements))
(defstruct (ClassDeclaration Class) () final: #t)
(defstruct (ClassExpression  Class) () final: #t)

(defnodes
  ;; `name` can also be a PrivateIdentifier; `initializer` is an expression or #f
  (FieldDefinition name initializer static?)
  (ClassStaticBlock statements))

;;; 16 Scripts and Modules

(defnodes
  (Script statements)
  ;; statements, ImportDeclarations and the four for export
  (Module items)
  ;; `default` and `namespace` are a BindingIdentifier or #f. `named` is a list of
  ;; ImportSpecifiers, or #f without { }. `attributes` is a list of WithEntries.
  (ImportDeclaration default namespace named
                     specifier
                     attributes)
  ;; `imported` is an IdentifierName or StringLiteral, `local` a BindingIdentifier
  (ImportSpecifier imported local)
  ;; `key` is an IdentifierName or StringLiteral
  (WithEntry key value)
  ;; export ... from. `exports` is a list of ExportSpecifiers or a NameSpaceExport
  (ExportFromDeclaration exports
                         specifier
                         attributes)
  ;; export *, or export * as name
  (NameSpaceExport name)
  ;; export {a, b as c}
  (ExportNamedDeclaration specifiers)
  ;; IdentifierNames or StringLiterals; both are the same one if there's no `as`
  (ExportSpecifier local exported)
  ;; export and a declaration or a VariableStatement
  (ExportDeclaration declaration)
  ;; export default and a declaration or an expression
  (ExportDefaultDeclaration declaration))

;;; for all nodes

;; the values of the slots, without `start` and `end`
(def (Node-fields (node : Node))
  => :list
  (cdddr (struct->list node)))

;; calls `f` for each node that is directly in this one, in the order of the source
(def (for-each-child (f : :procedure) (node : Node))
  (let visit ((x (Node-fields node)))
    (cond
     ((Node? x) (f x))
     ((pair? x) (for-each visit x)))))

;; A list with the name of the struct and its fields, and so on for the nodes in
;; those. For printing and comparing.
(def (Node->list (node : Node))
  => :list
  (def (convert x)
    (cond
     ((Node? x) (Node->list x))
     ((pair? x) (map convert x))
     (else x)))
  (cons (##type-name (##structure-type node))
        (map convert (Node-fields node))))

