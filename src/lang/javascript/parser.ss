;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; a parser for ECMAScript® 2026 (ECMA-262, 17th edition), with structs for its syntax
(import :std/text/parsec
        ./parser/ast
        ./parser/early-errors
        ./parser/grammar
        ./parser/lexical
        ./parser/syntax)
(export parse-script
        parse-module
        parse-javascript
        ParsecError ParsecError?
        ParsecError-location ParsecError-expected
        ;; every struct, with Node->list and for-each-child
        (import: ./parser/ast)
        ;; the nonterminals, for parse-javascript
        <Script> <Module>
        <StatementList> <StatementListItem> <Statement> <Declaration>
        <ModuleItem> <ImportDeclaration> <ExportDeclaration>
        <Expression> <AssignmentExpression> <LeftHandSideExpression> <PrimaryExpression>
        <ClassElement> <PropertyDefinition> <FormalParameters> <BindingTarget>)

;; The parsers of the grammar are made in this one, so they have to run in it.
(def javascript-parsec (current-parsec))

;; These take a string or an input port. They raise a ParsecError for a Syntax Error. Without
;; `early-errors?` that's only for what isn't in the grammar, and the tree can have
;; things in it that don't mean anything.

(def (parse-script input early-errors?: (early-errors? #t))
  => Script
  (: (run <Script> input IN #f #f early-errors?) Script))

(def (parse-module input early-errors?: (early-errors? #t))
  => Module
  (: (run <Module> input (fxior IN MODULE) #t #f early-errors?) Module))

;; The value of any nonterminal, for the whole input. With `yield?`, `await?` and `return?`
;; it's as in the body of such a function, with `module?` as in a module, and with
;; `strict?` as in strict mode code.
(def (parse-javascript (p : :procedure) input
                       yield?: (yield? #f)
                       await?: (await? #f)
                       return?: (return? #f)
                       module?: (module? #f)
                       strict?: (strict? #f)
                       early-errors?: (early-errors? #t))
  (run (whole p)
       input
       (fxior IN
              (if yield? YIELD 0)
              (if await? AWAIT 0)
              (if return? RETURN 0)
              (if module? MODULE 0))
       module? strict? early-errors?))

(def-parsec (whole p)
  x <- p
  <EndOfInput>
  (.return x))

(def (run p input parameters module? strict? early-errors?)
  (let (result
        (parameterize ((current-parsec javascript-parsec))
          (parse p (open-javascript input module?) user: parameters)))
    (when early-errors?
      (for-each (lambda (node)
                  (when (Node? node)
                    (check-early-errors node module?: module? strict?: strict?)))
                (if (list? result) result [result])))
    result))
