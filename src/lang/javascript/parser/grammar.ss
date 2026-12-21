;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the syntactic grammar of ECMAScript: from tokens to the structs of ast.ss
;;;
;;; The quotes are from ECMA-262, 17th edition, June 2026: ECMAScript® 2026 Language
;;; Specification, https://262.ecma-international.org/17.0/. Every production of the
;;; grammar is above its parser. A parser <Name> is that of the nonterminal Name.
;;;
;;; - [?Yield] and the like are in the state of the user; see syntax.ss. Only what
;;;   changes them is in a parser here.
;;; - A production that starts with itself, as MemberExpression, is a parser for what it can
;;;   start with, and one that goes on from there, as `member-suffixes`.
;;; - What the grammar accepts here, and an Early Error rule forbids, is in early-errors.ss.
(import :std/text/parsec
        ./ast
        ./cover
        ./lexical
        ./syntax)
(export #t)

;;; 13.1 Identifiers

;; ReservedWord :: one of
;;   `await`
;;   `break`
;;   `case` `catch` `class` `const` `continue`
;;   `debugger` `default` `delete` `do`
;;   `else` `enum` `export` `extends`
;;   `false` `finally` `for` `function`
;;   `if` `import` `in` `instanceof`
;;   `new` `null`
;;   `return`
;;   `super` `switch`
;;   `this` `throw` `true` `try` `typeof`
;;   `var` `void`
;;   `while` `with`
;;   `yield`
;; These are here without `await` and `yield`, which depend on the parameters.
(def reserved-words
  (list->hash-table-eq
   (map (cut cons <> #t)
        '(break case catch class const continue debugger default delete do else enum export
          extends false finally for function if import in instanceof new null return
          super switch this throw true try typeof var void while with))))

;; IdentifierReference[Yield, Await] :       BindingIdentifier[Yield, Await] :
;;   Identifier                                Identifier
;;   [~Yield] `yield`                          `yield`
;;   [~Await] `await`                          `await`
;;
;; LabelIdentifier[Yield, Await] :           Identifier :
;;   Identifier                                IdentifierName but not ReservedWord
;;   [~Yield] `yield`
;;   [~Await] `await`
;;
;; “BindingIdentifier[Yield, Await] : `yield`. It is a Syntax Error if this production has
;; a [Yield] parameter.” So it can be the same here as the other two.
(def (identifier? (tok : Token) (parameters : :fixnum))
  => :boolean
  (and (eq? tok.type 'name)
       (case tok.value
         ((yield) (not (parameter? parameters YIELD)))
         ((await) (not (parameter? parameters AWAIT)))
         (else    (not (hash-get reserved-words tok.value))))))

(def-parsec <Identifier>
  parameters <- (.user)
  (.label (.satisfy (cut identifier? <> parameters)) "an identifier"))

(def-parsec-bnf
  <IdentifierReference> ::=
    tok <- <Identifier>
    (.return (token-node tok IdentifierReference (Token-value tok)))

  <BindingIdentifier> ::=
    tok <- <Identifier>
    (.return (token-node tok BindingIdentifier (Token-value tok)))

  <LabelIdentifier> ::=
    tok <- <Identifier>
    (.return (token-node tok LabelIdentifier (Token-value tok)))

  <IdentifierName> ::=
    tok <- (.label (.satisfy (lambda (tok) (eq? (Token-type tok) 'name))) "a name")
    (.return (token-node tok IdentifierName (Token-value tok)))

  <PrivateIdentifier> ::=
    tok <- (.label (.satisfy (lambda (tok) (eq? (Token-type tok) 'private))) "a private name")
    (.return (token-node tok PrivateIdentifier (Token-value tok)))

  <StringLiteral> ::=
    tok <- (.label (.satisfy (lambda (tok) (eq? (Token-type tok) 'string))) "a string")
    (.return (token-node tok StringLiteral (Token-value tok) (Token-raw tok))))

;;; 13.2 Primary Expression

(def-parsec-bnf
  ;; PrimaryExpression[Yield, Await] :
  ;;   `this`
  ;;   IdentifierReference[?Yield, ?Await]
  ;;   Literal
  ;;   ArrayLiteral[?Yield, ?Await]
  ;;   ObjectLiteral[?Yield, ?Await]
  ;;   FunctionExpression
  ;;   ClassExpression[?Yield, ?Await]
  ;;   GeneratorExpression
  ;;   AsyncFunctionExpression
  ;;   AsyncGeneratorExpression
  ;;   RegularExpressionLiteral
  ;;   TemplateLiteral[?Yield, ?Await, ~Tagged]
  ;;   CoverParenthesizedExpressionAndArrowParameterList[?Yield, ?Await]
  ;;
  ;; Literal :
  ;;   NullLiteral
  ;;   BooleanLiteral
  ;;   NumericLiteral
  ;;   StringLiteral
  <PrimaryExpression> ::=
    tok <- (.peek-token)
    (case (Token-type tok)
      ((name)
       (token-case tok
         (("this")  (.>> (.any-token) (.return (token-node tok This))))
         (("null")  (.>> (.any-token) (.return (token-node tok NullLiteral))))
         (("true")  (.>> (.any-token) (.return (token-node tok BooleanLiteral #t))))
         (("false") (.>> (.any-token) (.return (token-node tok BooleanLiteral #f))))
         (("function") (function-definition #t #f))
         (("class")    (class-definition make-ClassExpression #f))
         (("async")
          (do-parsec
            function? <- <AsyncFunctionNext>
            (if function?
              (function-definition #t #f)
              <IdentifierReference>)))
         (else
          (.label <IdentifierReference> "an expression"))))
      ((number)
       (.>> (.any-token)
            (.return (token-node tok NumericLiteral (Token-value tok) (Token-raw tok)))))
      ((string)
       <StringLiteral>)
      ((template)
       (if (at? tok "TemplateHead" "NoSubstitutionTemplate")
         (template-literal #f)
         (expected "an expression")))
      (else
       (token-case tok
         (("(") <CoverParenthesizedExpressionAndArrowParameterList>)
         (("[") <ArrayLiteral>)
         (("{") <ObjectLiteral>)
         ;; 12: “The |InputElementRegExp| goal symbol is used in all syntactic grammar contexts
         ;; where a |RegularExpressionLiteral| is permitted [...]”
         (("/")  (.>> (again-as <RegularExpressionLiteral> "/")  <RegularExpressionToken>))
         (("/=") (.>> (again-as <RegularExpressionLiteral> "/=") <RegularExpressionToken>))
         (else
          (expected "an expression")))))

  ;; `async` [no LineTerminator here] `function`
  <AsyncFunctionNext> ::=
    next <- <second-token>
    (.return (and (at? next "function") (not (Token-newline? next))))

  <RegularExpressionToken> ::=
    tok <- (.any-token)
    (.return (token-node tok RegularExpressionLiteral (Token-value tok) (Token-raw tok)))

  ;; CoverParenthesizedExpressionAndArrowParameterList[Yield, Await] :
  ;;   `(` Expression[+In, ?Yield, ?Await] `)`
  ;;   `(` Expression[+In, ?Yield, ?Await] `,` `)`
  ;;   `(` `)`
  ;;   `(` `...` BindingIdentifier[?Yield, ?Await] `)`
  ;;   `(` `...` BindingPattern[?Yield, ?Await] `)`
  ;;   `(` Expression[+In, ?Yield, ?Await] `,` `...` BindingIdentifier[?Yield, ?Await] `)`
  ;;   `(` Expression[+In, ?Yield, ?Await] `,` `...` BindingPattern[?Yield, ?Await] `)`
  ;;
  ;; “When processing an instance of the production PrimaryExpression[Yield, Await] :
  ;; CoverParenthesizedExpressionAndArrowParameterList[?Yield, ?Await] the interpretation of
  ;; |CoverParenthesizedExpressionAndArrowParameterList| is refined using the following
  ;; grammar:
  ;;
  ;; ParenthesizedExpression[Yield, Await] :
  ;;   `(` Expression[+In, ?Yield, ?Await] `)`”
  <CoverParenthesizedExpressionAndArrowParameterList> ::=
    start <- <here>
    ($ "(")
    covered <- (with-parameters IN 0 (cover-elements []))
    (with ([expressions rest comma?] covered)
      (do-parsec
        arrow? <- (.option #f (.look-ahead ($ "=>")))
        (cond
         (arrow?
          (node start CoverParenthesizedExpressionAndArrowParameterList expressions rest))
         ((or rest comma? (null? expressions))
          (expected "`=>`"))
         (else
          (let (expression (make-comma-expression expressions))
            (node start ParenthesizedExpression expression))))))

  ;; after the `(`, to the `)`
  (cover-elements acc) ::=
    (.choice
     (.>> ($ ")") (.return [(reverse acc) #f (pair? acc)]))
     (do-parsec
       start <- <here>
       ($ "...")
       target <- <BindingTarget>
       rest <- (node start BindingRestElement target)
       ($ ")")
       (.return [(reverse acc) rest #f]))
     (do-parsec
       e <- <AssignmentExpression>
       (.or (.>> ($ ",") (cover-elements [e . acc]))
            (.>> ($ ")") (.return [(reverse [e . acc]) #f #f])))))

  ;; ArrayLiteral[Yield, Await] :
  ;;   `[` Elision? `]`
  ;;   `[` ElementList[?Yield, ?Await] `]`
  ;;   `[` ElementList[?Yield, ?Await] `,` Elision? `]`
  ;; ElementList[Yield, Await] :
  ;;   Elision? AssignmentExpression[+In, ?Yield, ?Await]
  ;;   Elision? SpreadElement[?Yield, ?Await]
  ;;   ElementList[?Yield, ?Await] `,` Elision? AssignmentExpression[+In, ?Yield, ?Await]
  ;;   ElementList[?Yield, ?Await] `,` Elision? SpreadElement[?Yield, ?Await]
  ;; Elision :
  ;;   `,`
  ;;   Elision `,`
  <ArrayLiteral> ::=
    start <- <here>
    ($ "[")
    elements <- (with-parameters IN 0 (array-elements <SpreadOrAssignmentExpression>))
    (node start ArrayLiteral elements)

  ;; after the `[`, to the `]`. An elision is #f; a comma after the last one is nothing.
  (array-elements p) ::=
    elements <- (.many
                 (.or (.>> ($ ",") (.return #f))
                      (do-parsec
                        x <- p
                        (.or ($ ",") (.look-ahead ($ "]")))
                        (.return x))))
    ($ "]")
    (.return elements)

  ;; SpreadElement[Yield, Await] :
  ;;   `...` AssignmentExpression[+In, ?Yield, ?Await]
  <SpreadElement> ::=
    start <- <here>
    ($ "...")
    e <- <AssignmentExpression>
    tok <- (.peek-token)
    (node start SpreadElement e (at? tok ","))

  <SpreadOrAssignmentExpression> ::=
    (.or <SpreadElement> <AssignmentExpression>)

  ;; ObjectLiteral[Yield, Await] :
  ;;   `{` `}`
  ;;   `{` PropertyDefinitionList[?Yield, ?Await] `}`
  ;;   `{` PropertyDefinitionList[?Yield, ?Await] `,` `}`
  ;; PropertyDefinitionList[Yield, Await] :
  ;;   PropertyDefinition[?Yield, ?Await]
  ;;   PropertyDefinitionList[?Yield, ?Await] `,` PropertyDefinition[?Yield, ?Await]
  <ObjectLiteral> ::=
    start <- <here>
    properties <- (.between ($ "{") ($ "}")
                            (with-parameters IN 0
                              (.sep-end-by <PropertyDefinition> ($ ","))))
    (node start ObjectLiteral properties)

  ;; PropertyDefinition[Yield, Await] :
  ;;   IdentifierReference[?Yield, ?Await]
  ;;   CoverInitializedName[?Yield, ?Await]
  ;;   PropertyName[?Yield, ?Await] `:` AssignmentExpression[+In, ?Yield, ?Await]
  ;;   MethodDefinition[?Yield, ?Await]
  ;;   `...` AssignmentExpression[+In, ?Yield, ?Await]
  ;; CoverInitializedName[Yield, Await] :
  ;;   IdentifierReference[?Yield, ?Await] Initializer[+In, ?Yield, ?Await]
  <PropertyDefinition> ::=
    tok <- (.peek-token)
    parameters <- (.user)
    (if (at? tok "...")
      <SpreadElement>
      (do-parsec
        kind <- <MethodKind>
        name <- <PropertyName>
        next <- (.peek-token)
        (let (start (Token-start tok))
          (def (reference)
            (token-node tok IdentifierReference (Token-value tok)))
          (cond
           ((or kind (at? next "("))
            (method-definition start name (or kind 'method) #f))
           ((at? next ":")
            (do-parsec
              (.any-token)
              value <- <AssignmentExpression>
              (node start PropertyDefinition name value)))
           ((not (identifier? tok parameters))
            (expected "`:`"))
           ((at? next "=")
            (do-parsec
              initializer <- <Initializer>
              (node start CoverInitializedName (reference) initializer)))
           (else
            (.return (reference)))))))

  ;; PropertyName[Yield, Await] :
  ;;   LiteralPropertyName
  ;;   ComputedPropertyName[?Yield, ?Await]
  ;; LiteralPropertyName :
  ;;   IdentifierName
  ;;   StringLiteral
  ;;   NumericLiteral
  ;; ComputedPropertyName[Yield, Await] :
  ;;   `[` AssignmentExpression[+In, ?Yield, ?Await] `]`
  <PropertyName> ::=
    tok <- (.peek-token)
    (case (Token-type tok)
      ((name)   <IdentifierName>)
      ((string) <StringLiteral>)
      ((number) <PrimaryExpression>)
      (else
       (.or (computed-property-name <AssignmentExpression>)
            (expected "a property"))))

  ;; `p` is <Expression> for a MemberExpression
  (computed-property-name p) ::=
    start <- <here>
    e <- (.between ($ "[") ($ "]") (with-parameters IN 0 p))
    (node start ComputedPropertyName e)

  ;; Initializer[In, Yield, Await] :
  ;;   `=` AssignmentExpression[?In, ?Yield, ?Await]
  <Initializer> ::=
    ($ "=")
    <AssignmentExpression>

  ;; TemplateLiteral[Yield, Await, Tagged] :
  ;;   NoSubstitutionTemplate
  ;;   SubstitutionTemplate[?Yield, ?Await, ?Tagged]
  ;; SubstitutionTemplate[Yield, Await, Tagged] :
  ;;   TemplateHead Expression[+In, ?Yield, ?Await] TemplateSpans[?Yield, ?Await, ?Tagged]
  (template-literal tagged?) ::=
    tok <- (.any-token)
    (let ((element (template-element tok tagged?))
          (start (Token-start tok)))
      (if (at? tok "NoSubstitutionTemplate")
        (node start TemplateLiteral [element] [])
        (with-parameters IN 0 (template-spans start tagged? [element] []))))

  ;; TemplateSpans[Yield, Await, Tagged] :
  ;;   TemplateTail
  ;;   TemplateMiddleList[?Yield, ?Await, ?Tagged] TemplateTail
  ;; TemplateMiddleList[Yield, Await, Tagged] :
  ;;   TemplateMiddle Expression[+In, ?Yield, ?Await]
  ;;   TemplateMiddleList[?Yield, ?Await, ?Tagged] TemplateMiddle Expression[+In, ?Yield, ?Await]
  (template-spans start tagged? elements expressions) ::=
    e <- <Expression>
    (again-as <TemplateSubstitutionTail> "}")
    tok <- (.any-token)
    (let ((elements [(template-element tok tagged?) . elements])
          (expressions [e . expressions]))
      (if (at? tok "TemplateTail")
        (node start TemplateLiteral (reverse elements) (reverse expressions))
        (template-spans start tagged? elements expressions))))

;; “It is a Syntax Error if the [Tagged] parameter was not set and |TemplateHead| Contains
;; |NotEscapeSequence|.” And the same for the other three.
(def (template-element tok tagged?)
  (if (or (Token-value tok) tagged?)
    (token-node tok TemplateElement (Token-value tok) (Token-raw tok))
    (raise-token-error tok "invalid escape sequence in a template")))

;; “Expression : Expression `,` AssignmentExpression”, for one or more of them
(def (make-comma-expression (expressions : :list))
  (if (null? (cdr expressions))
    (car expressions)
    (CommaExpression (Node-start (car expressions))
                     (Node-end (last expressions))
                     expressions)))

;;; 13.3 Left-Hand-Side Expressions

(def-parsec-bnf
  ;; LeftHandSideExpression[Yield, Await] :
  ;;   NewExpression[?Yield, ?Await]
  ;;   CallExpression[?Yield, ?Await]
  ;;   OptionalExpression[?Yield, ?Await]
  <LeftHandSideExpression> ::=
    start <- <here>
    base <- (member-base #t)
    (member-suffixes start base #t)

  ;; MemberExpression[Yield, Await] :
  ;;   PrimaryExpression[?Yield, ?Await]
  ;;   MemberExpression[?Yield, ?Await] `[` Expression[+In, ?Yield, ?Await] `]`
  ;;   MemberExpression[?Yield, ?Await] `.` IdentifierName
  ;;   MemberExpression[?Yield, ?Await] TemplateLiteral[?Yield, ?Await, +Tagged]
  ;;   SuperProperty[?Yield, ?Await]
  ;;   MetaProperty
  ;;   `new` MemberExpression[?Yield, ?Await] Arguments[?Yield, ?Await]
  ;;   MemberExpression[?Yield, ?Await] `.` PrivateIdentifier
  ;; CallExpression[Yield, Await] :
  ;;   CoverCallExpressionAndAsyncArrowHead[?Yield, ?Await]
  ;;   SuperCall[?Yield, ?Await]
  ;;   ImportCall[?Yield, ?Await]
  ;;   CallExpression[?Yield, ?Await] Arguments[?Yield, ?Await]
  ;;   CallExpression[?Yield, ?Await] `[` Expression[+In, ?Yield, ?Await] `]`
  ;;   CallExpression[?Yield, ?Await] `.` IdentifierName
  ;;   CallExpression[?Yield, ?Await] TemplateLiteral[?Yield, ?Await, +Tagged]
  ;;   CallExpression[?Yield, ?Await] `.` PrivateIdentifier
  ;;
  ;; What these start with. After `new` there are no calls.
  (member-base calls?) ::=
    tok <- (.peek-token)
    (token-case tok
      (("new")    <NewExpression>)
      (("super")  (super-expression calls?))
      (("import") (import-expression calls?))
      (else       <PrimaryExpression>))

  ;; and what can follow: `base` is what there is so far
  (member-suffixes start base calls?) ::=
    tok <- (.peek-token)
    (token-case tok
      (("." "[")
       (do-parsec
         property <- <MemberProperty>
         e <- (node start MemberExpression base property)
         (member-suffixes start e calls?)))
      (("TemplateHead" "NoSubstitutionTemplate")
       (do-parsec
         template <- (template-literal #t)
         e <- (node start TaggedTemplate base template)
         (member-suffixes start e calls?)))
      (("(")
       (if calls?
         (do-parsec
           arguments <- <Arguments>
           e <- (node start CallExpression base arguments)
           (member-suffixes start e calls?))
         (.return base)))
      (("?.")
       (if calls?
         (do-parsec
           chain <- <OptionalChain>
           e <- (node start OptionalExpression base chain)
           (member-suffixes start e calls?))
         (.return base)))
      (else
       (.return base)))

  ;; `.` IdentifierName, `.` PrivateIdentifier or `[` Expression `]`
  <MemberProperty> ::=
    (.or (.>> ($ ".") (.or <PrivateIdentifier> <IdentifierName>))
         (computed-property-name <Expression>))

  ;; OptionalExpression[Yield, Await] :
  ;;   MemberExpression[?Yield, ?Await] OptionalChain[?Yield, ?Await]
  ;;   CallExpression[?Yield, ?Await] OptionalChain[?Yield, ?Await]
  ;;   OptionalExpression[?Yield, ?Await] OptionalChain[?Yield, ?Await]
  ;; OptionalChain[Yield, Await] :
  ;;   `?.` Arguments[?Yield, ?Await]
  ;;   `?.` `[` Expression[+In, ?Yield, ?Await] `]`
  ;;   `?.` IdentifierName
  ;;   `?.` TemplateLiteral[?Yield, ?Await, +Tagged]
  ;;   `?.` PrivateIdentifier
  ;;   OptionalChain[?Yield, ?Await] Arguments[?Yield, ?Await]
  ;;   OptionalChain[?Yield, ?Await] `[` Expression[+In, ?Yield, ?Await] `]`
  ;;   OptionalChain[?Yield, ?Await] `.` IdentifierName
  ;;   OptionalChain[?Yield, ?Await] TemplateLiteral[?Yield, ?Await, +Tagged]
  ;;   OptionalChain[?Yield, ?Await] `.` PrivateIdentifier
  <OptionalChain> ::=
    ($ "?.")
    link <- (.choice <ArgumentsLink>
                     <NoTemplate>
                     (computed-property-name <Expression>)
                     <PrivateIdentifier>
                     <IdentifierName>)
    links <- (.many (.choice <ArgumentsLink> <NoTemplate> <MemberProperty>))
    (.return [link . links])

  <ArgumentsLink> ::=
    start <- <here>
    arguments <- <Arguments>
    (node start Arguments arguments)

  ;; “OptionalChain : `?.` TemplateLiteral, OptionalChain TemplateLiteral. It is a Syntax
  ;; Error if any source text is matched by this production.”
  <NoTemplate> ::=
    tok <- (.peek-token)
    (if (eq? (Token-type tok) 'template)
      (raise-token-error tok "a template can't be in an optional chain")
      (.zero))

  ;; Arguments[Yield, Await] :
  ;;   `(` `)`
  ;;   `(` ArgumentList[?Yield, ?Await] `)`
  ;;   `(` ArgumentList[?Yield, ?Await] `,` `)`
  ;; ArgumentList[Yield, Await] :
  ;;   AssignmentExpression[+In, ?Yield, ?Await]
  ;;   `...` AssignmentExpression[+In, ?Yield, ?Await]
  ;;   ArgumentList[?Yield, ?Await] `,` AssignmentExpression[+In, ?Yield, ?Await]
  ;;   ArgumentList[?Yield, ?Await] `,` `...` AssignmentExpression[+In, ?Yield, ?Await]
  <Arguments> ::=
    (.between ($ "(") ($ ")")
              (with-parameters IN 0
                (.sep-end-by <SpreadOrAssignmentExpression> ($ ","))))

  ;; SuperProperty[Yield, Await] :
  ;;   `super` `[` Expression[+In, ?Yield, ?Await] `]`
  ;;   `super` `.` IdentifierName
  ;; SuperCall[Yield, Await] :
  ;;   `super` Arguments[?Yield, ?Await]
  (super-expression calls?) ::=
    start <- <here>
    ($ "super")
    (.choice
     (do-parsec
       arguments <- (if calls? <Arguments> (.zero))
       (node start SuperCall arguments))
     (do-parsec
       property <- (.or (.>> ($ ".") <IdentifierName>)
                        (computed-property-name <Expression>))
       (node start SuperProperty property)))

  ;; ImportCall[Yield, Await] :
  ;;   `import` `(` AssignmentExpression[+In, ?Yield, ?Await] `,`? `)`
  ;;   `import` `(` AssignmentExpression[+In, ?Yield, ?Await] `,` AssignmentExpression[+In, ?Yield, ?Await] `,`? `)`
  ;; ImportMeta :
  ;;   `import` `.` `meta`
  (import-expression calls?) ::=
    start <- <here>
    ($ "import")
    (.choice
     (do-parsec
       ($ ".")
       ($ "meta")
       (node start ImportMeta))
     (do-parsec
       (if calls? ($ "(") (.zero))
       (with-parameters IN 0
         (do-parsec
           specifier <- <AssignmentExpression>
           (.optional ($ ","))
           options <- (.or (.>> ($ ")") (.return #f))
                           (do-parsec
                             e <- <AssignmentExpression>
                             (.optional ($ ","))
                             ($ ")")
                             (.return e)))
           (node start ImportCall specifier options)))))

  ;; NewExpression[Yield, Await] :
  ;;   MemberExpression[?Yield, ?Await]
  ;;   `new` NewExpression[?Yield, ?Await]
  ;; MetaProperty :
  ;;   NewTarget
  ;;   ImportMeta
  ;; NewTarget :
  ;;   `new` `.` `target`
  <NewExpression> ::=
    start <- <here>
    ($ "new")
    (.or (do-parsec
           ($ ".")
           ($ "target")
           (node start NewTarget))
         (do-parsec
           base-start <- <here>
           base <- (member-base #f)
           callee <- (member-suffixes base-start base #f)
           tok <- (.peek-token)
           (token-case tok
             (("(")
              (do-parsec
                arguments <- <Arguments>
                (node start NewExpression callee arguments)))
             ;; neither of the two is a MemberExpression, as `?.` needs
             (("?.")
              (expected "`(`"))
             (else
              (node start NewExpression callee #f))))))

;;; 13.4 Update Expressions, 13.5 Unary Operators

(def-parsec-bnf
  ;; UnaryExpression[Yield, Await] :
  ;;   UpdateExpression[?Yield, ?Await]
  ;;   `delete` UnaryExpression[?Yield, ?Await]
  ;;   `void` UnaryExpression[?Yield, ?Await]
  ;;   `typeof` UnaryExpression[?Yield, ?Await]
  ;;   `+` UnaryExpression[?Yield, ?Await]
  ;;   `-` UnaryExpression[?Yield, ?Await]
  ;;   `~` UnaryExpression[?Yield, ?Await]
  ;;   `!` UnaryExpression[?Yield, ?Await]
  ;;   [+Await] AwaitExpression[?Yield]
  ;; AwaitExpression[Yield] :
  ;;   `await` UnaryExpression[?Yield, +Await]
  <UnaryExpression> ::=
    tok <- (.peek-token)
    parameters <- (.user)
    (let (start (Token-start tok))
      (token-case tok
        (("delete" "void" "typeof" "+" "-" "~" "!")
         (do-parsec
           (.any-token)
           e <- <UnaryExpression>
           (node start UnaryExpression (Token-terminal tok) e)))
        (("++" "--")
         (do-parsec
           (.any-token)
           e <- <UnaryExpression>
           (node start UpdateExpression (Token-terminal tok) #t e)))
        (("await")
         (if (parameter? parameters AWAIT)
           (do-parsec
             (.any-token)
             e <- <UnaryExpression>
             (node start AwaitExpression e))
           <UpdateExpression>))
        (else
         <UpdateExpression>)))

  ;; UpdateExpression[Yield, Await] :
  ;;   LeftHandSideExpression[?Yield, ?Await]
  ;;   LeftHandSideExpression[?Yield, ?Await] [no LineTerminator here] `++`
  ;;   LeftHandSideExpression[?Yield, ?Await] [no LineTerminator here] `--`
  ;;   `++` UnaryExpression[?Yield, ?Await]
  ;;   `--` UnaryExpression[?Yield, ?Await]
  <UpdateExpression> ::=
    start <- <here>
    e <- <LeftHandSideExpression>
    tok <- (.peek-token)
    (if (and (at? tok "++" "--") (not (Token-newline? tok)))
      (.>> (.any-token)
           (node start UpdateExpression (Token-terminal tok) #f e))
      (.return e)))

;;; 13.6 - 13.13 Binary Operators
;;;
;;; The grammar has a nonterminal for each level, all with the same form. Here that is one
;;; parser, with the level as a number: the higher, the closer it binds. So `a * b + c`
;;; doesn't have to go through the twelve of them for each of its names.

;; ShortCircuitExpression[In, Yield, Await] :
;;   LogicalORExpression[?In, ?Yield, ?Await]
;;   CoalesceExpression[?In, ?Yield, ?Await]
;; CoalesceExpression[In, Yield, Await] :
;;   CoalesceExpressionHead[?In, ?Yield, ?Await] `??` BitwiseORExpression[?In, ?Yield, ?Await]
;; CoalesceExpressionHead[In, Yield, Await] :
;;   CoalesceExpression[?In, ?Yield, ?Await]
;;   BitwiseORExpression[?In, ?Yield, ?Await]
;; LogicalORExpression[In, Yield, Await] :
;;   LogicalANDExpression[?In, ?Yield, ?Await]
;;   LogicalORExpression[?In, ?Yield, ?Await] `||` LogicalANDExpression[?In, ?Yield, ?Await]
;; LogicalANDExpression[In, Yield, Await] :
;;   BitwiseORExpression[?In, ?Yield, ?Await]
;;   LogicalANDExpression[?In, ?Yield, ?Await] `&&` BitwiseORExpression[?In, ?Yield, ?Await]
;; BitwiseORExpression[In, Yield, Await] :
;;   BitwiseXORExpression[?In, ?Yield, ?Await]
;;   BitwiseORExpression[?In, ?Yield, ?Await] `|` BitwiseXORExpression[?In, ?Yield, ?Await]
;; BitwiseXORExpression[In, Yield, Await] :
;;   BitwiseANDExpression[?In, ?Yield, ?Await]
;;   BitwiseXORExpression[?In, ?Yield, ?Await] `^` BitwiseANDExpression[?In, ?Yield, ?Await]
;; BitwiseANDExpression[In, Yield, Await] :
;;   EqualityExpression[?In, ?Yield, ?Await]
;;   BitwiseANDExpression[?In, ?Yield, ?Await] `&` EqualityExpression[?In, ?Yield, ?Await]
;; EqualityExpression[In, Yield, Await] :
;;   RelationalExpression[?In, ?Yield, ?Await]
;;   EqualityExpression[?In, ?Yield, ?Await] `==` RelationalExpression[?In, ?Yield, ?Await]
;;   EqualityExpression[?In, ?Yield, ?Await] `!=` RelationalExpression[?In, ?Yield, ?Await]
;;   EqualityExpression[?In, ?Yield, ?Await] `===` RelationalExpression[?In, ?Yield, ?Await]
;;   EqualityExpression[?In, ?Yield, ?Await] `!==` RelationalExpression[?In, ?Yield, ?Await]
;; RelationalExpression[In, Yield, Await] :
;;   ShiftExpression[?Yield, ?Await]
;;   RelationalExpression[?In, ?Yield, ?Await] `<` ShiftExpression[?Yield, ?Await]
;;   RelationalExpression[?In, ?Yield, ?Await] `>` ShiftExpression[?Yield, ?Await]
;;   RelationalExpression[?In, ?Yield, ?Await] `<=` ShiftExpression[?Yield, ?Await]
;;   RelationalExpression[?In, ?Yield, ?Await] `>=` ShiftExpression[?Yield, ?Await]
;;   RelationalExpression[?In, ?Yield, ?Await] `instanceof` ShiftExpression[?Yield, ?Await]
;;   [+In] RelationalExpression[+In, ?Yield, ?Await] `in` ShiftExpression[?Yield, ?Await]
;;   [+In] PrivateIdentifier `in` ShiftExpression[?Yield, ?Await]
;; ShiftExpression[Yield, Await] :
;;   AdditiveExpression[?Yield, ?Await]
;;   ShiftExpression[?Yield, ?Await] `<<` AdditiveExpression[?Yield, ?Await]
;;   ShiftExpression[?Yield, ?Await] `>>` AdditiveExpression[?Yield, ?Await]
;;   ShiftExpression[?Yield, ?Await] `>>>` AdditiveExpression[?Yield, ?Await]
;; AdditiveExpression[Yield, Await] :
;;   MultiplicativeExpression[?Yield, ?Await]
;;   AdditiveExpression[?Yield, ?Await] `+` MultiplicativeExpression[?Yield, ?Await]
;;   AdditiveExpression[?Yield, ?Await] `-` MultiplicativeExpression[?Yield, ?Await]
;; MultiplicativeExpression[Yield, Await] :
;;   ExponentiationExpression[?Yield, ?Await]
;;   MultiplicativeExpression[?Yield, ?Await] MultiplicativeOperator ExponentiationExpression[?Yield, ?Await]
;; MultiplicativeOperator : one of
;;   `*` `/` `%`
;; ExponentiationExpression[Yield, Await] :
;;   UnaryExpression[?Yield, ?Await]
;;   UpdateExpression[?Yield, ?Await] `**` ExponentiationExpression[?Yield, ?Await]
(def RELATIONAL 7)
(def EXPONENTIATION 11)

(def (operator-level (tok : Token) (parameters : :fixnum))
  => :fixnum
  (token-case tok
    (("??" "||")                           1)
    (("&&")                                2)
    (("|")                                 3)
    (("^")                                 4)
    (("&")                                 5)
    (("==" "!=" "===" "!==")               6)
    (("<" ">" "<=" ">=" "instanceof")      RELATIONAL)
    (("in")                                (if (parameter? parameters IN) RELATIONAL 0))
    (("<<" ">>" ">>>")                     8)
    (("+" "-")                             9)
    (("*" "/" "%")                         10)
    (("**")                                EXPONENTIATION)
    (else                                  0)))

(def-parsec-bnf
  ;; an expression with only operators of a higher level than `level`
  (binary-expression level) ::=
    start <- <here>
    tok <- (.peek-token)
    left <- (if (eq? (Token-type tok) 'private) (private-in level) <UnaryExpression>)
    (binary-operators start left level)

  (binary-operators start left level) ::=
    tok <- (.peek-token)
    parameters <- (.user)
    (let (this-level (operator-level tok parameters))
      (if (fx<= this-level level)
        (.return left)
        (do-parsec
          (.any-token)
          ;; only `**` goes on at the right with its own level
          right <- (binary-expression (if (at? tok "**") (fx1- this-level) this-level))
          (begin
            (check-operands tok left right)
            (do-parsec
              e <- (node start BinaryExpression (Token-terminal tok) left right)
              (binary-operators start e level))))))

  ;; [+In] PrivateIdentifier `in` ShiftExpression[?Yield, ?Await]
  (private-in level) ::=
    parameters <- (.user)
    name <- <PrivateIdentifier>
    (if (and (fx< level RELATIONAL) (parameter? parameters IN))
      (.>> (.look-ahead ($ "in")) (.return name))
      (.throw "a private name can only be before `in` or after a `.`")))

;; What the levels alone would accept, and the grammar doesn't
(def (check-operands tok left right)
  (token-case tok
    ;; UpdateExpression `**` ExponentiationExpression: so not `-a ** b`
    (("**")
     (when (or (UnaryExpression? left) (AwaitExpression? left))
       (raise-token-error tok "the left side of `**` needs parentheses")))
    ;; BitwiseORExpression is the only one that both sides of a `??` can have
    (("??")
     (when (or (logical? left and-or) (logical? right and-or))
       (raise-token-error tok "`??` with `||` or `&&` needs parentheses")))
    (("||" "&&")
     (when (or (logical? left '(??)) (logical? right '(??)))
       (raise-token-error tok "`??` with `||` or `&&` needs parentheses")))))

;; the symbol of the second one can't be written as it is
(def and-or (map string->symbol '("&&" "||")))

(def (logical? e (operators : :list))
  (and (BinaryExpression? e)
       (memq (BinaryExpression-operator e) operators)))

;;; 13.14 Conditional Operator, 13.15 Assignment Operators, 13.16 Comma Operator

(def-parsec-bnf
  ;; ConditionalExpression[In, Yield, Await] :
  ;;   ShortCircuitExpression[?In, ?Yield, ?Await]
  ;;   ShortCircuitExpression[?In, ?Yield, ?Await] `?` AssignmentExpression[+In, ?Yield, ?Await] `:` AssignmentExpression[?In, ?Yield, ?Await]
  <ConditionalExpression> ::=
    start <- <here>
    test <- (binary-expression 0)
    tok <- (.peek-token)
    (if (at? tok "?")
      (do-parsec
        (.any-token)
        consequent <- (with-parameters IN 0 <AssignmentExpression>)
        ($ ":")
        alternate <- <AssignmentExpression>
        (node start ConditionalExpression test consequent alternate))
      (.return test))

  ;; AssignmentExpression[In, Yield, Await] :
  ;;   ConditionalExpression[?In, ?Yield, ?Await]
  ;;   [+Yield] YieldExpression[?In, ?Await]
  ;;   ArrowFunction[?In, ?Yield, ?Await]
  ;;   AsyncArrowFunction[?In, ?Yield, ?Await]
  ;;   LeftHandSideExpression[?Yield, ?Await] `=` AssignmentExpression[?In, ?Yield, ?Await]
  ;;   LeftHandSideExpression[?Yield, ?Await] AssignmentOperator AssignmentExpression[?In, ?Yield, ?Await]
  ;;   LeftHandSideExpression[?Yield, ?Await] `&&=` AssignmentExpression[?In, ?Yield, ?Await]
  ;;   LeftHandSideExpression[?Yield, ?Await] `||=` AssignmentExpression[?In, ?Yield, ?Await]
  ;;   LeftHandSideExpression[?Yield, ?Await] `??=` AssignmentExpression[?In, ?Yield, ?Await]
  <AssignmentExpression> ::=
    tok <- (.peek-token)
    parameters <- (.user)
    (token-case tok
      (("yield")
       (if (parameter? parameters YIELD)
         <YieldExpression>
         (assignment-or-arrow #f)))
      (("async")
       (do-parsec
         next <- <second-token>
         (cond
          ((Token-newline? next)
           (assignment-or-arrow #f))
          ((identifier? next (fxand parameters (fxnot AWAIT)))
           <AsyncArrowFunction>)
          (else
           (assignment-or-arrow (at? next "("))))))
      (else
       (assignment-or-arrow #f)))

  ;; `async?` is whether it starts with `async` `(` on one line, which can be the head of
  ;; an AsyncArrowFunction
  (assignment-or-arrow async?) ::=
    start <- <here>
    e <- <ConditionalExpression>
    tok <- (.peek-token)
    (token-case tok
      (("=")
       (let (target (expression->assignment-target e))
         (do-parsec
           (.any-token)
           value <- <AssignmentExpression>
           (node start AssignmentExpression '= target value))))
      ;; AssignmentOperator : one of
      ;;   `*=` `/=` `%=` `+=` `-=` `<<=` `>>=` `>>>=` `&=` `^=` `|=` `**=`
      (("*=" "/=" "%=" "+=" "-=" "<<=" ">>=" ">>>=" "&=" "^=" "|=" "**=" "&&=" "||=" "??=")
       (do-parsec
         (.any-token)
         value <- <AssignmentExpression>
         (node start AssignmentExpression (Token-terminal tok) e value)))
      (("=>")
       (arrow-function start e async?))
      (else
       (.return e)))

  ;; YieldExpression[In, Await] :
  ;;   `yield`
  ;;   `yield` [no LineTerminator here] AssignmentExpression[?In, +Yield, ?Await]
  ;;   `yield` [no LineTerminator here] `*` AssignmentExpression[?In, +Yield, ?Await]
  <YieldExpression> ::=
    start <- <here>
    ($ "yield")
    delegate? <- (same-line #f (.>> ($ "*") (.return #t)))
    e <- (if delegate?
           <AssignmentExpression>
           (do-parsec
             tok <- (.peek-token)
             (if (or (ends-yield? tok) (Token-newline? tok))
               (.return #f)
               <AssignmentExpression>)))
    (node start YieldExpression delegate? e)

  ;; Expression[In, Yield, Await] :
  ;;   AssignmentExpression[?In, ?Yield, ?Await]
  ;;   Expression[?In, ?Yield, ?Await] `,` AssignmentExpression[?In, ?Yield, ?Await]
  <Expression> ::=
    expressions <- (.sep-by1 <AssignmentExpression> ($ ","))
    (.return (make-comma-expression expressions)))

;; What can follow a `yield` without an expression: everything else starts one.
(def (ends-yield? tok)
  (or (eq? (Token-type tok) 'eof)
      (at? tok ")" "]" "}" "," ";" ":" "in" "of" "?" "TemplateMiddle" "TemplateTail")))

;;; 14 Statements and Declarations

(def-parsec-bnf
  ;; StatementList[Yield, Await, Return] :
  ;;   StatementListItem[?Yield, ?Await, ?Return]
  ;;   StatementList[?Yield, ?Await, ?Return] StatementListItem[?Yield, ?Await, ?Return]
  <StatementList> ::=
    (.many <StatementListItem>)

  ;; StatementListItem[Yield, Await, Return] :
  ;;   Statement[?Yield, ?Await, ?Return]
  ;;   Declaration[?Yield, ?Await]
  ;; Declaration[Yield, Await] :
  ;;   HoistableDeclaration[?Yield, ?Await, ~Default]
  ;;   ClassDeclaration[?Yield, ?Await, ~Default]
  ;;   LexicalDeclaration[+In, ?Yield, ?Await]
  <StatementListItem> ::=
    declaration <- <DeclarationNext>
    (if declaration
      <Declaration>
      <Statement>)

  <Declaration> ::=
    tok <- (.peek-token)
    (token-case tok
      (("class")       (class-definition make-ClassDeclaration #t))
      (("let" "const") <LexicalDeclaration>)
      (else            (function-definition #f #f)))

  ;; whether a Declaration is next. `let` can also be an identifier.
  <DeclarationNext> ::=
    tok <- (.peek-token)
    (token-case tok
      (("function" "class" "const") (.return #t))
      (("async") <AsyncFunctionNext>)
      (("let")
       (do-parsec
         next <- <second-token>
         (.return (or (at? next "[" "{")
                      (and (eq? (Token-type next) 'name)
                           (not (hash-get reserved-words (Token-value next))))))))
      (else (.return #f)))

  ;; Statement[Yield, Await, Return] :
  ;;   BlockStatement[?Yield, ?Await, ?Return]
  ;;   VariableStatement[?Yield, ?Await]
  ;;   EmptyStatement
  ;;   ExpressionStatement[?Yield, ?Await]
  ;;   IfStatement[?Yield, ?Await, ?Return]
  ;;   BreakableStatement[?Yield, ?Await, ?Return]
  ;;   ContinueStatement[?Yield, ?Await]
  ;;   BreakStatement[?Yield, ?Await]
  ;;   [+Return] ReturnStatement[?Yield, ?Await]
  ;;   WithStatement[?Yield, ?Await, ?Return]
  ;;   LabelledStatement[?Yield, ?Await, ?Return]
  ;;   ThrowStatement[?Yield, ?Await]
  ;;   TryStatement[?Yield, ?Await, ?Return]
  ;;   DebuggerStatement
  ;; BreakableStatement[Yield, Await, Return] :
  ;;   IterationStatement[?Yield, ?Await, ?Return]
  ;;   SwitchStatement[?Yield, ?Await, ?Return]
  ;; IterationStatement[Yield, Await, Return] :
  ;;   DoWhileStatement[?Yield, ?Await, ?Return]
  ;;   WhileStatement[?Yield, ?Await, ?Return]
  ;;   ForStatement[?Yield, ?Await, ?Return]
  ;;   ForInOfStatement[?Yield, ?Await, ?Return]
  <Statement> ::=
    tok <- (.peek-token)
    parameters <- (.user)
    (token-case tok
      (("{")        <Block>)
      ((";")        <EmptyStatement>)
      (("var")      <VariableStatement>)
      (("if")       <IfStatement>)
      (("for")      <ForStatement>)
      (("while")    <WhileStatement>)
      (("do")       <DoWhileStatement>)
      (("return")
       (if (parameter? parameters RETURN)
         <ReturnStatement>
         (.throw "`return` can only be in a function")))
      (("break")    <BreakStatement>)
      (("continue") <ContinueStatement>)
      (("throw")    <ThrowStatement>)
      (("try")      <TryStatement>)
      (("switch")   <SwitchStatement>)
      (("with")     <WithStatement>)
      (("debugger") <DebuggerStatement>)
      (("function" "class" "const" "}")
       (expected "a statement"))
      (else
       (do-parsec
         label? <- (if (identifier? tok parameters)
                     (do-parsec
                       next <- <second-token>
                       (.return (at? next ":")))
                     (.return #f))
         declaration? <- (if (at? tok "let" "async") <NoExpressionStatement> (.return #f))
         (cond
          (label?       <LabelledStatement>)
          (declaration? (expected "a statement"))
          (else         <ExpressionStatement>)))))

  ;; BlockStatement[Yield, Await, Return] :
  ;;   Block[?Yield, ?Await, ?Return]
  ;; Block[Yield, Await, Return] :
  ;;   `{` StatementList[?Yield, ?Await, ?Return]? `}`
  <Block> ::=
    start <- <here>
    statements <- (.between ($ "{") ($ "}") <StatementList>)
    (node start Block statements)

  ;; EmptyStatement :
  ;;   `;`
  <EmptyStatement> ::=
    tok <- ($ ";")
    (.return (token-node tok EmptyStatement))

  ;; ExpressionStatement[Yield, Await] :
  ;;   [lookahead ∉ { `{`, `function`, `async` [no LineTerminator here] `function`, `class`, `let` `[` }] Expression[+In, ?Yield, ?Await] `;`
  <ExpressionStatement> ::=
    start <- <here>
    e <- (with-parameters IN 0 <Expression>)
    <semicolon>
    (node start ExpressionStatement e)

  ;; the last two that can't start one
  <NoExpressionStatement> ::=
    tok <- (.peek-token)
    (if (at? tok "let")
      (do-parsec
        next <- <second-token>
        (.return (at? next "[")))
      <AsyncFunctionNext>))

;; 14.3 Declarations and the Variable Statement

(def-parsec-bnf
  ;; LexicalDeclaration[In, Yield, Await] :
  ;;   LetOrConst BindingList[?In, ?Yield, ?Await] `;`
  ;; LetOrConst :
  ;;   `let`
  ;;   `const`
  ;; BindingList[In, Yield, Await] :
  ;;   LexicalBinding[?In, ?Yield, ?Await]
  ;;   BindingList[?In, ?Yield, ?Await] `,` LexicalBinding[?In, ?Yield, ?Await]
  <LexicalDeclaration> ::=
    start <- <here>
    kind <- (.or ($ "let") ($ "const"))
    bindings <- (with-parameters IN 0 (bindings-of make-LexicalBinding))
    <semicolon>
    (begin
      (check-initializers bindings (at? kind "const"))
      (node start LexicalDeclaration (Token-terminal kind) bindings))

  ;; VariableStatement[Yield, Await] :
  ;;   `var` VariableDeclarationList[+In, ?Yield, ?Await] `;`
  ;; VariableDeclarationList[In, Yield, Await] :
  ;;   VariableDeclaration[?In, ?Yield, ?Await]
  ;;   VariableDeclarationList[?In, ?Yield, ?Await] `,` VariableDeclaration[?In, ?Yield, ?Await]
  <VariableStatement> ::=
    start <- <here>
    ($ "var")
    declarations <- (with-parameters IN 0 (bindings-of make-VariableDeclaration))
    <semicolon>
    (begin
      (check-initializers declarations #f)
      (node start VariableStatement declarations))

  ;; LexicalBinding[In, Yield, Await] :              and the same for VariableDeclaration
  ;;   BindingIdentifier[?Yield, ?Await] Initializer[?In, ?Yield, ?Await]?
  ;;   BindingPattern[?Yield, ?Await] Initializer[?In, ?Yield, ?Await]
  ;;
  ;; In a `for`, what is needed isn't clear until there's an `in` or `of`. So if the
  ;; Initializer has to be there is for check-initializers.
  (bindings-of make) ::=
    (.sep-by1
     (do-parsec
       start <- <here>
       target <- <BindingTarget>
       initializer <- (.option #f <Initializer>)
       (node start make target initializer))
     ($ ","))

  ;; BindingIdentifier or BindingPattern
  ;;
  ;; BindingPattern[Yield, Await] :
  ;;   ObjectBindingPattern[?Yield, ?Await]
  ;;   ArrayBindingPattern[?Yield, ?Await]
  <BindingTarget> ::=
    (.choice <ObjectBindingPattern>
             <ArrayBindingPattern>
             <BindingIdentifier>)

  ;; ObjectBindingPattern[Yield, Await] :
  ;;   `{` `}`
  ;;   `{` BindingRestProperty[?Yield, ?Await] `}`
  ;;   `{` BindingPropertyList[?Yield, ?Await] `}`
  ;;   `{` BindingPropertyList[?Yield, ?Await] `,` BindingRestProperty[?Yield, ?Await]? `}`
  ;; BindingPropertyList[Yield, Await] :
  ;;   BindingProperty[?Yield, ?Await]
  ;;   BindingPropertyList[?Yield, ?Await] `,` BindingProperty[?Yield, ?Await]
  ;; BindingRestProperty[Yield, Await] :
  ;;   `...` BindingIdentifier[?Yield, ?Await]
  <ObjectBindingPattern> ::=
    start <- <here>
    ($ "{")
    properties <- (with-parameters IN 0 (.sep-end-by <BindingProperty> ($ ",")))
    rest <- (.option #f (.>> ($ "...") <BindingIdentifier>))
    ($ "}")
    (node start ObjectBindingPattern properties rest)

  ;; BindingProperty[Yield, Await] :
  ;;   SingleNameBinding[?Yield, ?Await]
  ;;   PropertyName[?Yield, ?Await] `:` BindingElement[?Yield, ?Await]
  ;; SingleNameBinding[Yield, Await] :
  ;;   BindingIdentifier[?Yield, ?Await] Initializer[+In, ?Yield, ?Await]?
  <BindingProperty> ::=
    tok <- (.peek-token)
    parameters <- (.user)
    (if (at? tok "...")
      (.zero)
      (do-parsec
        name <- <PropertyName>
        next <- (.peek-token)
        (let (start (Token-start tok))
          (cond
           ((at? next ":")
            (do-parsec
              (.any-token)
              element <- <BindingElement>
              (node start BindingProperty name element)))
           ((identifier? tok parameters)
            (do-parsec
              initializer <- (.option #f <Initializer>)
              (let (target (token-node tok BindingIdentifier (Token-value tok)))
                (node start BindingElement target initializer))))
           (else
            (expected "`:`"))))))

  ;; ArrayBindingPattern[Yield, Await] :
  ;;   `[` Elision? BindingRestElement[?Yield, ?Await]? `]`
  ;;   `[` BindingElementList[?Yield, ?Await] `]`
  ;;   `[` BindingElementList[?Yield, ?Await] `,` Elision? BindingRestElement[?Yield, ?Await]? `]`
  ;; BindingElementList[Yield, Await] :
  ;;   BindingElisionElement[?Yield, ?Await]
  ;;   BindingElementList[?Yield, ?Await] `,` BindingElisionElement[?Yield, ?Await]
  ;; BindingElisionElement[Yield, Await] :
  ;;   Elision? BindingElement[?Yield, ?Await]
  <ArrayBindingPattern> ::=
    start <- <here>
    ($ "[")
    elements <- (with-parameters IN 0 (array-elements <BindingElementOrRest>))
    (if (and (pair? elements) (BindingRestElement? (last elements)))
      (node start ArrayBindingPattern
            (list-head elements (fx1- (length elements)))
            (BindingRestElement-target (last elements)))
      (node start ArrayBindingPattern elements #f))

  ;; the rest, if there is one, has to be the last one
  <BindingElementOrRest> ::=
    (.or (do-parsec
           rest <- <BindingRestElement>
           (.look-ahead ($ "]"))
           (.return rest))
         <BindingElement>)

  ;; BindingElement[Yield, Await] :
  ;;   SingleNameBinding[?Yield, ?Await]
  ;;   BindingPattern[?Yield, ?Await] Initializer[+In, ?Yield, ?Await]?
  <BindingElement> ::=
    start <- <here>
    target <- <BindingTarget>
    initializer <- (.option #f (with-parameters IN 0 <Initializer>))
    (node start BindingElement target initializer)

  ;; BindingRestElement[Yield, Await] :
  ;;   `...` BindingIdentifier[?Yield, ?Await]
  ;;   `...` BindingPattern[?Yield, ?Await]
  <BindingRestElement> ::=
    start <- <here>
    ($ "...")
    target <- <BindingTarget>
    (node start BindingRestElement target))

;; “It is a Syntax Error if |Initializer| is not present and IsConstantDeclaration of the
;; |LexicalDeclaration| containing this |LexicalBinding| is *true*.” And a pattern always
;; needs one.
(def (check-initializers (bindings : :list) (const? : :boolean))
  (for-each
    (lambda (binding)
      (let ((values target initializer)
            (if (LexicalBinding? binding)
              (values (LexicalBinding-target binding) (LexicalBinding-initializer binding))
              (values (VariableDeclaration-target binding)
                      (VariableDeclaration-initializer binding))))
        (unless initializer
          (cond
           ((not (BindingIdentifier? target))
            (raise-syntax-error-at target "a pattern needs an initializer"))
           (const?
            (raise-syntax-error-at target "a `const` needs an initializer"))))))
    bindings))

(def (list-head (lst : :list) (n : :fixnum))
  => :list
  (if (fx= n 0) [] (cons (car lst) (list-head (cdr lst) (fx1- n)))))

;; 14.6 - 14.16

(def-parsec-bnf
  ;; `(` Expression[+In, ?Yield, ?Await] `)`
  <Condition> ::=
    (.between ($ "(") ($ ")") (with-parameters IN 0 <Expression>))

  ;; IfStatement[Yield, Await, Return] :
  ;;   `if` `(` Expression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return] `else` Statement[?Yield, ?Await, ?Return]
  ;;   `if` `(` Expression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return] [lookahead != `else`]
  <IfStatement> ::=
    start <- <here>
    ($ "if")
    test <- <Condition>
    consequent <- <IfClause>
    alternate <- (.option #f (.>> ($ "else") <IfClause>))
    (node start IfStatement test consequent alternate)

  ;; B.3.3 FunctionDeclarations in IfStatement Statement Clauses
  ;; IfStatement[Yield, Await, Return] :
  ;;   `if` `(` Expression[+In, ?Yield, ?Await] `)` FunctionDeclaration[?Yield, ?Await, ~Default] `else` Statement[?Yield, ?Await, ?Return]
  ;;   `if` `(` Expression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return] `else` FunctionDeclaration[?Yield, ?Await, ~Default]
  ;;   `if` `(` Expression[+In, ?Yield, ?Await] `)` FunctionDeclaration[?Yield, ?Await, ~Default] `else` FunctionDeclaration[?Yield, ?Await, ~Default]
  ;;   `if` `(` Expression[+In, ?Yield, ?Await] `)` FunctionDeclaration[?Yield, ?Await, ~Default] [lookahead != `else`]
  ;; “This production only applies when parsing non-strict code.”
  <IfClause> ::=
    tok <- (.peek-token)
    (if (at? tok "function")
      <PlainFunctionDeclaration>
      <Statement>)

  ;; a FunctionDeclaration, and not a generator
  <PlainFunctionDeclaration> ::=
    next <- <second-token>
    (if (at? next "*")
      (.throw "a generator can't be here")
      (function-definition #f #f))

  ;; DoWhileStatement[Yield, Await, Return] :
  ;;   `do` Statement[?Yield, ?Await, ?Return] `while` `(` Expression[+In, ?Yield, ?Await] `)` `;`
  <DoWhileStatement> ::=
    start <- <here>
    ($ "do")
    body <- <Statement>
    ($ "while")
    test <- <Condition>
    ;; the third rule of <semicolon>: here it's always inserted
    (.optional ($ ";"))
    (node start DoWhileStatement body test)

  ;; WhileStatement[Yield, Await, Return] :
  ;;   `while` `(` Expression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  <WhileStatement> ::=
    start <- <here>
    ($ "while")
    test <- <Condition>
    body <- <Statement>
    (node start WhileStatement test body)

  ;; ForStatement[Yield, Await, Return] :
  ;;   `for` `(` [lookahead != `let` `[`] Expression[~In, ?Yield, ?Await]? `;` Expression[+In, ?Yield, ?Await]? `;` Expression[+In, ?Yield, ?Await]? `)` Statement[?Yield, ?Await, ?Return]
  ;;   `for` `(` `var` VariableDeclarationList[~In, ?Yield, ?Await] `;` Expression[+In, ?Yield, ?Await]? `;` Expression[+In, ?Yield, ?Await]? `)` Statement[?Yield, ?Await, ?Return]
  ;;   `for` `(` LexicalDeclaration[~In, ?Yield, ?Await] Expression[+In, ?Yield, ?Await]? `;` Expression[+In, ?Yield, ?Await]? `)` Statement[?Yield, ?Await, ?Return]
  ;;
  ;; ForInOfStatement[Yield, Await, Return] :
  ;;   `for` `(` [lookahead != `let` `[`] LeftHandSideExpression[?Yield, ?Await] `in` Expression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  ;;   `for` `(` `var` ForBinding[?Yield, ?Await] `in` Expression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  ;;   `for` `(` ForDeclaration[?Yield, ?Await] `in` Expression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  ;;   `for` `(` [lookahead ∉ { `let`, `async` `of` }] LeftHandSideExpression[?Yield, ?Await] `of` AssignmentExpression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  ;;   `for` `(` `var` ForBinding[?Yield, ?Await] `of` AssignmentExpression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  ;;   `for` `(` ForDeclaration[?Yield, ?Await] `of` AssignmentExpression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  ;;   [+Await] `for` `await` `(` [lookahead != `let`] LeftHandSideExpression[?Yield, ?Await] `of` AssignmentExpression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  ;;   [+Await] `for` `await` `(` `var` ForBinding[?Yield, ?Await] `of` AssignmentExpression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  ;;   [+Await] `for` `await` `(` ForDeclaration[?Yield, ?Await] `of` AssignmentExpression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  <ForStatement> ::=
    start <- <here>
    ($ "for")
    parameters <- (.user)
    await? <- (if (parameter? parameters AWAIT)
                (.option #f (.>> ($ "await") (.return #t)))
                (.return #f))
    ($ "(")
    tok <- (.peek-token)
    declaration? <- <DeclarationNext>
    (cond
     ((at? tok ";")
      (for-rest start await? #f))
     ((at? tok "var")
      (do-parsec
        head <- (for-bindings make-VariableDeclaration)
        (for-after-bindings start await? 'var head)))
     ((and declaration? (at? tok "let" "const"))
      (do-parsec
        head <- (for-bindings make-LexicalBinding)
        (for-after-bindings start await? (Token-terminal tok) head)))
     (else
      (for-after-expression start await? tok)))

  ;; `var`, `let` or `const` and its bindings: the start and these
  (for-bindings make) ::=
    start <- <here>
    (.any-token)
    bindings <- (with-parameters 0 IN (bindings-of make))
    (.return [start . bindings])

  ;; ForDeclaration[Yield, Await] :
  ;;   LetOrConst ForBinding[?Yield, ?Await]
  ;; ForBinding[Yield, Await] :
  ;;   BindingIdentifier[?Yield, ?Await]
  ;;   BindingPattern[?Yield, ?Await]
  ;;
  ;; B.3.5 Initializers in ForIn Statement Heads
  ;; ForInOfStatement[Yield, Await, Return] :
  ;;   `for` `(` `var` BindingIdentifier[?Yield, ?Await] Initializer[~In, ?Yield, ?Await] `in` Expression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  (for-after-bindings start await? kind head) ::=
    tok <- (.peek-token)
    (with ([head-start . bindings] head)
      (def binding (car bindings))
      (if (and (at? tok "in" "of") (null? (cdr bindings)))
        (if (eq? kind 'var)
          (if (and (VariableDeclaration-initializer binding)
                   (not (and (at? tok "in")
                             (BindingIdentifier? (VariableDeclaration-target binding)))))
            (.throw "a variable of this loop can't have an initializer")
            (for-in-of start await? binding))
          (if (LexicalBinding-initializer binding)
            (.throw "a variable of this loop can't have an initializer")
            (do-parsec
              left <- (node head-start ForDeclaration kind (LexicalBinding-target binding))
              (for-in-of start await? left))))
        (do-parsec
          (.look-ahead ($ ";"))
          head <- (begin
                    (check-initializers bindings (eq? kind 'const))
                    (if (eq? kind 'var)
                      (node head-start VariableStatement bindings)
                      (node head-start LexicalDeclaration kind bindings)))
          (for-rest start await? head))))

  (for-after-expression start await? first) ::=
    next <- <second-token>
    (cond
     ((at? first "let")
      (if (at? next "[")
        (.throw "`let [` can't start an expression here")
        (.return #f)))
     (else (.return #f)))
    ;; `for await (async of` is right, and the start of an arrow function otherwise
    e <- (if await?
           <LeftHandSideExpression>
           (with-parameters 0 IN <Expression>))
    tok <- (.peek-token)
    (cond
     ((and (at? tok "of") (at? first "let"))
      (raise-token-error first "`let` can't be the variable here"))
     ((at? tok "in" "of")
      (for-in-of start await? (expression->assignment-target e)))
     (else
      (for-rest start await? e)))

  ;; from the `in` or `of`
  (for-in-of start await? left) ::=
    tok <- (if await? ($ "of") (.or ($ "in") ($ "of")))
    right <- (with-parameters IN 0
               (if (at? tok "in") <Expression> <AssignmentExpression>))
    ($ ")")
    body <- <Statement>
    (if (at? tok "in")
      (node start ForInStatement left right body)
      (node start ForOfStatement await? left right body))

  ;; from the first `;`
  (for-rest start await? head) ::=
    (if await? (expected "`of`") (.return #f))
    ($ ";")
    test <- (for-expression ($ ";"))
    update <- (for-expression ($ ")"))
    body <- <Statement>
    (node start ForStatement head test update body)

  (for-expression end) ::=
    (.or (.>> end (.return #f))
         (do-parsec
           e <- (with-parameters IN 0 <Expression>)
           end
           (.return e)))

  ;; ContinueStatement[Yield, Await] :
  ;;   `continue` `;`
  ;;   `continue` [no LineTerminator here] LabelIdentifier[?Yield, ?Await] `;`
  <ContinueStatement> ::=
    start <- <here>
    ($ "continue")
    label <- (same-line #f <LabelIdentifier>)
    <semicolon>
    (node start ContinueStatement label)

  ;; BreakStatement[Yield, Await] :
  ;;   `break` `;`
  ;;   `break` [no LineTerminator here] LabelIdentifier[?Yield, ?Await] `;`
  <BreakStatement> ::=
    start <- <here>
    ($ "break")
    label <- (same-line #f <LabelIdentifier>)
    <semicolon>
    (node start BreakStatement label)

  ;; ReturnStatement[Yield, Await] :
  ;;   `return` `;`
  ;;   `return` [no LineTerminator here] Expression[+In, ?Yield, ?Await] `;`
  <ReturnStatement> ::=
    start <- <here>
    ($ "return")
    e <- (same-line #f (with-parameters IN 0 <Expression>))
    <semicolon>
    (node start ReturnStatement e)

  ;; WithStatement[Yield, Await, Return] :
  ;;   `with` `(` Expression[+In, ?Yield, ?Await] `)` Statement[?Yield, ?Await, ?Return]
  <WithStatement> ::=
    start <- <here>
    ($ "with")
    object <- <Condition>
    body <- <Statement>
    (node start WithStatement object body)

  ;; SwitchStatement[Yield, Await, Return] :
  ;;   `switch` `(` Expression[+In, ?Yield, ?Await] `)` CaseBlock[?Yield, ?Await, ?Return]
  ;; CaseBlock[Yield, Await, Return] :
  ;;   `{` CaseClauses[?Yield, ?Await, ?Return]? `}`
  ;;   `{` CaseClauses[?Yield, ?Await, ?Return]? DefaultClause[?Yield, ?Await, ?Return] CaseClauses[?Yield, ?Await, ?Return]? `}`
  ;; CaseClauses[Yield, Await, Return] :
  ;;   CaseClause[?Yield, ?Await, ?Return]
  ;;   CaseClauses[?Yield, ?Await, ?Return] CaseClause[?Yield, ?Await, ?Return]
  <SwitchStatement> ::=
    start <- <here>
    ($ "switch")
    discriminant <- <Condition>
    ($ "{")
    before <- (.many <CaseClause>)
    default <- (.option #f <DefaultClause>)
    after <- (if default (.many <CaseClause>) (.return []))
    ($ "}")
    (let (clauses (append before (if default [default] []) after))
      (node start SwitchStatement discriminant clauses))

  ;; CaseClause[Yield, Await, Return] :
  ;;   `case` Expression[+In, ?Yield, ?Await] `:` StatementList[?Yield, ?Await, ?Return]?
  <CaseClause> ::=
    start <- <here>
    ($ "case")
    test <- (with-parameters IN 0 <Expression>)
    ($ ":")
    statements <- <StatementList>
    (node start CaseClause test statements)

  ;; DefaultClause[Yield, Await, Return] :
  ;;   `default` `:` StatementList[?Yield, ?Await, ?Return]?
  <DefaultClause> ::=
    start <- <here>
    ($ "default")
    ($ ":")
    statements <- <StatementList>
    (node start DefaultClause statements)

  ;; LabelledStatement[Yield, Await, Return] :
  ;;   LabelIdentifier[?Yield, ?Await] `:` LabelledItem[?Yield, ?Await, ?Return]
  ;; LabelledItem[Yield, Await, Return] :
  ;;   Statement[?Yield, ?Await, ?Return]
  ;;   FunctionDeclaration[?Yield, ?Await, ~Default]
  <LabelledStatement> ::=
    start <- <here>
    label <- <LabelIdentifier>
    ($ ":")
    tok <- (.peek-token)
    item <- (if (at? tok "function") <PlainFunctionDeclaration> <Statement>)
    (node start LabelledStatement label item)

  ;; ThrowStatement[Yield, Await] :
  ;;   `throw` [no LineTerminator here] Expression[+In, ?Yield, ?Await] `;`
  <ThrowStatement> ::=
    start <- <here>
    ($ "throw")
    e <- (same-line #f (with-parameters IN 0 <Expression>))
    (if e <semicolon> (expected "an expression on the same line"))
    (node start ThrowStatement e)

  ;; TryStatement[Yield, Await, Return] :
  ;;   `try` Block[?Yield, ?Await, ?Return] Catch[?Yield, ?Await, ?Return]
  ;;   `try` Block[?Yield, ?Await, ?Return] Finally[?Yield, ?Await, ?Return]
  ;;   `try` Block[?Yield, ?Await, ?Return] Catch[?Yield, ?Await, ?Return] Finally[?Yield, ?Await, ?Return]
  ;; Finally[Yield, Await, Return] :
  ;;   `finally` Block[?Yield, ?Await, ?Return]
  <TryStatement> ::=
    start <- <here>
    ($ "try")
    block <- <Block>
    handler <- (.option #f <Catch>)
    finalizer <- (if handler
                   (.option #f (.>> ($ "finally") <Block>))
                   (.>> ($ "finally") <Block>))
    (node start TryStatement block handler finalizer)

  ;; Catch[Yield, Await, Return] :
  ;;   `catch` `(` CatchParameter[?Yield, ?Await] `)` Block[?Yield, ?Await, ?Return]
  ;;   `catch` Block[?Yield, ?Await, ?Return]
  ;; CatchParameter[Yield, Await] :
  ;;   BindingIdentifier[?Yield, ?Await]
  ;;   BindingPattern[?Yield, ?Await]
  <Catch> ::=
    start <- <here>
    ($ "catch")
    parameter <- (.option #f (.between ($ "(") ($ ")") <BindingTarget>))
    block <- <Block>
    (node start Catch parameter block)

  ;; DebuggerStatement :
  ;;   `debugger` `;`
  <DebuggerStatement> ::=
    start <- <here>
    ($ "debugger")
    <semicolon>
    (node start DebuggerStatement))

;;; 15.1 Parameter Lists, 15.2 Function Definitions

(def-parsec-bnf
  ;; `(` FormalParameters `)`
  ;;
  ;; FormalParameters[Yield, Await] :
  ;;   [empty]
  ;;   FunctionRestParameter[?Yield, ?Await]
  ;;   FormalParameterList[?Yield, ?Await]
  ;;   FormalParameterList[?Yield, ?Await] `,`
  ;;   FormalParameterList[?Yield, ?Await] `,` FunctionRestParameter[?Yield, ?Await]
  ;; FormalParameterList[Yield, Await] :
  ;;   FormalParameter[?Yield, ?Await]
  ;;   FormalParameterList[?Yield, ?Await] `,` FormalParameter[?Yield, ?Await]
  ;; FunctionRestParameter[Yield, Await] :
  ;;   BindingRestElement[?Yield, ?Await]
  ;; FormalParameter[Yield, Await] :
  ;;   BindingElement[?Yield, ?Await]
  ;; UniqueFormalParameters[Yield, Await] :
  ;;   FormalParameters[?Yield, ?Await]
  <FormalParameters> ::=
    ($ "(")
    parameters <- (.sep-end-by <BindingElement> ($ ","))
    rest <- (.option #f <BindingRestElement>)
    ($ ")")
    (.return (if rest (append parameters [rest]) parameters))

  ;; `{` FunctionBody `}`. The start and end are those of the braces.
  ;;
  ;; FunctionBody[Yield, Await] :
  ;;   FunctionStatementList[?Yield, ?Await]
  ;; FunctionStatementList[Yield, Await] :
  ;;   StatementList[?Yield, ?Await, +Return]?
  ;; GeneratorBody :
  ;;   FunctionBody[+Yield, ~Await]
  ;; AsyncGeneratorBody :
  ;;   FunctionBody[+Yield, +Await]
  ;; AsyncFunctionBody :
  ;;   FunctionBody[~Yield, +Await]
  ;;
  ;; `own` is YIELD, AWAIT, both or 0
  (function-body own) ::=
    start <- <here>
    statements <- (.between ($ "{") ($ "}")
                            (with-parameters (fxior own IN RETURN) (fxior YIELD AWAIT)
                              <StatementList>))
    (node start FunctionBody statements)

  ;; FunctionDeclaration[Yield, Await, Default] :
  ;;   `function` BindingIdentifier[?Yield, ?Await] `(` FormalParameters[~Yield, ~Await] `)` `{` FunctionBody[~Yield, ~Await] `}`
  ;;   [+Default] `function` `(` FormalParameters[~Yield, ~Await] `)` `{` FunctionBody[~Yield, ~Await] `}`
  ;; FunctionExpression :
  ;;   `function` BindingIdentifier[~Yield, ~Await]? `(` FormalParameters[~Yield, ~Await] `)` `{` FunctionBody[~Yield, ~Await] `}`
  ;;
  ;; 15.5 Generator Function Definitions
  ;; GeneratorDeclaration[Yield, Await, Default] :
  ;;   `function` `*` BindingIdentifier[?Yield, ?Await] `(` FormalParameters[+Yield, ~Await] `)` `{` GeneratorBody `}`
  ;;   [+Default] `function` `*` `(` FormalParameters[+Yield, ~Await] `)` `{` GeneratorBody `}`
  ;; GeneratorExpression :
  ;;   `function` `*` BindingIdentifier[+Yield, ~Await]? `(` FormalParameters[+Yield, ~Await] `)` `{` GeneratorBody `}`
  ;;
  ;; 15.6 Async Generator Function Definitions
  ;; AsyncGeneratorDeclaration[Yield, Await, Default] :
  ;;   `async` [no LineTerminator here] `function` `*` BindingIdentifier[?Yield, ?Await] `(` FormalParameters[+Yield, +Await] `)` `{` AsyncGeneratorBody `}`
  ;;   [+Default] `async` [no LineTerminator here] `function` `*` `(` FormalParameters[+Yield, +Await] `)` `{` AsyncGeneratorBody `}`
  ;; AsyncGeneratorExpression :
  ;;   `async` [no LineTerminator here] `function` `*` BindingIdentifier[+Yield, +Await]? `(` FormalParameters[+Yield, +Await] `)` `{` AsyncGeneratorBody `}`
  ;;
  ;; 15.8 Async Function Definitions
  ;; AsyncFunctionDeclaration[Yield, Await, Default] :
  ;;   `async` [no LineTerminator here] `function` BindingIdentifier[?Yield, ?Await] `(` FormalParameters[~Yield, +Await] `)` `{` AsyncFunctionBody `}`
  ;;   [+Default] `async` [no LineTerminator here] `function` `(` FormalParameters[~Yield, +Await] `)` `{` AsyncFunctionBody `}`
  ;; AsyncFunctionExpression :
  ;;   `async` [no LineTerminator here] `function` BindingIdentifier[~Yield, +Await]? `(` FormalParameters[~Yield, +Await] `)` `{` AsyncFunctionBody `}`
  ;;
  ;; All of these. `default?` is whether a declaration has the parameter [+Default].
  (function-definition expression? default?) ::=
    start <- <here>
    async <- (.option #f ($ "async"))
    ($ "function")
    star <- (.option #f ($ "*"))
    (let (own (fxior (if async AWAIT 0) (if star YIELD 0)))
      (do-parsec
        tok <- (.peek-token)
        name <- (cond
                 ((and (at? tok "(") (or expression? default?))
                  (.return #f))
                 (expression?
                  (with-parameters own (fxior YIELD AWAIT) <BindingIdentifier>))
                 (else
                  <BindingIdentifier>))
        parameters <- (with-parameters (fxior own IN) (fxior YIELD AWAIT) <FormalParameters>)
        body <- (function-body own)
        (node start (function-struct expression? async star) name parameters body))))

(def (function-struct expression? async? generator?)
  (cond
   ((and async? generator?)
    (if expression? make-AsyncGeneratorExpression make-AsyncGeneratorDeclaration))
   (async?
    (if expression? make-AsyncFunctionExpression make-AsyncFunctionDeclaration))
   (generator?
    (if expression? make-GeneratorExpression make-GeneratorDeclaration))
   (else
    (if expression? make-FunctionExpression make-FunctionDeclaration))))

;;; 15.3 Arrow Function Definitions, 15.9 Async Arrow Function Definitions

(def-parsec-bnf
  ;; ArrowFunction[In, Yield, Await] :
  ;;   ArrowParameters[?Yield, ?Await] [no LineTerminator here] `=>` ConciseBody[?In]
  ;; ArrowParameters[Yield, Await] :
  ;;   BindingIdentifier[?Yield, ?Await]
  ;;   CoverParenthesizedExpressionAndArrowParameterList[?Yield, ?Await]
  ;; AsyncArrowFunction[In, Yield, Await] :
  ;;   `async` [no LineTerminator here] AsyncArrowBindingIdentifier[?Yield] [no LineTerminator here] `=>` AsyncConciseBody[?In]
  ;;   CoverCallExpressionAndAsyncArrowHead[?Yield, ?Await] [no LineTerminator here] `=>` AsyncConciseBody[?In]
  ;;
  ;; Here `head` is the expression before the `=>`, and `async?` whether that started with
  ;; `async` `(`.
  (arrow-function start head async?) ::=
    tok <- (.peek-token)
    (cond
     ((Token-newline? tok)
      (raise-token-error tok "`=>` has to be on the same line as the parameters"))
     ((IdentifierReference? head)
      (arrow-body start #f [(expression->binding-element head)]))
     ((CoverParenthesizedExpressionAndArrowParameterList? head)
      (arrow-body start #f (cover->parameters head)))
     ((and async?
           (CallExpression? head)
           (IdentifierReference? (CallExpression-callee head)))
      (arrow-body start #t (arguments->parameters (CallExpression-arguments head))))
     (else
      (.zero)))

  ;; `async` [no LineTerminator here] AsyncArrowBindingIdentifier[?Yield] [no LineTerminator here] `=>` AsyncConciseBody[?In]
  ;;
  ;; AsyncArrowBindingIdentifier[Yield] :
  ;;   BindingIdentifier[?Yield, +Await]
  <AsyncArrowFunction> ::=
    start <- <here>
    ($ "async")
    name <- (with-parameters AWAIT 0 <BindingIdentifier>)
    tok <- (.look-ahead ($ "=>"))
    (if (Token-newline? tok)
      (raise-token-error tok "`=>` has to be on the same line as the parameters")
      (arrow-body start #t
                  [(BindingElement (Node-start name) (Node-end name) name #f)]))

  ;; `=>` ConciseBody[?In], or AsyncConciseBody[?In]
  ;;
  ;; ConciseBody[In] :
  ;;   [lookahead != `{`] ExpressionBody[?In, ~Await]
  ;;   `{` FunctionBody[~Yield, ~Await] `}`
  ;; AsyncConciseBody[In] :
  ;;   [lookahead != `{`] ExpressionBody[?In, +Await]
  ;;   `{` AsyncFunctionBody `}`
  ;; ExpressionBody[In, Await] :
  ;;   AssignmentExpression[?In, ~Yield, ?Await]
  (arrow-body start async? parameters) ::=
    ($ "=>")
    tok <- (.peek-token)
    (let (own (if async? AWAIT 0))
      (do-parsec
        body <- (if (at? tok "{")
                  (function-body own)
                  (with-parameters own (fxior YIELD AWAIT) <AssignmentExpression>))
        (node start (if async? make-AsyncArrowFunction make-ArrowFunction)
              #f parameters body))))

;;; 15.4 Method Definitions

(def-parsec-bnf
  ;; What is before the name of a method: get, set, generator, async, async-generator or #f.
  ;; `get`, `set` and `async` can also be the name.
  <MethodKind> ::=
    tok <- (.peek-token)
    (token-case tok
      (("*")
       (.>> (.any-token) (.return 'generator)))
      (("get" "set")
       (do-parsec
         next <- <second-token>
         (if (starts-property-name? next)
           (.>> (.any-token) (.return (Token-terminal tok)))
           (.return #f))))
      (("async")
       (do-parsec
         next <- <second-token>
         (if (and (or (starts-property-name? next) (at? next "*"))
                  (not (Token-newline? next)))
           (.>> (.any-token)
                (.option 'async (.>> ($ "*") (.return 'async-generator))))
           (.return #f))))
      (else
       (.return #f)))

  ;; MethodDefinition[Yield, Await] :
  ;;   ClassElementName[?Yield, ?Await] `(` UniqueFormalParameters[~Yield, ~Await] `)` `{` FunctionBody[~Yield, ~Await] `}`
  ;;   GeneratorMethod[?Yield, ?Await]
  ;;   AsyncMethod[?Yield, ?Await]
  ;;   AsyncGeneratorMethod[?Yield, ?Await]
  ;;   `get` ClassElementName[?Yield, ?Await] `(` `)` `{` FunctionBody[~Yield, ~Await] `}`
  ;;   `set` ClassElementName[?Yield, ?Await] `(` PropertySetParameterList `)` `{` FunctionBody[~Yield, ~Await] `}`
  ;; PropertySetParameterList :
  ;;   FormalParameter[~Yield, ~Await]
  ;; GeneratorMethod[Yield, Await] :
  ;;   `*` ClassElementName[?Yield, ?Await] `(` UniqueFormalParameters[+Yield, ~Await] `)` `{` GeneratorBody `}`
  ;; AsyncMethod[Yield, Await] :
  ;;   `async` [no LineTerminator here] ClassElementName[?Yield, ?Await] `(` UniqueFormalParameters[~Yield, +Await] `)` `{` AsyncFunctionBody `}`
  ;; AsyncGeneratorMethod[Yield, Await] :
  ;;   `async` [no LineTerminator here] `*` ClassElementName[?Yield, ?Await] `(` UniqueFormalParameters[+Yield, +Await] `)` `{` AsyncGeneratorBody `}`
  ;;
  ;; from the first `(`
  (method-definition start name kind static?) ::=
    (let (own (case kind
                ((generator)       YIELD)
                ((async)           AWAIT)
                ((async-generator) (fxior YIELD AWAIT))
                (else              0)))
      (do-parsec
        parameters <- (with-parameters (fxior own IN) (fxior YIELD AWAIT)
                        (case kind
                          ((get) (.>> ($ "(") (.>> ($ ")") (.return []))))
                          ((set) (.liftM list (.between ($ "(") ($ ")") <BindingElement>)))
                          (else <FormalParameters>)))
        body <- (function-body own)
        (node start MethodDefinition name parameters body kind static?))))

(def (starts-property-name? tok)
  (or (memq (Token-type tok) '(name string number private))
      (at? tok "[")))

;;; 15.7 Class Definitions

(def-parsec-bnf
  ;; ClassDeclaration[Yield, Await, Default] :
  ;;   `class` BindingIdentifier[?Yield, ?Await] ClassTail[?Yield, ?Await]
  ;;   [+Default] `class` ClassTail[?Yield, ?Await]
  ;; ClassExpression[Yield, Await] :
  ;;   `class` BindingIdentifier[?Yield, ?Await]? ClassTail[?Yield, ?Await]
  ;; ClassTail[Yield, Await] :
  ;;   ClassHeritage[?Yield, ?Await]? `{` ClassBody[?Yield, ?Await]? `}`
  ;; ClassHeritage[Yield, Await] :
  ;;   `extends` LeftHandSideExpression[?Yield, ?Await]
  ;; ClassBody[Yield, Await] :
  ;;   ClassElementList[?Yield, ?Await]
  ;; ClassElementList[Yield, Await] :
  ;;   ClassElement[?Yield, ?Await]
  ;;   ClassElementList[?Yield, ?Await] ClassElement[?Yield, ?Await]
  (class-definition make name-required?) ::=
    start <- <here>
    ($ "class")
    name <- (if name-required?
              <BindingIdentifier>
              (.option #f <BindingIdentifier>))
    heritage <- (.option #f (.>> ($ "extends") <LeftHandSideExpression>))
    ($ "{")
    elements <- (with-parameters IN 0 (.many <ClassElement>))
    ($ "}")
    (let (elements (filter identity elements))
      (node start make name heritage elements))

  ;; ClassElement[Yield, Await] :
  ;;   MethodDefinition[?Yield, ?Await]
  ;;   `static` MethodDefinition[?Yield, ?Await]
  ;;   FieldDefinition[?Yield, ?Await] `;`
  ;;   `static` FieldDefinition[?Yield, ?Await] `;`
  ;;   ClassStaticBlock
  ;;   `;`
  ;;
  ;; The value is #f for the `;`
  <ClassElement> ::=
    start <- <here>
    tok <- (.peek-token)
    (token-case tok
      ((";")
       (.>> (.any-token) (.return #f)))
      (("static")
       (do-parsec
         next <- <second-token>
         (cond
          ((at? next "{")
           <ClassStaticBlock>)
          ((or (starts-property-name? next) (at? next "*"))
           (.>> (.any-token) (method-or-field start #t)))
          (else
           (method-or-field start #f)))))
      (else
       (method-or-field start #f)))

  ;; FieldDefinition[Yield, Await] :
  ;;   ClassElementName[?Yield, ?Await] Initializer[+In, ?Yield, ?Await]?
  (method-or-field start static?) ::=
    kind <- <MethodKind>
    name <- <ClassElementName>
    tok <- (.peek-token)
    (if (or kind (at? tok "("))
      (method-definition start name (or kind 'method) static?)
      (do-parsec
        initializer <- (.option #f <Initializer>)
        field <- (node start FieldDefinition name initializer static?)
        <semicolon>
        (.return field)))

  ;; ClassElementName[Yield, Await] :
  ;;   PropertyName[?Yield, ?Await]
  ;;   PrivateIdentifier
  <ClassElementName> ::=
    (.or <PrivateIdentifier> <PropertyName>)

  ;; ClassStaticBlock :
  ;;   `static` `{` ClassStaticBlockBody `}`
  ;; ClassStaticBlockBody :
  ;;   ClassStaticBlockStatementList
  ;; ClassStaticBlockStatementList :
  ;;   StatementList[~Yield, +Await, ~Return]?
  <ClassStaticBlock> ::=
    start <- <here>
    ($ "static")
    statements <- (.between ($ "{") ($ "}")
                            (with-parameters AWAIT (fxior YIELD RETURN) <StatementList>))
    (node start ClassStaticBlock statements))

;;; 16.1 Scripts

(def-parsec-bnf
  <EndOfInput> ::=
    (.label (.satisfy (lambda (tok) (eq? (Token-type tok) 'eof))) "the end of the input")

  ;; Script :
  ;;   ScriptBody?
  ;; ScriptBody :
  ;;   StatementList[~Yield, ~Await, ~Return]
  <Script> ::=
    start <- <here>
    statements <- <StatementList>
    <EndOfInput>
    (node start Script statements))

;;; 16.2 Modules

(def-parsec-bnf
  ;; Module :
  ;;   ModuleBody?
  ;; ModuleBody :
  ;;   ModuleItemList
  ;; ModuleItemList :
  ;;   ModuleItem
  ;;   ModuleItemList ModuleItem
  <Module> ::=
    start <- <here>
    items <- (with-parameters AWAIT 0 (.many <ModuleItem>))
    <EndOfInput>
    (node start Module items)

  ;; ModuleItem :
  ;;   ImportDeclaration
  ;;   ExportDeclaration
  ;;   StatementListItem[~Yield, +Await, ~Return]
  <ModuleItem> ::=
    tok <- (.peek-token)
    (token-case tok
      (("export") <ExportDeclaration>)
      (("import")
       (do-parsec
         next <- <second-token>
         (if (at? next "(" ".")
           <StatementListItem>
           <ImportDeclaration>)))
      (else <StatementListItem>))

  ;; ModuleExportName :
  ;;   IdentifierName
  ;;   StringLiteral
  <ModuleExportName> ::=
    (.or <IdentifierName> <StringLiteral>)

  ;; ImportDeclaration :
  ;;   `import` ImportClause FromClause WithClause? `;`
  ;;   `import` ModuleSpecifier WithClause? `;`
  ;; ImportClause :
  ;;   ImportedDefaultBinding
  ;;   NameSpaceImport
  ;;   NamedImports
  ;;   ImportedDefaultBinding `,` NameSpaceImport
  ;;   ImportedDefaultBinding `,` NamedImports
  ;; ImportedDefaultBinding :
  ;;   ImportedBinding
  ;; ModuleSpecifier :
  ;;   StringLiteral
  ;; ImportedBinding :
  ;;   BindingIdentifier[~Yield, +Await]
  <ImportDeclaration> ::=
    start <- <here>
    ($ "import")
    tok <- (.peek-token)
    (if (eq? (Token-type tok) 'string)
      (import-from start #f #f #f <StringLiteral>)
      (do-parsec
        default <- (.option #f <BindingIdentifier>)
        comma <- (if default (.option #f ($ ",")) (.return #t))
        clause <- (if comma
                    (.or (.liftM (cut cons <> #f) <NameSpaceImport>)
                         (.liftM (cut cons #f <>) <NamedImports>))
                    (.return '(#f . #f)))
        (import-from start default (car clause) (cdr clause) <FromClause>)))

  (import-from start default namespace named p) ::=
    specifier <- p
    attributes <- <WithClause>
    <semicolon>
    (node start ImportDeclaration default namespace named specifier attributes)

  ;; NameSpaceImport :
  ;;   `*` `as` ImportedBinding
  <NameSpaceImport> ::=
    ($ "*")
    ($ "as")
    <BindingIdentifier>

  ;; NamedImports :
  ;;   `{` `}`
  ;;   `{` ImportsList `}`
  ;;   `{` ImportsList `,` `}`
  ;; ImportsList :
  ;;   ImportSpecifier
  ;;   ImportsList `,` ImportSpecifier
  <NamedImports> ::=
    (.between ($ "{") ($ "}") (.sep-end-by <ImportSpecifier> ($ ",")))

  ;; ImportSpecifier :
  ;;   ImportedBinding
  ;;   ModuleExportName `as` ImportedBinding
  <ImportSpecifier> ::=
    start <- <here>
    tok <- (.peek-token)
    parameters <- (.user)
    imported <- <ModuleExportName>
    as <- (.option #f ($ "as"))
    (cond
     (as
      (do-parsec
        local <- <BindingIdentifier>
        (node start ImportSpecifier imported local)))
     ((identifier? tok parameters)
      (let (local (token-node tok BindingIdentifier (Token-value tok)))
        (node start ImportSpecifier imported local)))
     (else
      (expected "`as`")))

  ;; FromClause :
  ;;   `from` ModuleSpecifier
  <FromClause> ::=
    ($ "from")
    <StringLiteral>

  ;; WithClause :
  ;;   `with` `{` `}`
  ;;   `with` `{` WithEntries `,`? `}`
  ;; WithEntries :
  ;;   AttributeKey `:` StringLiteral
  ;;   AttributeKey `:` StringLiteral `,` WithEntries
  ;; AttributeKey :
  ;;   IdentifierName
  ;;   StringLiteral
  ;;
  ;; an empty list if it isn't there
  <WithClause> ::=
    (.option []
      (.>> ($ "with")
           (.between ($ "{") ($ "}")
                     (.sep-end-by
                      (do-parsec
                        start <- <here>
                        key <- <ModuleExportName>
                        ($ ":")
                        value <- <StringLiteral>
                        (node start WithEntry key value))
                      ($ ",")))))

  ;; ExportDeclaration :
  ;;   `export` ExportFromClause FromClause WithClause? `;`
  ;;   `export` NamedExports `;`
  ;;   `export` VariableStatement[~Yield, +Await]
  ;;   `export` Declaration[~Yield, +Await]
  ;;   `export` `default` HoistableDeclaration[~Yield, +Await, +Default]
  ;;   `export` `default` ClassDeclaration[~Yield, +Await, +Default]
  ;;   `export` `default` [lookahead ∉ { `function`, `async` [no LineTerminator here] `function`, `class` }] AssignmentExpression[+In, ~Yield, +Await] `;`
  <ExportDeclaration> ::=
    start <- <here>
    ($ "export")
    tok <- (.peek-token)
    (token-case tok
      (("*")
       (do-parsec
         name <- <NameSpaceExport>
         (export-from start name)))
      (("{")
       (do-parsec
         specifiers <- <NamedExports>
         from <- (.peek-token)
         (if (at? from "from")
           (export-from start specifiers)
           (do-parsec
             <semicolon>
             (node start ExportNamedDeclaration specifiers)))))
      (("default")
       (.>> (.any-token) (export-default start)))
      (else
       (do-parsec
         declaration? <- <DeclarationNext>
         declaration <- (cond
                         ((at? tok "var") <VariableStatement>)
                         (declaration? <Declaration>)
                         (else (expected "a declaration")))
         (node start ExportDeclaration declaration))))

  (export-from start exports) ::=
    specifier <- <FromClause>
    attributes <- <WithClause>
    <semicolon>
    (node start ExportFromDeclaration exports specifier attributes)

  (export-default start) ::=
    tok <- (.peek-token)
    function? <- (if (at? tok "async") <AsyncFunctionNext> (.return (at? tok "function")))
    declaration <- (cond
                    (function?
                     (function-definition #f #t))
                    ((at? tok "class")
                     (class-definition make-ClassDeclaration #f))
                    (else
                     (do-parsec
                       e <- (with-parameters IN 0 <AssignmentExpression>)
                       <semicolon>
                       (.return e))))
    (node start ExportDefaultDeclaration declaration)

  ;; ExportFromClause :
  ;;   `*`
  ;;   `*` `as` ModuleExportName
  ;;   NamedExports
  <NameSpaceExport> ::=
    start <- <here>
    ($ "*")
    name <- (.option #f (.>> ($ "as") <ModuleExportName>))
    (node start NameSpaceExport name)

  ;; NamedExports :
  ;;   `{` `}`
  ;;   `{` ExportsList `}`
  ;;   `{` ExportsList `,` `}`
  ;; ExportsList :
  ;;   ExportSpecifier
  ;;   ExportsList `,` ExportSpecifier
  <NamedExports> ::=
    (.between ($ "{") ($ "}") (.sep-end-by <ExportSpecifier> ($ ",")))

  ;; ExportSpecifier :
  ;;   ModuleExportName
  ;;   ModuleExportName `as` ModuleExportName
  <ExportSpecifier> ::=
    start <- <here>
    local <- <ModuleExportName>
    exported <- (.option local (.>> ($ "as") <ModuleExportName>))
    (node start ExportSpecifier local exported))
