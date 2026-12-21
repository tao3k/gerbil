# :javascript/parser: notes for agents

Read [parser.md](../parser.md) first; it is the whole reference, in one file on purpose. This file has what isn't
obvious from the code. The [notes on :std/text/parsec](../../../std/text/parsec/AGENTS.md) also go for this.

## Goal

A parser that follows ECMA-262, 17th edition, and quotes it. Someone with the specification next to the code should
find each production, under the same name and in the same order.

## Layout

| | |
|---|---|
| `unicode.ss` | the tables for `ID_Start` and `ID_Continue`, and the names of properties for `\p` |
| `ast.ss` | the structs |
| `lexical.ss` | §12 and B.1.1: characters to tokens, and the tokens as a `Stream` |
| `cover.ss` | what was parsed as an expression, into a pattern or parameters |
| `syntax.ss` | macros and parsers for `grammar.ss`: `token-case`, `node`, `<semicolon>`, the parameters |
| `grammar.ss` | §13 to §16, B.3.3 and B.3.5 |
| `regular-expression.ss` | §22.2.1 and B.1.2: whether a regular expression is valid |
| `early-errors.ss` | everything that the specification lists under Early Errors |

## Decisions

- **Two levels, as in the specification.** The grammar is a parser of tokens, and the next one is only read when it's needed. How
  to read a `/` or a `}` depends on the grammar, so these are read again with the other goal, from the cursor in the token.
- The parameters `[In, Yield, Await, Return]` are bits in the user state, which goes back together with the input. Set them
  with `with-parameters`.
- **Semicolons** that are left out are only in `<semicolon>`, and `[no LineTerminator here]` uses `same-line`. Every token knows if
  there was a line terminator before it.
- **Cover grammars** are parsed as expressions and then converted. There's no `try` for `(a, b) => c`, so it's never parsed twice.
- **Early errors are a separate pass.** `'use strict'` comes after the name and the parameters of the function that it's for, so the parser
  can't know yet.
- A struct has the name of its nonterminal. Names aren't from ESTree.
- A field's initializer gets `?Await`, as the specification has it. Two tests from SpiderMonkey disagree.

## Traps

- **Looking one token ahead reads it.** After a `/` or `}` that has to be read again, use `again-as`, which only peeks.
  Going past the token first reads the one after it with the wrong goal.
- The slots in `ast.ss` have no types on purpose: with types it takes 2 minutes to compile instead of 20 seconds.
- `'||` isn't a symbol with two bars. Use `(string->symbol "||")`.
- The C compiler warns about trigraphs because of `??=`. These are harmless.
- `lexical.ss` is imported by `syntax.ss`, which has macros, so after a change there, also compile `grammar.ss` and `parser.ss`.
- Quote from the specification itself, not from memory. `[...]` marks what is left out.

## Checking a change

Besides [parser-test.ss](../parser-test.ss), run the whole of test262 and test262-parser-tests; the files aren't in this
repository. The numbers to compare with are in [parser.md](../parser.md#conformance). In test262, files with `negative:` and `phase: parse` have to
fail, and all others have to pass; `flags:` says `module`, `onlyStrict` or `raw`.

Parse something large too, such as `typescript.js`, with a limit on memory.

## Not there

- A faster lexer: each token goes through several parsers, about 5 µs.
- Comments in the tree, more than one error, JSX and TypeScript, or a printer from structs to text.

## Status (2026-12-16)

Done and tested in C and, with node, in JavaScript. That needs the Gambit of our fork, which `src/gambit` pins
(the `gerbil-patches` branch of mighty-gerbils/gambit).
