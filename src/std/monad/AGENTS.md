# :std/monad: notes for agents

Read [monad.md](../monad.md) first; it is the whole reference, in one file on purpose,
so that there are no docs among the sources. This file has what isn't obvious from the code: the decisions, the traps, and how to check a change. The [stdlib's](../AGENTS.md) and the
[top](../../../AGENTS.md) AGENTS.md apply too. [:std/text/parsec](../text/parsec/AGENTS.md) is built on this.

## Goal

The monads of [All About Monads](https://wiki.haskell.org/All_About_Monads), but practical, and made for a Scheme
with checked types. It replaces several unfinished versions from 2024 and 2025, whose docs were in Org.

## Decisions

- **No instance for `:t`.** The old versions made every object an identity monad. But an interface object is also a
  `:t`, and a cast tries the interface object itself first. So a `MonadState` that was cast to `Monad` silently became
  Identity. Only lists, and structs that inherit from `monad`, are monads.
- The monad is always an explicit argument, and comes first.
- `MonadReader` and `MonadWriter` have no short `Reader` and `Writer`, as those are interfaces of `:std/io`.
- `put!` returns the old state, like `set` in Hutton and Meijer's paper.
- `MaybeMonad` uses `Some` and `#f` of `:std/struct/option`, so `#f` can be a value. `fail` drops its reason.
- An error of `errorT` is an `Error` that is returned. Nothing is raised.
- Transformers inherit lifted methods from `transformer`. What takes monadic values depends on their shape, so that is in
  `direct-transformer` (values of the inner monad) and `applied-transformer` (procedures that return those). `contT` is
  neither, so it has no `or`, `plus`, `catch`, `listen` or `censor`.

## Traps

- `(instance (m Monad) type ...)` casts to `Monad` in every method, also where `m` isn't used. In `Identity` that made
  everything on top of it about three times slower. Write `(instance Monad (self type) ...)` for anything that runs often.
- An implementation has to match the signature of the interface exactly: the same positional arguments and the same
  tail. Types and defaults are only in the interface. For `(run . args)`, use `(run . args)` and `match`.
- Two instances of the same method for one type are a rebind conflict. That's why there are base structs, and no macro
  that defines the lifted methods for each transformer.
- A variable or slot with the name of a type shadows the type ("unresolved type").
- `[a . (f x)]` reads as `[a f x]`. Use `cons`.
- Arguments are evaluated first, so `du` expands to `>>=` with a lambda, also for clauses without a variable. With `>>`,
  the rest would be evaluated too early, and recursion would never end.
- In a `defrule`, `m.>>=` from the template doesn't see the `m` of the user. Use `(Monad->>= m ...)`.

## Checking a change

The order of the modules is that in `build-spec.ss`. Compile what changed and everything after it, then run the tests:

```sh
cd src; ../run.sh gxc -O -d ../build/lib std/monad/identity.ss   # and so on
./build.sh test std/monad-test.ss std/text/parsec-test.ss             # at the top
```

`monad-test.ss` checks the monad laws, and those of `lift`, for all monads. Add a new one there.

The examples in the `.md` files are tests by convention: in a `scheme` block that starts with `> `, the result is on the lines
after each expression, as `write` prints it. Other `scheme` blocks are definitions, shared by
the `##` section. Blocks without a language are signatures. Run the examples that you change, and give each new export an entry.

## Status (2026-12-16)

Done and tested in C. In JavaScript, with node, the tests also pass. A whole `make stdlib` with
these in `build-spec.ss` passes. With `GERBIL_BUILD_CORES=1` it needs 14 GB of memory; with 10, it was killed in
`text/markup/djot/ast`, which has nothing to do with these.
