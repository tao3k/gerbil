# JavaScript

## Overview

A parser for JavaScript, from text to a struct for each statement, function, expression and so on. It follows the
[ECMAScript® 2026 Language Specification](https://tc39.es/ecma262/2026/) (ECMA-262, 17th edition), and is made with
[`:std/text/parsec`](../../std/text/parsec.md).

::: tip To use the bindings from this module:
```scheme
(import :javascript/parser)
```
:::

- [Parsing](#parsing): `parse-script`, `parse-module`, and `parse-javascript` for any part of the language
- [Errors](#errors)
- [Nodes](#nodes): what all structs have, and going through a tree
- [The Structs](#the-structs): every struct with its slots
- [Conformance](#conformance): what was tested, Annex B, limits and speed

```scheme
(import :javascript/parser
        (only-in :std/text/parser/base location-line location-col))

(def script
  (parse-script "
function add(a, b) {
  return a + b;
}"))

(def add (car (Script-statements script)))
```

```scheme
> (FunctionDeclaration? add)
#t
> (BindingIdentifier-name (FunctionDeclaration-name add))
add
> (length (FunctionDeclaration-parameters add))
2
> (location-line (Node-start add))
1
> (Node->list (FunctionDeclaration-body add))
(FunctionBody ((ReturnStatement (BinaryExpression + (IdentifierReference a) (IdentifierReference b)))))
```

A struct has the name that the specification has for that part of the grammar, and the source quotes the grammar with each
parser. So to know what a `LexicalDeclaration` is, look there.

## Parsing

### parse-script parse-module

```scheme def
(def (parse-script input early-errors?: (early-errors? #t))
  => Script)
(def (parse-module input early-errors?: (early-errors? #t))
  => Module)
```

Parses a whole script or module. `input` is a string or an input port. They raise a [`ParsecError`](#errors) for anything
that the specification calls a Syntax Error.

That is in two steps. First the text is parsed, and then the tree is checked for *early errors*: names that are
declared twice, a `break` that isn't in a loop, what strict mode forbids, and so on. With `early-errors?: #f` there's only the first
step. It's faster, but accepts programs that aren't valid.

The caller has to know which of the two it is. Only a module can have `import` and `export`, and there `await` is a keyword and
all code is strict.

### parse-javascript

```scheme def
(def (parse-javascript (p : :procedure) input
                       yield?: (yield? #f)
                       await?: (await? #f)
                       return?: (return? #f)
                       module?: (module? #f)
                       strict?: (strict? #f)
                       early-errors?: (early-errors? #t)))
```

The procedure `p` selects a nonterminal from the table. Parsing must consume all of `input`. The value is a node, or a list of them for those with a *.

| | |
|---|---|
| whole programs | `<Script>` `<Module>` |
| statements | `<StatementList>`* `<StatementListItem>` `<Statement>` `<Declaration>` |
| in a module | `<ModuleItem>` `<ImportDeclaration>` `<ExportDeclaration>` |
| expressions | `<Expression>` `<AssignmentExpression>` `<LeftHandSideExpression>` `<PrimaryExpression>` |
| parts | `<ClassElement>` `<PropertyDefinition>` `<FormalParameters>`* `<BindingTarget>` |

`<StatementListItem>` is a statement or a declaration. An `<Expression>` can have commas, and an `<AssignmentExpression>`
can't. A `<BindingTarget>` is a name or a pattern, as after `let`.

The keywords say where the text is from: `yield?`, `await?` and `return?` for the body of a function where these mean
something, `module?` for a part of a module, and `strict?` for strict mode code.

::: tip Examples:
```scheme
> (Node->list (parse-javascript <Expression> "(a, b) => a * b"))
(ArrowFunction #f ((BindingElement (BindingIdentifier a) #f) (BindingElement (BindingIdentifier b) #f)) (BinaryExpression * (IdentifierReference a) (IdentifierReference b)))
> (Node->list (parse-javascript <Statement> "return 1" return?: #t))
(ReturnStatement (NumericLiteral 1. "1"))
> (Node->list (parse-javascript <Expression> "await x" await?: #t))
(AwaitExpression (IdentifierReference x))
> (map Node->list (parse-javascript <StatementList> "a; b"))
((ExpressionStatement (IdentifierReference a)) (ExpressionStatement (IdentifierReference b)))
```
:::

## Errors

A `ParsecError`, as in [`:std/text/parsec`](../../std/text/parsec.md#errors). This module exports `ParsecError`, `ParsecError?`,
`ParsecError-location` and `ParsecError-expected`. The parser stops at the first one.

::: tip Examples:
```scheme
> (parse-script "f(a b)")
*** ERROR line 1, column 5: expected `,` or `)`, but found `b`
> (parse-script "let a;\nlet a")
*** ERROR line 2, column 5: `a` is declared already
> (parse-script "/(/")
*** ERROR line 1, column 1: there is a `(` without a `)`
> (parse-module "export {a}")
*** ERROR line 1, column 9: there is nothing with this name in the module
```
:::

## Nodes

### Node

```scheme def
(defstruct Node (start end))
```

Every other struct extends this one. `start` is the `location` of the first character, and `end` is the one after the last, as in
`:std/text/parser/base`: `location-line` and `location-col` count from 0, and `location-xoff` is the offset in the input.

### Node-fields

```scheme def
(def (Node-fields (node : Node))
  => List)
```

The values of all slots except `start` and `end`.

### for-each-child

```scheme def
(def (for-each-child (f : :procedure) (node : Node)))
```

Calls `f` with each node that is directly in this one, in the order of the slots.

::: tip Examples:
```scheme
(def (names node)
  (if (IdentifierReference? node)
    [(IdentifierReference-name node)]
    (let (result [])
      (for-each-child (lambda (child) (set! result (append result (names child)))) node)
      result)))
```
```scheme
> (names (parse-script "f(a + b.c, 'd')"))
(f a b)
```
:::

### Node->list

```scheme def
(def (Node->list (node : Node))
  => List)
```

The node as a list of the name of its struct and its fields, also for all nodes in it. For printing and comparing.

## The Structs

- A `name` is a symbol, without the escapes and, for a `PrivateIdentifier`, without the `#`.
- `operator` and `kind` are symbols. Most operators can be written as `'+` or `'typeof`, but for those with a `|`, it is
  `(string->symbol "||")`.
- A slot with a ? at the end is a boolean.
- What is optional in the grammar is `#f` if it isn't there. (opt) marks these.
- An *expression* is any struct in the first three tables. A *target* is a `BindingIdentifier` or a binding pattern.

Parts of the grammar that only choose or group have no struct: a `Statement` is the statement that was chosen, and a
`StatementList` is a list.

### Names and Literals

```scheme def
(defstruct (IdentifierReference Node) (name) final: #t)
(defstruct (BindingIdentifier Node) (name) final: #t)
(defstruct (LabelIdentifier Node) (name) final: #t)
(defstruct (IdentifierName Node) (name) final: #t)
(defstruct (PrivateIdentifier Node) (name) final: #t)
(defstruct (This Node) () final: #t)
(defstruct (NullLiteral Node) () final: #t)
(defstruct (BooleanLiteral Node) (value) final: #t)
(defstruct (NumericLiteral Node) (value raw) final: #t)
(defstruct (StringLiteral Node) (value raw) final: #t)
(defstruct (RegularExpressionLiteral Node) (body flags) final: #t)
(defstruct (TemplateLiteral Node) (elements expressions) final: #t)
(defstruct (TemplateElement Node) (cooked raw) final: #t)
```

| Struct | Slots | |
|---|---|---|
| `IdentifierReference` | `name` | a variable that is used |
| `BindingIdentifier` | `name` | a name that is declared |
| `LabelIdentifier` | `name` | |
| `IdentifierName` | `name` | the name of a property, an import or an export |
| `PrivateIdentifier` | `name` | `#a` |
| `This` | | |
| `NullLiteral` | | |
| `BooleanLiteral` | `value` | |
| `NumericLiteral` | `value` `raw` | a flonum, or an exact integer for a BigInt such as `1n`; `raw` is the source text |
| `StringLiteral` | `value` `raw` | a string; see below |
| `RegularExpressionLiteral` | `body` `flags` | two strings |
| `TemplateLiteral` | `elements` `expressions` | there's one `TemplateElement` more than there are expressions |
| `TemplateElement` | `cooked` `raw` | `cooked` is #f if it has an escape that isn't valid, which can only be after a tag |

A JavaScript string is a list of UTF-16 code units, where one half of a surrogate pair can be without the other. A Scheme string can't have that.
So for `'\uD83D'`, `value` is a vector with all the code units.

### Expressions

```scheme def
(defstruct (ArrayLiteral Node) (elements) final: #t)
(defstruct (SpreadElement Node) (expression comma?) final: #t)
(defstruct (ObjectLiteral Node) (properties) final: #t)
(defstruct (PropertyDefinition Node) (name value) final: #t)
(defstruct (ComputedPropertyName Node) (expression) final: #t)
(defstruct (ParenthesizedExpression Node) (expression) final: #t)
(defstruct (MemberExpression Node) (object property) final: #t)
(defstruct (SuperProperty Node) (property) final: #t)
(defstruct (OptionalExpression Node) (base chain) final: #t)
(defstruct (Arguments Node) (arguments) final: #t)
(defstruct (TaggedTemplate Node) (tag template) final: #t)
(defstruct (CallExpression Node) (callee arguments) final: #t)
(defstruct (NewExpression Node) (callee arguments) final: #t)
(defstruct (SuperCall Node) (arguments) final: #t)
(defstruct (ImportCall Node) (specifier options) final: #t)
(defstruct (NewTarget Node) () final: #t)
(defstruct (ImportMeta Node) () final: #t)
```

| Struct | Slots | |
|---|---|---|
| `ArrayLiteral` | `elements` | expressions, `SpreadElement`s, and #f for a hole as in `[a, , b]` |
| `SpreadElement` | `expression` `comma?` | in an array, object or arguments; `comma?` is whether there's one after it |
| `ObjectLiteral` | `properties` | `PropertyDefinition`, `MethodDefinition`, `SpreadElement`, or an `IdentifierReference` for `{a}` |
| `PropertyDefinition` | `name` `value` | the name is an `IdentifierName`, `StringLiteral`, `NumericLiteral` or `ComputedPropertyName` |
| `ComputedPropertyName` | `expression` | `[a]` |
| `ParenthesizedExpression` | `expression` | |
| `MemberExpression` | `object` `property` | `a.b`, `a.#b` or `a[b]`: an `IdentifierName`, `PrivateIdentifier` or `ComputedPropertyName` |
| `SuperProperty` | `property` | the same for `super.b` |
| `OptionalExpression` | `base` `chain` | `a?.b(c)`: the chain is a list of properties, `Arguments` and `TemplateLiteral`s |
| `Arguments` | `arguments` | only in such a chain |
| `TaggedTemplate` | `tag` `template` | |
| `CallExpression` | `callee` `arguments` | expressions and `SpreadElement`s |
| `NewExpression` | `callee` `arguments` | the arguments are #f in `new a` |
| `SuperCall` | `arguments` | |
| `ImportCall` | `specifier` `options` (opt) | `import(a)` |
| `NewTarget` `ImportMeta` | | |

### Operators

```scheme def
(defstruct (UpdateExpression Node) (operator prefix? argument) final: #t)
(defstruct (UnaryExpression Node) (operator argument) final: #t)
(defstruct (BinaryExpression Node) (operator left right) final: #t)
(defstruct (ConditionalExpression Node) (test consequent alternate) final: #t)
(defstruct (AssignmentExpression Node) (operator target value) final: #t)
(defstruct (AwaitExpression Node) (argument) final: #t)
(defstruct (YieldExpression Node) (delegate? argument) final: #t)
(defstruct (CommaExpression Node) (expressions) final: #t)
```

| Struct | Slots | |
|---|---|---|
| `UpdateExpression` | `operator` `prefix?` `argument` | `++` `--` |
| `UnaryExpression` | `operator` `argument` | `delete` `void` `typeof` `+` `-` `~` `!` |
| `BinaryExpression` | `operator` `left` `right` | from `**` to `??`, with `in` and `instanceof`. The left of `#a in b` is a `PrivateIdentifier` |
| `ConditionalExpression` | `test` `consequent` `alternate` | `a ? b : c` |
| `AssignmentExpression` | `operator` `target` `value` | for `=`, the target can be an assignment pattern |
| `AwaitExpression` | `argument` | |
| `YieldExpression` | `delegate?` `argument` (opt) | `delegate?` is for `yield*` |
| `CommaExpression` | `expressions` | |

### Functions and Classes

All functions extend `Function`, which has `name`, `parameters` and `body`.

- `name` is a `BindingIdentifier` or #f, and for a method what it can be in an object, or a `PrivateIdentifier`.
- `parameters` is a list of `BindingElement`s. The last one can be a `BindingRestElement`.
- `body` is a `FunctionBody`. For an arrow function it can also be an expression.

```scheme def
(defstruct (FunctionBody Node) (statements) final: #t)
(defstruct (FieldDefinition Node) (name initializer static?) final: #t)
(defstruct (ClassStaticBlock Node) (statements) final: #t)
```

| Struct | Slots | |
|---|---|---|
| `FunctionDeclaration` `FunctionExpression` | | `function` |
| `GeneratorDeclaration` `GeneratorExpression` | | `function*` |
| `AsyncFunctionDeclaration` `AsyncFunctionExpression` | | `async function` |
| `AsyncGeneratorDeclaration` `AsyncGeneratorExpression` | | `async function*` |
| `ArrowFunction` `AsyncArrowFunction` | | `name` is #f |
| `MethodDefinition` | `kind` `static?` | `kind` is `method`, `get`, `set`, `generator`, `async` or `async-generator` |
| `FunctionBody` | `statements` | |
| `ClassDeclaration` `ClassExpression` | `name` (opt) `heritage` (opt) `elements` | both extend `Class`; `heritage` is the expression after `extends` |
| `FieldDefinition` | `name` `initializer` (opt) `static?` | in a class |
| `ClassStaticBlock` | `statements` | in a class |

### Declarations and Patterns

```scheme def
(defstruct (LexicalDeclaration Node) (kind bindings) final: #t)
(defstruct (LexicalBinding Node) (target initializer) final: #t)
(defstruct (VariableStatement Node) (declarations) final: #t)
(defstruct (VariableDeclaration Node) (target initializer) final: #t)
(defstruct (ObjectBindingPattern Node) (properties rest) final: #t)
(defstruct (BindingProperty Node) (name element) final: #t)
(defstruct (ArrayBindingPattern Node) (elements rest) final: #t)
(defstruct (BindingElement Node) (target initializer) final: #t)
(defstruct (BindingRestElement Node) (target) final: #t)
(defstruct (ObjectAssignmentPattern Node) (properties rest) final: #t)
(defstruct (AssignmentProperty Node) (name element) final: #t)
(defstruct (ArrayAssignmentPattern Node) (elements rest) final: #t)
(defstruct (AssignmentElement Node) (target initializer) final: #t)
```

| Struct | Slots | |
|---|---|---|
| `LexicalDeclaration` | `kind` `bindings` | `let` or `const`, with `LexicalBinding`s |
| `LexicalBinding` | `target` `initializer` (opt) | |
| `VariableStatement` | `declarations` | `var`, with `VariableDeclaration`s |
| `VariableDeclaration` | `target` `initializer` (opt) | |
| `ObjectBindingPattern` | `properties` `rest` (opt) | `BindingElement`s for `{a}`, and `BindingProperty`s for `{a: b}` |
| `BindingProperty` | `name` `element` | |
| `ArrayBindingPattern` | `elements` `rest` (opt) | `BindingElement`s, and #f for a hole |
| `BindingElement` | `target` `initializer` (opt) | |
| `BindingRestElement` | `target` | only for parameters |
| `ObjectAssignmentPattern` | `properties` `rest` (opt) | as the binding ones, but in an assignment |
| `AssignmentProperty` | `name` `element` | |
| `ArrayAssignmentPattern` | `elements` `rest` (opt) | |
| `AssignmentElement` | `target` `initializer` (opt) | the target is an expression, such as `a.b`, or an assignment pattern |

### Statements

```scheme def
(defstruct (Block Node) (statements) final: #t)
(defstruct (EmptyStatement Node) () final: #t)
(defstruct (DebuggerStatement Node) () final: #t)
(defstruct (ExpressionStatement Node) (expression) final: #t)
(defstruct (IfStatement Node) (test consequent alternate) final: #t)
(defstruct (DoWhileStatement Node) (body test) final: #t)
(defstruct (WhileStatement Node) (test body) final: #t)
(defstruct (ForStatement Node) (initializer test update body) final: #t)
(defstruct (ForInStatement Node) (left right body) final: #t)
(defstruct (ForOfStatement Node) (await? left right body) final: #t)
(defstruct (ForDeclaration Node) (kind target) final: #t)
(defstruct (ContinueStatement Node) (label) final: #t)
(defstruct (BreakStatement Node) (label) final: #t)
(defstruct (ReturnStatement Node) (argument) final: #t)
(defstruct (WithStatement Node) (object body) final: #t)
(defstruct (SwitchStatement Node) (discriminant clauses) final: #t)
(defstruct (CaseClause Node) (test statements) final: #t)
(defstruct (DefaultClause Node) (statements) final: #t)
(defstruct (LabelledStatement Node) (label item) final: #t)
(defstruct (ThrowStatement Node) (argument) final: #t)
(defstruct (TryStatement Node) (block handler finalizer) final: #t)
(defstruct (Catch Node) (parameter block) final: #t)
```

| Struct | Slots | |
|---|---|---|
| `Block` | `statements` | |
| `EmptyStatement` `DebuggerStatement` | | |
| `ExpressionStatement` | `expression` | also for a directive such as `'use strict'` |
| `IfStatement` | `test` `consequent` `alternate` (opt) | |
| `DoWhileStatement` | `body` `test` | |
| `WhileStatement` | `test` `body` | |
| `ForStatement` | `initializer` (opt) `test` (opt) `update` (opt) `body` | the first is a `VariableStatement`, a `LexicalDeclaration` or an expression |
| `ForInStatement` | `left` `right` `body` | `left` is a `VariableDeclaration`, a `ForDeclaration`, an expression or an assignment pattern |
| `ForOfStatement` | `await?` `left` `right` `body` | |
| `ForDeclaration` | `kind` `target` | `let` or `const` |
| `ContinueStatement` `BreakStatement` | `label` (opt) | |
| `ReturnStatement` | `argument` (opt) | |
| `WithStatement` | `object` `body` | |
| `SwitchStatement` | `discriminant` `clauses` | |
| `CaseClause` | `test` `statements` | |
| `DefaultClause` | `statements` | |
| `LabelledStatement` | `label` `item` | |
| `ThrowStatement` | `argument` | |
| `TryStatement` | `block` `handler` (opt) `finalizer` (opt) | a `Block`, a `Catch` and a `Block` |
| `Catch` | `parameter` (opt) `block` | |

### Scripts and Modules

```scheme def
(defstruct (Script Node) (statements) final: #t)
(defstruct (Module Node) (items) final: #t)
(defstruct (ImportDeclaration Node) (default namespace named specifier attributes) final: #t)
(defstruct (ImportSpecifier Node) (imported local) final: #t)
(defstruct (WithEntry Node) (key value) final: #t)
(defstruct (ExportDeclaration Node) (declaration) final: #t)
(defstruct (ExportDefaultDeclaration Node) (declaration) final: #t)
(defstruct (ExportNamedDeclaration Node) (specifiers) final: #t)
(defstruct (ExportSpecifier Node) (local exported) final: #t)
(defstruct (ExportFromDeclaration Node) (exports specifier attributes) final: #t)
(defstruct (NameSpaceExport Node) (name) final: #t)
```

| Struct | Slots | |
|---|---|---|
| `Script` | `statements` | |
| `Module` | `items` | statements, and the ones below |
| `ImportDeclaration` | `default` (opt) `namespace` (opt) `named` (opt) `specifier` `attributes` | two `BindingIdentifier`s, and a list of `ImportSpecifier`s |
| `ImportSpecifier` | `imported` `local` | |
| `WithEntry` | `key` `value` | one of the `attributes`, as in `with {type: 'json'}` |
| `ExportDeclaration` | `declaration` | |
| `ExportDefaultDeclaration` | `declaration` | a declaration or an expression |
| `ExportNamedDeclaration` | `specifiers` | `export {a, b as c}`, with `ExportSpecifier`s |
| `ExportSpecifier` | `local` `exported` | the same one twice if there's no `as` |
| `ExportFromDeclaration` | `exports` `specifier` `attributes` | a list of `ExportSpecifier`s or a `NameSpaceExport` |
| `NameSpaceExport` | `name` (opt) | `*` or `* as a` |

```scheme def
(defstruct (CoverInitializedName Node) (name initializer) final: #t)
(defstruct (CoverParenthesizedExpressionAndArrowParameterList Node) (expressions rest) final: #t)
```

There are two more, `CoverInitializedName` and `CoverParenthesizedExpressionAndArrowParameterList`, for what can't be decided before the
parser is further on. The second is never in a result, and the first only with `early-errors?: #f`.

## Conformance

All of the syntax of ECMA-262, 17th edition, is there: the lexical grammar, expressions, statements, functions and
classes, scripts and modules, regular expressions, and the early errors for these.

It also has the syntax of [Annex B](https://tc39.es/ecma262/2026/#sec-additional-ecmascript-features-for-web-browsers), which browsers and
Node have: comments as in HTML, `if (a) function b() {}`, `for (var a = 1 in b)`, functions with the same name in a block, and looser regular expressions. As the
annex says, most of it is only for code that isn't strict.

Results of December 2026, where test262 gives the same in C and in JavaScript, with node:

| | | |
|---|---|---|
| [test262](https://github.com/tc39/test262): language, Annex B, regular expressions, and the tests from SpiderMonkey | 28,477 files | 423 differ |
| [test262-parser-tests](https://github.com/tc39/test262-parser-tests) | 5,363 files | 13 differ |

- In test262, 421 of those are files that are broken on purpose to be used by other tests, and proposals that aren't in this edition: `using`,
  decorators, `import defer` and `import source`, and buffer boundaries in regular expressions.
- The other two are about `async () => class { a = await 1 }`. The grammar has `Initializer[+In, ?Yield, ?Await]` for a
  field, so here `await` is an operator. SpiderMonkey's tests say it's an error.
- test262-parser-tests is from 2017, and has as errors what is right since then, such as fields in classes.

### Limits

- It stops at the first error, and doesn't repair anything.
- Comments aren't in the tree.
- `Function` and `eval` have rules of their own that aren't here, such as `new.target` in an `eval` that is in a function.
- No JSX or TypeScript.

### Speed

On one machine, with a script of jQuery (89 KB) 0.3 s, and the 9 MB of the TypeScript compiler 12 s, of which 2 are for early
errors. That's about 1 to 4 µs for each character. More than half is for reading the tokens. Compiled to JavaScript, jQuery takes 2.6 s.
