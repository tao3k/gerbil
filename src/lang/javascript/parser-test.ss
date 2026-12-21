;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; :javascript/parser unit-tests
(export javascript-expression-test
        javascript-token-test
        javascript-statement-test
        javascript-function-test
        javascript-module-test
        javascript-error-test
        javascript-tree-test)
(import :std/test
        :std/error
        :javascript/parser
        (only-in :std/text/parser/base location-line location-col location-xoff))

;;; the tree as a list, without what is the same in every test

(def (tree x)
  (cond
   ((Node? x) (Node->list x))
   ((list? x) (map tree x))
   (else x)))

(def (expression text . options)
  (tree (apply parse-javascript <Expression> text options)))

(def (statement text . options)
  (tree (apply parse-javascript <StatementListItem> text options)))

(def (module-item text)
  (tree (parse-javascript <ModuleItem> text module?: #t)))

;; the names of the statements
(def (kinds text (parse parse-script))
  (map car (cadr (Node->list (parse text)))))

(def (error-of thunk)
  (try (thunk) 'ok
       (catch (ParsecError? e)
         (string-append (Error-where e) ": " (Error-message e)))))

(def (script-error text) (error-of (lambda () (parse-script text))))
(def (module-error text) (error-of (lambda () (parse-module text))))

(def (valid? text (parse parse-script))
  (eq? 'ok (error-of (lambda () (parse text)))))
(def (valid-module? text) (valid? text parse-module))

;; a b c: references, for shorter results
(def (ref name) ['IdentifierReference name])
(def a (ref 'a))
(def b (ref 'b))
(def c (ref 'c))
(def (bind name) ['BindingIdentifier name])
(def (name n) ['IdentifierName n])
(def (num n) ['NumericLiteral (exact->inexact n) (number->string n)])

(def (value text) (cadr (expression text)))

(def javascript-token-test
  (test-suite "javascript tokens"
    (test-case "numbers"
      (check (map value '("0" "10" "1.5" ".5" "5." "1e3" "1E-2" "1_000" "0x1F" "0o17" "0b101"))
             => '(0. 10. 1.5 .5 5. 1000. .01 1000. 31. 15. 5.))
      (check (value "9007199254740993n") => 9007199254740993)
      (check (value "0xffn") => 255)
      ;; 12.9.3: LegacyOctalIntegerLiteral, and one with an 8
      (check (map value '("017" "018")) => '(15. 18.))
      (check (map valid? '("1__0" "1_" "0x" "3in []" "3a" "01n" "0_1" "1e")) => '(#f #f #f #f #f #f #f #f)))
    (test-case "strings"
      (check (value "'a\\n\\x41\\u0042\\u{1F600}\\\nz'") => "a\nAB\x1F600;z")
      (check (value "\"it's\"") => "it's")
      (check (value "'\\0\\101'") => "\x0;A")
      ;; two halves are one character, and one half can't be in a string
      (check (value "'\\uD83D\\uDE00'") => "\x1F600;")
      (check (value "'a\\uD83D'") => #(97 #xD83D))
      (check (valid? "'a\nb'") => #f)
      (check (valid? "'a") => #f))
    (test-case "names"
      (check (expression "\\u0061bc") => (ref 'abc))
      (check (expression "$_é") => (ref '$_é))
      ;; keywords can be the name of a property
      (check (expression "a.if") => ['MemberExpression a (name 'if)])
      (check (valid? "a.v\\u0061r") => #t)
      (check (valid? "var v\\u0061r") => #f)
      (check (valid? "v\\u0061r a") => #f))
    (test-case "templates"
      (check (expression "`x${a}y`")
             => ['TemplateLiteral '((TemplateElement "x" "x") (TemplateElement "y" "y")) [a]])
      (check (expression "`${`${a}`}`")
             => ['TemplateLiteral
                 '((TemplateElement "" "") (TemplateElement "" ""))
                 [['TemplateLiteral '((TemplateElement "" "") (TemplateElement "" "")) [a]]]])
      (check (expression "`${{a}}`")
             => ['TemplateLiteral '((TemplateElement "" "") (TemplateElement "" ""))
                                  [['ObjectLiteral [a]]]])
      ;; what isn't an escape sequence is only right after a tag
      (check (expression "a`\\u`")
             => ['TaggedTemplate a ['TemplateLiteral '((TemplateElement #f "\\u")) []]])
      (check (valid? "`\\u`") => #f))
    (test-case "a / divides or starts a regular expression"
      (check (expression "a / b / c")
             => ['BinaryExpression '/ ['BinaryExpression '/ a b] c])
      (check (expression "/b/g") => '(RegularExpressionLiteral "b" "g"))
      (check (expression "/=[/]/") => '(RegularExpressionLiteral "=[/]" ""))
      (check (expression "a(/b/)")
             => ['CallExpression a ['(RegularExpressionLiteral "b" "")]])
      (check (kinds "{} /b/g") => '(Block ExpressionStatement))
      (check (expression "(a) / b")
             => ['BinaryExpression '/ ['ParenthesizedExpression a] b]))
    (test-case "comments"
      (check (kinds "#!/bin/node\na /* b \n */ c // d") => '(ExpressionStatement ExpressionStatement))
      (check (kinds "a <!-- b\n--> c") => '(ExpressionStatement))
      ;; in a module it's a < !(--b)
      (check (expression "a <!-- b" module?: #t)
             => ['BinaryExpression '< a ['UnaryExpression '! ['UpdateExpression '-- #t b]]])
      (check (valid-module? "a\n--> c") => #f)
      (check (valid? "/* a") => #f))))

(def javascript-expression-test
  (test-suite "javascript expressions"
    (test-case "precedence"
      (check (expression "a + b * c")
             => ['BinaryExpression '+ a ['BinaryExpression '* b c]])
      (check (expression "a - b - c")
             => ['BinaryExpression '- ['BinaryExpression '- a b] c])
      (check (expression "a ** b ** c")
             => ['BinaryExpression '** a ['BinaryExpression '** b c]])
      (check (expression "a ?? b") => ['BinaryExpression '?? a b])
      (check (expression "typeof a === b")
             => ['BinaryExpression '=== ['UnaryExpression 'typeof a] b])
      (check (expression "a ? b : c") => ['ConditionalExpression a b c])
      (check (expression "a = b = c")
             => ['AssignmentExpression '= a ['AssignmentExpression '= b c]])
      (check (expression "a, b") => ['CommaExpression [a b]])
      (check (expression "-a++") => ['UnaryExpression '- ['UpdateExpression '++ #f a]])
      ;; 13.6 and 13.13
      (check (valid? "-a ** b") => #f)
      (check (valid? "(-a) ** b") => #t)
      (check (valid? "a ?? b || c") => #f)
      (check (valid? "a ?? (b || c)") => #t))
    (test-case "member access and calls"
      (check (expression "a.b[c]")
             => ['MemberExpression ['MemberExpression a (name 'b)] ['ComputedPropertyName c]])
      (check (expression "new a.b(c)")
             => ['NewExpression ['MemberExpression a (name 'b)] [c]])
      (check (expression "new a") => ['NewExpression a #f])
      (check (expression "new a()()") => ['CallExpression ['NewExpression a []] []])
      (check (expression "a(b, ...c)")
             => ['CallExpression a [b ['SpreadElement c #f]]])
      (check (expression "a?.b(c)")
             => ['OptionalExpression a [(name 'b) ['Arguments [c]]]])
      (check (expression "a?.5:b") => ['ConditionalExpression a ['NumericLiteral .5 ".5"] b])
      (check (expression "import(a)") => ['ImportCall a #f])
      (check (valid? "new a?.b()") => #f)
      (check (valid? "a?.b = c") => #f))
    (test-case "arrays and objects"
      (check (expression "[a, , b]") => ['ArrayLiteral [a #f b]])
      (check (expression "[a, b,]") => ['ArrayLiteral [a b]])
      (check (expression "({a, b: c, [a]: b, 'd': 1})")
             => ['ParenthesizedExpression
                 ['ObjectLiteral
                  [a
                   ['PropertyDefinition (name 'b) c]
                   ['PropertyDefinition ['ComputedPropertyName a] b]
                   ['PropertyDefinition '(StringLiteral "d" "'d'") (num 1)]]]])
      ;; get, set, async and static are names too
      (check (map cadddr (cadr (cadr (expression "({get a() {}, set a(b) {}, async *a() {}, get() {}})"))))
             => '((FunctionBody ()) (FunctionBody ()) (FunctionBody ()) (FunctionBody ())))
      (check (map (cut list-ref <> 4)
                  (cadr (cadr (expression "({get a() {}, set a(b) {}, async *a() {}, async a() {}, *a() {}, get() {}})"))))
             => '(get set async-generator async generator method))
      (check (valid? "({a = 1})") => #f)
      (check (valid? "({__proto__: a, __proto__: b})") => #f))
    (test-case "destructuring"
      (check (expression "[a, b = 1, ...c] = a")
             => ['AssignmentExpression '=
                 ['ArrayAssignmentPattern
                  [['AssignmentElement a #f] ['AssignmentElement b (num 1)]]
                  c]
                 a])
      (check (expression "({a, b: c.d = 1} = a)")
             => ['ParenthesizedExpression
                 ['AssignmentExpression '=
                  ['ObjectAssignmentPattern
                   [['AssignmentElement a #f]
                    ['AssignmentProperty (name 'b)
                                         ['AssignmentElement ['MemberExpression c (name 'd)] (num 1)]]]
                   #f]
                  a]])
      (check (map valid? '("[...a, b] = c" "[a + b] = c" "({a}) = b" "[a] += b" "({a: {b = 1}} = c)"))
             => '(#f #f #f #f #t)))))

(def javascript-statement-test
  (test-suite "javascript statements"
    (test-case "declarations"
      (check (statement "let a = 1, b;")
             => ['LexicalDeclaration 'let [['LexicalBinding (bind 'a) (num 1)]
                                           ['LexicalBinding (bind 'b) #f]]])
      (check (statement "var {a, b: [c = 1], ...d} = a")
             => ['VariableStatement
                 [['VariableDeclaration
                   ['ObjectBindingPattern
                    [['BindingElement (bind 'a) #f]
                     ['BindingProperty
                      (name 'b)
                      ['BindingElement
                       ['ArrayBindingPattern [['BindingElement (bind 'c) (num 1)]] #f] #f]]]
                    (bind 'd)]
                   a]]])
      (check (valid? "const a") => #f)
      ;; `let` is only a keyword where it has to be
      (check (kinds "let \n a; let = 1; let") => '(LexicalDeclaration ExpressionStatement ExpressionStatement)))
    (test-case "control"
      (check (statement "if (a) b; else c")
             => ['IfStatement a ['ExpressionStatement b] ['ExpressionStatement c]])
      (check (statement "a: while (b) continue a")
             => ['LabelledStatement '(LabelIdentifier a)
                                    ['WhileStatement b '(ContinueStatement (LabelIdentifier a))]])
      (check (statement "for (;;) break") => '(ForStatement #f #f #f (BreakStatement #f)))
      (check (statement "for (const a of b) ;")
             => ['ForOfStatement #f ['ForDeclaration 'const (bind 'a)] b '(EmptyStatement)])
      (check (statement "for (var a in b, c) ;")
             => ['ForInStatement ['VariableDeclaration (bind 'a) #f]
                                 ['CommaExpression [b c]] '(EmptyStatement)])
      (check (statement "for ([a] of b) ;")
             => ['ForOfStatement #f ['ArrayAssignmentPattern [['AssignmentElement a #f]] #f]
                                 b '(EmptyStatement)])
      (check (statement "switch (a) { case b: c; default: }")
             => ['SwitchStatement a [['CaseClause b [['ExpressionStatement c]]]
                                     '(DefaultClause ())]])
      (check (statement "try {} catch {} finally {}")
             => '(TryStatement (Block ()) (Catch #f (Block ())) (Block ())))
      (check (statement "do a; while (b) ") => ['DoWhileStatement ['ExpressionStatement a] b])
      (check (valid? "try {}") => #f))
    (test-case "semicolons that are left out"
      ;; the examples of 12.10.2
      (check (valid? "{ 1 2 } 3") => #f)
      (check (kinds "{ 1\n2 } 3") => '(Block ExpressionStatement))
      (check (valid? "for (a; b\n)") => #f)
      (check (statement "{ return\na + b }" return?: #t)
             => ['Block ['(ReturnStatement #f)
                         ['ExpressionStatement ['BinaryExpression '+ a b]]]])
      (check (statement "{a = b\n++c}")
             => ['Block [['ExpressionStatement ['AssignmentExpression '= a b]]
                         ['ExpressionStatement ['UpdateExpression '++ #t c]]]])
      (check (valid? "if (a > b)\nelse c = d") => #f)
      (check (kinds "a = b + c\n(d + e).print()") => '(ExpressionStatement))
      (check (kinds "do ; while (0) a") => '(DoWhileStatement ExpressionStatement))
      (check (valid? "throw\na") => #f))))

(def javascript-function-test
  (test-suite "javascript functions and classes"
    (test-case "functions"
      (check (statement "function a(b, {c} = 1, ...d) { return b }")
             => ['FunctionDeclaration
                 (bind 'a)
                 [['BindingElement (bind 'b) #f]
                  ['BindingElement ['ObjectBindingPattern [['BindingElement (bind 'c) #f]] #f] (num 1)]
                  ['BindingRestElement (bind 'd)]]
                 ['FunctionBody [['ReturnStatement b]]]])
      (check (kinds "function a() {} function* a() {} async function a() {} async function* a() {}")
             => '(FunctionDeclaration GeneratorDeclaration
                                      AsyncFunctionDeclaration AsyncGeneratorDeclaration))
      (check (kinds "async\nfunction a() {}") => '(ExpressionStatement FunctionDeclaration)))
    (test-case "arrows"
      (check (expression "a => b")
             => ['ArrowFunction #f [['BindingElement (bind 'a) #f]] b])
      (check (expression "(a, [b], ...c) => {}")
             => ['ArrowFunction #f
                 [['BindingElement (bind 'a) #f]
                  ['BindingElement ['ArrayBindingPattern [['BindingElement (bind 'b) #f]] #f] #f]
                  ['BindingRestElement (bind 'c)]]
                 '(FunctionBody ())])
      (check (expression "async a => await a")
             => ['AsyncArrowFunction #f [['BindingElement (bind 'a) #f]] ['AwaitExpression a]])
      (check (expression "async(a)") => ['CallExpression (ref 'async) [a]])
      (check (expression "a => ({})")
             => ['ArrowFunction #f [['BindingElement (bind 'a) #f]]
                                ['ParenthesizedExpression '(ObjectLiteral ())]])
      (check (map valid? '("()" "(a, ...b)" "(a, )" "a\n=> b" "(a.b) => c" "((a)) => b" "(a, a) => b"))
             => '(#f #f #f #f #f #f #f)))
    (test-case "yield and await depend on where they are"
      (check (expression "yield") => (ref 'yield))
      (check (expression "yield a" yield?: #t) => ['YieldExpression #f a])
      (check (expression "yield* a" yield?: #t) => ['YieldExpression #t a])
      (check (expression "await a" await?: #t) => ['AwaitExpression a])
      (check (valid? "await a") => #f)
      (check (valid-module? "await a") => #t)
      (check (valid? "'use strict'; yield") => #f)
      (check (valid? "function* a(b = yield) {}") => #f))
    (test-case "classes"
      (check (statement "class a extends b { static #c = 1; d; static { c } get e() {} }")
             => ['ClassDeclaration
                 (bind 'a) b
                 [['FieldDefinition '(PrivateIdentifier c) (num 1) #t]
                  ['FieldDefinition (name 'd) #f #f]
                  ['ClassStaticBlock [['ExpressionStatement c]]]
                  ['MethodDefinition (name 'e) [] '(FunctionBody ()) 'get #f]]])
      (check (expression "class { static() {} static static() {} }")
             => ['ClassExpression
                 #f #f
                 [['MethodDefinition (name 'static) [] '(FunctionBody ()) 'method #f]
                  ['MethodDefinition (name 'static) [] '(FunctionBody ()) 'method #t]]])
      (check (map valid?
                  '("class a { constructor() {} constructor() {} }"
                    "class a { b() { super() } }"
                    "class a { constructor() { super() } }"
                    "class a extends b { constructor() { super() } }"
                    "class a { b() { this.#c } }"
                    "class a { #c; b() { this.#c; #c in this } }"
                    "class a { #c; #c }"
                    "class a { static prototype() {} }"))
             => '(#f #f #f #t #f #t #f #f))
      ;; 15.7: Initializer[+In, ?Yield, ?Await]
      (check (valid? "async () => class { a = await 1 }") => #t))))

(def javascript-module-test
  (test-suite "javascript modules"
    (test-case "import"
      (check (module-item "import a, {b, c as d, 'e' as f} from 'm' with {type: 'json'}")
             => ['ImportDeclaration
                 (bind 'a) #f
                 [['ImportSpecifier (name 'b) (bind 'b)]
                  ['ImportSpecifier (name 'c) (bind 'd)]
                  ['ImportSpecifier '(StringLiteral "e" "'e'") (bind 'f)]]
                 '(StringLiteral "m" "'m'")
                 [['WithEntry (name 'type) '(StringLiteral "json" "'json'")]]])
      (check (module-item "import * as a from 'm'")
             => ['ImportDeclaration #f (bind 'a) #f '(StringLiteral "m" "'m'") []])
      (check (module-item "import 'm'")
             => '(ImportDeclaration #f #f #f (StringLiteral "m" "'m'") ())))
    (test-case "export"
      (check (kinds "export * from 'm'; export * as a from 'm'; export {b as default}; var b;
                     export let c; export {}"
                    parse-module)
             => '(ExportFromDeclaration ExportFromDeclaration ExportNamedDeclaration VariableStatement
                  ExportDeclaration ExportNamedDeclaration))
      (check (module-item "export default function () {}")
             => '(ExportDefaultDeclaration (FunctionDeclaration #f () (FunctionBody ()))))
      (check (module-item "export default a") => ['ExportDefaultDeclaration a]))
    (test-case "what a module can't do"
      (check (map valid-module?
                  '("export {a}" "export let a; export {a}" "import {a, a} from 'm'"
                    "with (a) b" "import.meta" "var await" "017"))
             => '(#f #f #f #f #t #f #f))
      (check (valid? "import a from 'm'") => #f)
      (check (valid? "import.meta") => #f))))

(def javascript-error-test
  (test-suite "javascript errors"
    (test-case "early errors"
      (check (map valid?
                  '("let a; let a" "let a; var a" "var a; var a" "{ let a; { var a } }"
                    "let a; { let a }" "function a() { let b; { var b } }" "try {} catch (a) { let a }"
                    "break" "a: a: ;" "while (1) { () => { break } }" "return"
                    "'use strict'; with (a) b" "with (a) b"
                    "'use strict'; delete a" "'use strict'; eval = 1" "'use strict'; 017"
                    "function a(b = 1) { 'use strict' }" "'use strict'; function a(b, b) {}"
                    "function a(b, b) {}" "new.target" "function a() { new.target }"
                    "1 = a" "a++ ++" "if (1) let\n[a] = b"))
             => '(#f #f #t #f
                  #t #f #f
                  #f #f #f #f
                  #f #t
                  #f #f #f
                  #f #f
                  #t #f #t
                  #f #f #f)))
    (test-case "early errors can be left out"
      (check (Script? (parse-script "let a; let a; break" early-errors?: #f)) => #t)
      (check (error-of (lambda () (parse-script "let = = a" early-errors?: #f))) ? string?))
    (test-case "Annex B"
      (check (valid? "if (a) function b() {}") => #t)
      (check (valid? "'use strict'; if (a) function b() {}") => #f)
      (check (valid? "{ function a() {} function a() {} }") => #t)
      (check (valid? "'use strict'; { function a() {} function a() {} }") => #f)
      (check (valid? "for (var a = 1 in b) ;") => #t)
      (check (valid? "for (let a = 1 in b) ;") => #f))
    (test-case "regular expressions"
      (check (map valid?
                  '("/(/" "/a**/" "/[b-a]/" "/a{2,1}/" "/(?<a>.)\\k<a>/" "/(?<a>.)(?<a>.)/"
                    "/(?<a>.)|(?<a>.)/" "/\\u{110000}/u" "/\\p{Script=Greek}/u" "/\\p{Nope}/u"
                    "/a{/" "/a{/u" "/a/gg" "/a/uv" "/[\\q{ab}--b]/v" "/(?i:a)/"))
             => '(#f #f #f #f #t #f
                  #t #f #t #f
                  #t #f #f #f #t #t))
      (check (map valid?
                  '("/\\u0061\\x61\\n\\cA\\0\\//u" "/[\\uD834\\uDF06-\\u{1d308}]/u" "/\\a/u" "/\\a/" "/\\x6/u"
                    "/\\u{61/u" "/\\1(a)/u" "/\\1/u"))
             => '(#t #t #f #t #f #f #t #f)))
    (test-case "where, and what was expected"
      (check (script-error "var a = ;")
             => "line 1, column 9: expected an expression, but found `;`")
      (check (script-error "f(a\nb)")
             => "line 2, column 1: expected `,` or `)`, but found `b`")
      (check (script-error "let a;\nlet a")
             => "line 2, column 5: `a` is declared already")
      (check (script-error "({a = 1})")
             => "line 1, column 3: `=` can only be here in a pattern")
      (check (script-error "'abc")
             => "line 1, column 5: unterminated string")
      (check (script-error "/(/")
             => "line 1, column 1: there is a `(` without a `)`")
      (check (script-error "class a { b() { super() } }")
             => "line 1, column 17: `super()` can only be in the constructor of a class with `extends`")
      (check (module-error "export {a}")
             => "line 1, column 9: there is nothing with this name in the module"))))

(def javascript-tree-test
  (test-suite "javascript nodes"
    (test-case "locations"
      (let* ((script (parse-script " a +\n  bc ; "))
             (e (ExpressionStatement-expression (car (Script-statements script))))
             (right (BinaryExpression-right e))
             (from (Node-start right))
             (to (Node-end right)))
        (check (location-xoff (Node-start e)) => 1)
        (check (location-line from) => 1)
        (check (location-col from) => 2)
        (check (- (location-xoff to) (location-xoff from)) => 2)))
    (test-case "for-each-child"
      (let (names [])
        (let walk ((node (parse-script "function f(a, {b}) { return [a, , b.c] }")))
          (when (or (IdentifierReference? node) (BindingIdentifier? node))
            (set! names (cons (cadr (Node->list node)) names)))
          (for-each-child walk node))
        (check (reverse names) => '(f a b a b))))
    (test-case "input from a port, and a long list"
      (check (Script? (call-with-input-string "a;b" parse-script)) => #t)
      (let* ((text (call-with-output-string
                    (lambda (port)
                      (write-string "[0" port)
                      (let loop ((i 0))
                        (when (< i 20000)
                          (write-string ",1" port)
                          (loop (1+ i))))
                      (write-string "]" port))))
             (array (parse-javascript <Expression> text)))
        (check (length (ArrayLiteral-elements array)) => 20001)))))
