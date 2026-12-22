# :std/text/parsec: notes for agents

Read [parsec.md](../parsec.md) first; it is the whole reference, in one file on
purpose. This file has what isn't obvious from the
code. Read the [notes on :std/monad](../../monad/AGENTS.md) too: its decisions, its traps, and how to check a change also go for this.

## Goal

The parser of Hutton and Meijer's [Monadic Parser Combinators](https://people.cs.nott.ac.uk/pszgmh/monparsing.pdf), with the
engine of Leijen and Meijer's Parsec: fast and LL(1) by default, with unlimited lookahead and any number of
results when asked. It has to be good enough for Markdown and Org mode.

## Layout

| | |
|---|---|
| `interface.ss` | the one interface, `Parsec` |
| `stream.ss` | the input: cursors in chunks of text, and `Stream` for anything else |
| `transformer.ss` | `parsecT`, the primitives, errors, and the loops `parser-fold` and `parser-until` |
| `combinators.ss`, `char.ss` | the other methods, as more instances for `parsecT` |
| `run.ss` | `current-parsec`, `parse` and others |
| `syntax.ss` | `do-parsec`, `def-parsec`, `def-parsec-bnf` |

## Decisions

- A parser is a procedure from a `parstate` to a `reply` or a `failed`, in the inner monad. Nothing that it can see is
  mutated, so going back is using the old `parstate`. One of the versions of 2025 moved a
  cursor in a shared buffer instead; don't go back to that.
- `or` only looks at `consumed?`. `fail` and `zero` let `or` go on. `throw` sets `thrown?`, which no `or` passes, also when
  nothing was consumed. `try` makes either into an ordinary failure, and `catch` starts again where `p` did.
- `plus` is every result if the inner monad has `Plus`, and `or` otherwise.
- One interface, not four that inherit: each interface gets its own code for all methods that it inherits. With four,
  `char.ss` took almost two minutes to compile.
- The method is `label`, as `P.?` means something else in dotted syntax. `do-parsec` takes `.?` for it.
- `do-parsec` replaces `%%app`, so only applications `(.method ...)` are methods, and a lexical binding wins.
- `def-parsec` makes the parser at the first run. That is what lets rules refer to later ones and to themselves. It also
  means that the first clause is evaluated once.

## Traps

- In the `%%app` of `syntax.ss`, expand to `%%app-dotted`. Any plain application in the template goes through the new
  `%%app` again, and the expander runs until the memory is gone.
- **Casts cost.** `(Stream x)` copies a table of methods, so the input is used as a bare `cursor`, through `input-peek` and
  `input-advance`. Use `(using (m self.monad :- Monad) ...)` or `&Monad-return` for the inner monad, which is cast once, when it
  is made.
- **Don't make text for errors early.** Most notes are thrown away. `expected` has a list `[token]` for a literal, and only
  `note->error` writes it.
- **Don't hold on to old replies.** In `>>=`, only `hint` and `consumed?` are used after the next parser. With the reply
  itself, all of the input from there on stayed in memory.
- `or`, `label`, `look-ahead`, `not` and `catch` do keep their start until the parser returns. Parsec avoids that for `or` with
  laziness, which isn't there in Scheme. It's documented, not solved.
- The notes are merged by position, the furthest wins, and `expected` is in reverse order.
- `chunk-size` as a slot and as a constant clash, because of the accessor. The same goes for `expected-note`, which is not
  `note-expected`.
- A method is found under the interface that declares it. To override `spaces`, use an instance of `Parsec`, also if there's
  an interface that inherits from it.
- Parsers belong to the `current-parsec` in which they were made.
- A `List` check traverses the spine when the compiler lacks proof of properness. Rechecking every suffix made `token-list` quadratic.
- Don't build a list by recursion through `>>=`: that keeps every reply alive, and 3 MB of input took 6 GB. Use `parser-fold`,
  as `many` and `parser-sep-end` do.

## Speed

Measured in C with `-O` on one machine, so only compare with your own baseline: 0.2 µs per character for lines with
`take-while`, 0.35 for `skip-many` of `any-token`, and 0.55 for CSV with short fields. Measure again after
a change to `transformer.ss` or `stream.ss`, and also parse a large file from a port and look at what stays alive after a collection.

## JavaScript

[:javascript/parser](../../../lang/javascript/parser) is a parser for all of ECMAScript 2026 made with this; see its [notes](../../../lang/javascript/parser/AGENTS.md). It's the
largest user, so run its tests after a change here.

## Not there

- Tables of operators, a maker of lexers, tracing, more than one error, and `match`. See the [comparison](../parsec.md#comparison).
- A lazy list as the inner monad. With `[]`, all the results are computed, so there has to be a finite number.
- Methods of an extended interface in `do-parsec`, which is always about `Parsec`.

## History

2024: combinators, BNF and the dotted syntax. January 2025: the same with fixes and parsers for Markdown and Org, which are now
tests in [parsec-test.ss](../parsec-test.ss). Summer 2025: two restarts with only the primitives. This one, of December 2026, has
the parts that worked of each.

## Status (2026-12-16)

Same as that of [:std/monad](../../monad/AGENTS.md#status-2026-12-16).
