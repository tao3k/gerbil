# Monads

## Overview {#module-overview}

A monad is a way to chain computations where something has to happen *between* the steps:
stop when there is no value, pass a state along, collect output, try every alternative. The
steps say what to do. The monad says how they are combined, and is written once.

For a concrete starting point, compare an optional lookup with a list of
alternatives. A missing value stops the lookup. An empty list ends only the
current branch of a search, leaving other alternatives available.

```scheme
(import :std/monad)
```

### An example: cloned sheep

A cloned sheep has a mother, but may not have a father. Who is the father of the mother's
mother? At every step the answer can be missing:

```scheme
(import :std/monad
        :std/instance)

(def mothers '((dolly . molly) (molly . polly)))
(def fathers '((polly . woolly)))

(def (mother sheep) (assgetq sheep mothers))
(def (father sheep) (assgetq sheep fathers))

(def (great-grandfather/by-hand sheep)
  (let (mom (mother sheep))
    (and mom
         (let (gran (mother mom))
           (and gran (father gran))))))
```

Every step does the same: check, and go on with the value. A monad is the place to write
that once:

```scheme
(defstruct (or-false monad) ())

(instance Monad (self or-false)
  ((return a) a)
  ((>>= ma f) (and ma (f ma))))

(def OrFalse (make-or-false))

(def (great-grandfather sheep)
  (du (m OrFalse : Monad)
    mom  <- (mother sheep)
    gran <- (mother mom)
    (father gran)))
```

```scheme
> (great-grandfather 'dolly)
woolly
> (great-grandfather 'molly)
#f
```

That is a complete monad. The one in the library that does this is [`MaybeMonad`](#maybemonad).

### What a monad is

Two procedures:

| | |
|---|---|
| `(m.return a)` | makes a *monadic value* of a plain one |
| `(m.>>= ma f)` | "bind": takes the value out of `ma` and applies `f` to it, which returns the next monadic value |

What a monadic value looks like is up to the monad. It can be a list of all the possible
values, a pair of a value and some output, or a procedure that waits for a state.

The monad itself is an object that implements the [`Monad`](#monad) interface. It
only selects the methods. A monadic value doesn't know which monad it belongs to.

#### The monad laws

```
(m.>>= (m.return a) f)     =  (f a)                                      left identity
(m.>>= ma m.return)        =  ma                                         right identity
(m.>>= (m.>>= ma f) g)     =  (m.>>= ma (lambda (a) (m.>>= (f a) g)))    associativity
```

The first two say that `return` does nothing but wrap. The third says that it doesn't matter
how steps are grouped, so any of them can be moved into a procedure of their own. Nothing checks
the laws for your own monads. A test should.

#### Zero and plus

Some monads also have a `zero`, the value for "no result", and ways to combine alternatives:
`plus` is the results of both, and `or` is those of the second only when the first has none.

```
(m.plus (m.zero) ma)  =  ma          (m.or (m.zero) ma)  =  ma
(m.plus ma (m.zero))  =  ma          (m.or ma (m.zero))  =  ma
(m.>>= (m.zero) f)    =  (m.zero)
```

With one result at most, as in `MaybeMonad`, `plus` can only be the same as `or`.

### When to use one

- The same plumbing is needed between many steps: checks, a state argument, a log.
- How the steps are combined should be a choice. The same parser can return the first result or all of
  them, depending on the monad inside.
- It should be possible to go back. A state in a monad is never mutated, so an old one is still good.

Scheme already does a lot of this without one. Side effects need no permission here, so there is no IO
monad. For a counter use a variable, for an unexpected error an exception, and for a setting a parameter.

### Coming from Haskell

The types of Gerbil's interfaces are checked, but nothing is inferred from the type that is
*returned*. That makes three differences.

**The monad is an argument.** In Haskell, the compiler finds out which `return` is meant. Here
`m.return` says so, and the [procedures for any monad](#procedures-for-any-monad) take the
monad first. In `(m monad : Monad)`, `:` casts to the interface, and raises an error there and then if
that isn't a monad.

**Arguments are evaluated first.** In `(m.>> ma mb)`, the expression `mb` is evaluated before `>>` is
called, even when `ma` turns out to fail. The resulting monadic value is still ignored as it should be, but an endless
recursion isn't. [`du`](#du) only evaluates a clause when the monad gets there.
Also, lists aren't lazy, so all of the results are computed.

**Not everything is a monad.** Only lists are, and structs with an instance. If any object could be one, a
mistake would silently be the identity monad.

| Haskell | Gerbil |
|---|---|
| `do`, `x <- ma` | `du`, `x <- ma` |
| `let x = a` in a `do` | `(let (x a) (du m ...))` |
| `return`, `pure`, `>>=`, `>>` | `m.return`, `m.>>=`, `m.>>` |
| `fmap`, `<$>`, `liftM`, `liftM2` ... | `liftM` |
| `ap`, `<*>` | `apM` |
| `join`, `sequence`, `mapM`, `mapM_` | `joinM`, `sequenceM`, `mapM`, `for-eachM` |
| `foldM`, `filterM`, `zipWithM`, `replicateM` | `foldM`, `filterM`, `zipWithM`, `repeatM` |
| `mzero`, `mplus`, `msum`, `guard` | `m.zero`, `m.plus`, `sumM`, `guardM` |
| `<\|>` | `m.or` |
| `when`, `unless` | `whenM`, `unlessM` |
| `get`, `put`, `state`, `gets`, `modify` | `m.get`, `m.put!`, `m.state`, `getsM`, `modifyM` |
| `ask`, `local`, `asks` | `m.ask`, `m.local`, `asksM` |
| `tell`, `listen`, `censor` | `m.tell`, `m.listen`, `m.censor` |
| `throwError`, `catchError` | `m.throw`, `m.catch` |
| `callCC` | `m.call/cc` |
| `lift` | `m.lift` |
| `runState m s` and so on | `(m.run ma s)`, or apply the monadic value |
| `Identity`, `MaybeMonad`, `[]` | `Identity`, `MaybeMonad`, `[]` |
| `State`, `Reader`, `Writer`, `Cont` | `state`, `reader`, `writer`, `cont` |
| `StateT s m`, `ExceptT e m` ... | `(stateT m)`, `(errorT m)` ... |
| `IO`, `MonadIO`, `liftIO` | not needed |

### Syntax and Procedures

The monad is the first argument of each operation. See the [alphabetical reference](#reference) for individual signatures and examples.

#### Syntax

Use [`du`](#du) to sequence computations and [`<-`](#-) to bind a result.

#### Procedures for Any Monad

The [mapping](#mapm-for-eachm), [folding](#foldm) and [sequencing](#sequencem) operations work with any `Monad`.

#### Procedures for Certain Monads

Operations such as [`getsM`](#getsm) and [`asksM`](#asksm) require additional interfaces.

### The Monads

The macro and procedure examples below use these imports.

```scheme
(import :std/monad
        :std/error
        :std/struct/option)
```

| Monad | Computations that | `>>=` |
|---|---|---|
| [`Identity`](#identity) | only return a value | applies the procedure |
| [lists](#lists) | have any number of results | goes on with each result, and collects what that gives |
| [`MaybeMonad`](#maybemonad) | may have no result | stops when there's nothing |
| [`errorT`](#errort) | may fail, for a reason | stops at an error, and passes that on |
| [`state`](#state-statet) | use a state | passes the new state to the next step |
| [`reader`](#reader) | read from an environment | passes the same environment to every step |
| [`writer`](#writer) | also have output | appends the output |
| [`cont`](#cont) | can be left, or go on later | makes the next step part of the continuation |

All but lists are also a [transformer](#transformers), which adds the same to another monad.

#### Identity
```
Identity
```

| | |
|---|---|
| A monadic value | is the value |
| `>>=` | applies the procedure |
| Useful for | the bottom of a stack of transformers, and for code that takes any monad |

::: tip Examples:
```scheme
> (du (m Identity : Monad)
    x <- (m.return 41)
    (m.return (1+ x)))
42
```
:::

#### Lists
```
[]
```

| | |
|---|---|
| A monadic value | is a list of all the possible values |
| `>>=` | applies the procedure to each of them, and appends the lists |
| Useful for | searching, and anything that can have more than one answer |
| `zero`, `fail` | the empty list |
| `plus` | appends |
| `or` | the first one, unless it's empty |

Any list selects this monad, as it's about the type, but `[]` is the usual one.

::: tip Examples:
```scheme
> (du (m [] : MonadZero)
    c <- (iota 20 1)
    b <- (iota c 1)
    a <- (iota b 1)
    (guardM m (= (+ (* a a) (* b b)) (* c c)))
    (m.return [a b c]))
((3 4 5) (6 8 10) (5 12 13) (9 12 15) (8 15 17) (12 16 20))
```
:::

Lists aren't lazy: all results are computed, even if only the first is used.

#### MaybeMonad
```
MaybeMonad
(maybeT inner)
```

| | |
|---|---|
| A monadic value | is an option of `:std/struct/option`: `(Some value)`, or `#f` for nothing |
| `>>=` | applies the procedure to the value, or stays `#f` |
| Useful for | a chain of steps that can each have no answer |
| `zero`, `fail` | `#f` |
| `or`, `plus` | the first that isn't `#f` |

As a value is in a `Some`, it can be `#f` itself. To find out why there's nothing, use [`errorT`](#errort).

::: tip Examples:
```scheme
(def (divide a b)
  (using (m MaybeMonad : MonadZero)
    (if (zero? b) (m.zero) (m.return (/ a b)))))
```
```scheme
> (Some-value (mapM MaybeMonad (cut divide 12 <>) [1 2 3]))
(12 6 4)
> (mapM MaybeMonad (cut divide 12 <>) [1 0 3])
#f
> (Some-value (Or-or MaybeMonad (divide 1 0) (divide 4 2)))
2
```
:::

#### errorT

```scheme def
(defstruct (errorT direct-transformer) ())
```

```
(errorT inner)
```

| | |
|---|---|
| A monadic value | is a value, or an `Error` object of `:std/error` |
| `>>=` | applies the procedure, unless it's an `Error` |
| Useful for | errors that are a part of the result |
| `throw` | an `Error` with a message and irritants |
| `catch` | applies the handler to the `Error` |

There's no name for `(errorT Identity)`. An `Error` that is returned is the same as one that is thrown.

::: tip Examples:
```scheme
(def Try (errorT Identity))

(def (checked-sqrt n)
  (using (m Try : MonadError)
    (if (< n 0)
      (m.throw "negative" n)
      (m.return (sqrt n)))))
```
```scheme
> (checked-sqrt 16)
4
> (Error-irritants (Monad->>= Try (checked-sqrt -1) checked-sqrt))
(-1)
> (using (m Try : MonadError)
    (m.catch (checked-sqrt -1)
             (lambda (e) (m.return (Error-message e)))))
"negative"
```
:::

Nothing is raised. An exception that is raised in a step isn't caught by `catch` either.

#### state stateT
```
state
(stateT inner)
```

| | |
|---|---|
| A monadic value | is a procedure from a state to a pair `(value . new-state)` |
| `>>=` | passes the new state to the next step |
| Useful for | a state that can be undone, or that many procedures share |
| `get`, `put!`, `state` | the state, replacing it, and both |
| `run` | `(m.run ma state)` applies the monadic value |

Nothing is mutated. For one counter, a variable is easier.

::: tip Examples:
```scheme
;; the next number is the state
(def (next-id)
  (MonadState-state state (lambda (n) (cons n (1+ n)))))

(def (label-all names)
  (mapM state
        (lambda (name)
          (du (m state : Monad)
            id <- (next-id)
            (m.return [name id])))
        names))
```
```scheme
> ((label-all '(a b c)) 10)
(((a 10) (b 11) (c 12)) . 13)
```
:::

Without a state, `(m.run ma)` uses the monad itself for a `state`, so a struct that inherits from `state-monad` can
have the state in its slots. For a `stateT` it is void.

#### reader
```
reader
(readerT inner)
```

| | |
|---|---|
| A monadic value | is a procedure from an environment to a value |
| `>>=` | passes the same environment to every step |
| Useful for | bindings and configuration that are shared |
| `ask`, `local` | the environment, and a part of the computation with another |
| `run` | `(m.run ma environment)` applies the monadic value |

A parameter does this for a whole thread. The environment of a reader is an argument, so a closure that is called
later doesn't see another one.

::: tip Examples:
```scheme
(def (evaluate exp)
  (using (m reader : MonadReader)
    (match exp
      (['let var value body]
       (du m
         v <- (evaluate value)
         (m.local (lambda (env) (cons (cons var v) env))
                  (evaluate body))))
      (['+ a b] (liftM m + (evaluate a) (evaluate b)))
      ((? symbol?) (asksM m (cut assgetq exp <>)))
      (else (m.return exp)))))
```
```scheme
> ((evaluate '(+ (let x (+ x 1) x) x)) '((x . 20)))
41
```
:::

#### writer
```
writer
(writerT inner [empty: []] [append: append])
```

| | |
|---|---|
| A monadic value | is a pair `(value . output)` |
| `>>=` | appends the output of the next step |
| Useful for | a log, a trace, or code that is generated on the way |
| `tell` | adds output |
| `listen`, `censor` | the output of a part, and changing that |

By default the output is a list, so `(m.tell [x])` adds one `x`.

::: tip Examples:
```scheme
(def (gcd/log a b)
  (using (m writer : MonadWriter)
    (if (zero? b)
      (m.return a)
      (du m
        (m.tell [[a 'mod b '= (modulo a b)]])
        (gcd/log b (modulo a b))))))
```
```scheme
> (gcd/log 8 3)
(1 (8 mod 3 = 2) (3 mod 2 = 1) (2 mod 1 = 0))
```
:::

The output can be anything with an empty one and a way to append: what is known as a monoid. Here it is a number:

```scheme
> (du (m (writerT Identity empty: 0 append: +) : MonadWriter)
    (m.tell 40)
    (m.tell 2)
    (m.return 'cost))
(cost . 42)
```

#### cont
```
cont
(contT inner)
```

| | |
|---|---|
| A monadic value | is a procedure that takes the continuation |
| `>>=` | makes the next step part of the continuation |
| Useful for | leaving early, and for going on later or more than once |
| `call/cc` | gives you a procedure that leaves |
| `run` | `(m.run ma [k])`, where `k` is the last continuation; by default it returns the value |

Scheme has its own `call/cc`. The monadic version also captures state that exists only in the
monad, such as the state of a nested `stateT`.

::: tip Examples:
```scheme
(def (safe-divide a b)
  (du (m cont : MonadCont)
    (m.call/cc
      (lambda (leave)
        (du m
          (whenM m (zero? b) (leave 'infinity))
          (m.return (quotient a b)))))))
```
```scheme
> (Runnable-run cont (safe-divide 10 2))
5
> (Runnable-run cont (safe-divide 10 0))
infinity
```
:::

### Transformers

Most programs need more than one monad: a state, and errors. A transformer adds one to
any other monad, and the result is a monad again.

The macro and procedure examples below use these imports.

```scheme
(import :std/monad
        :std/instance
        :std/struct/option)
```

#### Combining Monads

`(stateT [])` is a state with any number of results. Here the state is the list of digits that are left, and
picking one has as many results as there are digits:

```scheme
(def Puzzle (stateT []))

(def (pick-digit)
  (du ((m Puzzle : MonadState)
       (t Puzzle : MonadTrans))
    digits <- (m.get)
    d      <- (t.lift digits)
    (m.put! (remove (cut eqv? d <>) digits))
    (m.return d)))

;; SO + SO = TOO, where each letter is another digit
(def so-so
  (du (m Puzzle : MonadZero)
    s <- (pick-digit)
    o <- (pick-digit)
    t <- (pick-digit)
    (let ((so  (+ (* 10 s) o))
          (too (+ (* 100 t) (* 11 o))))
      (du m
        (guardM m (and (> s 0) (> t 0) (= (+ so so) too)))
        (m.return [so '+ so '= too])))))
```

```scheme
> (map car (so-so (iota 10)))
((50 + 50 = 100))
```

By hand, each step would be a loop that passes the digits that are left to the next one.

##### lift

`(t.lift c)` takes a monadic value of the inner monad. Above, that's a list. It follows two laws:

```
(t.lift (inner.return a))     =  (t.return a)
(t.lift (inner.>>= c f))      =  (t.>>= (t.lift c) (lambda (a) (t.lift (f a))))
```

##### Methods Reach Through the Stack

For the methods in the [interfaces](#interfaces), `lift` isn't needed. They work on the
whole stack, wherever the monad is that implements them:

```scheme
(def Account (stateT (writerT (maybeT Identity))))

(def (withdraw amount)
  (du ((m Account : MonadState)
       (w Account : MonadWriter)
       (f Account : MonadFail))
    balance <- (m.get)
    (if (< balance amount)
      (f.fail "not enough")
      (m.put! (- balance amount)))
    (w.tell [['withdrew amount]])))
```

```scheme
> (cdr (Some-value ((withdraw 30) 100)))
((withdrew 30))
> ((withdraw 300) 100)
#f
```

If two monads in a stack have the same method, the outer one is used, and `lift` gets to the other.

There are two exceptions, both about `contT`. A continuation doesn't know where a computation ends:

- `call/cc` isn't available through another transformer, so `contT` has to be the outermost.
- `or`, `plus`, `catch`, `listen` and `censor` aren't available through `contT`.

##### The Order Matters

What is inside survives what is outside. Here are two stacks with a state and errors:

```scheme
(def (put-and-throw stack)
  (using ((s stack : MonadState)
          (e stack : MonadError))
    (e.catch (e.>> (s.put! 'new) (e.throw "oops"))
             (lambda (_) (s.get)))))
```

```scheme
> ((put-and-throw (errorT state)) 'old)
(new . new)
> ((put-and-throw (stateT (errorT Identity))) 'old)
(old . old)
```

With `errorT` on the outside, the state isn't affected by an error. With `stateT` on the outside, an error takes
the place of the pair that has the new state, so the handler starts with the old one: that is an undo.

To choose, write down what the result should be, and read it from the inside out:

| Transformer | a monadic value |
|---|---|
| `(maybeT m)` | `m (Some value)` or `m #f` |
| `(errorT m)` | `m value` or `m Error` |
| `(stateT m)` | `state -> m (value . state)` |
| `(readerT m)` | `environment -> m value` |
| `(writerT m)` | `m (value . output)` |
| `(contT m)` | `(value -> m result) -> m result` |
| [`(parsecT m)`](text/parsec.md) | `position -> m reply` |

#### The Transformers

```scheme def
(defstruct (contT transformer) ())
(defstruct (maybeT direct-transformer) ())
(defstruct (readerT applied-transformer) ())
(defstruct (stateT applied-transformer) ())
(defstruct (writerT direct-transformer) (empty append)
  constructor: :init!)
```

Each transformer adds an effect to an inner monad. For example, `stateT` passes a
state between steps and `writerT` combines the output of those steps with the
supplied append operation.

##### maybeT errorT stateT readerT writerT contT
```
(maybeT inner)
(errorT inner)
(stateT inner)
(readerT inner)
(writerT inner [empty: []] [append: append])
(contT inner)
```

These are structs, and `inner` is any monad. They are described with
[the monads](#the-monads). `MaybeMonad`, `reader`, `writer` and `cont` are the transformer with `Identity` inside.
`state` is a struct of its own, `state-monad`.

#### Writing Your Own

##### The monad struct

```scheme def
(defstruct monad ())
```

The base of all these structs. It's the identity monad, and defines `>>` with the `>>=` of a struct that inherits
from it. So a new monad only needs `return` and `>>=`:

```scheme
(defstruct (or-false monad) ())

(instance Monad (self or-false)
  ((return a) a)
  ((>>= ma f) (and ma (f ma))))
```

```scheme
> (Monad->> (make-or-false) #f 42)
#f
```

##### transformer direct-transformer applied-transformer

```scheme def
(defstruct (applied-transformer transformer) ())
(defstruct (direct-transformer transformer) ())
(defstruct (transformer monad) (inner))
```

The bases for a transformer. They implement the methods of the interfaces with those of `inner`, for what
the new one doesn't override. Which one depends on the monadic values:

- `direct-transformer`: they are monadic values of `inner`, like those of `maybeT`.
- `applied-transformer`: they are procedures of one argument that return one, like those of `stateT`.
- `transformer`: anything else. Only the methods that don't *take* a monadic value are there.

A new transformer has to define `Monad` and `Transformer`. This one counts the steps:

```scheme
(defstruct (countT applied-transformer) ())

(instance Monad (self countT)
  ((return a)
   (lambda (n) (Monad-return self.inner (cons a n))))
  ((>>= ma f)
   (lambda (n)
     (du (inner self.inner : Monad)
       pair <- (ma n)
       (with ([a . n] pair)
         ((f a) (1+ n)))))))

(instance Transformer (self countT)
  ((lift c)
   (lambda (n)
     (du (inner self.inner : Monad)
       a <- c
       (inner.return (cons a n))))))
```

```scheme
> ((du (m (countT []) : MonadPlus)
     a <- (m.plus (m.return 1) (m.return 2))
     b <- (m.return 10)
     (m.return (+ a b)))
   0)
((11 . 2) (12 . 2))
```

It breaks a law: `(m.>>= (m.return a) f)` counts one more step than `(f a)`. So with this one, moving
steps into a procedure changes the result.

::: warning
Write `(instance Monad (self type) ...)`. With `(instance (m Monad) type ...)`, each call of each method first
casts to `Monad`, which can take longer than the method itself.

Don't define an instance of `Monad` for `:t`. It would also be one for the objects of other interfaces, and
change what a cast between interfaces does.
:::

## Exports

| Binding | Purpose |
| --- | --- |
| [`Monad`](#monad) | Return and bind values. |
| [`Runnable`](#runnable), [`MonadRunnable`](#runnable) | Run computations. |
| [`Identity`](#identity) | Compute an ordinary value. |
| [`MaybeMonad`](#maybemonad) | Represent an optional result. |
| [`State`](#state), [`MonadState`](#state) | Read and update state. |
| [`MonadReader`](#monadreader) | Access a shared environment. |
| [`MonadWriter`](#monadwriter) | Collect output. |
| [`ErrorHandler`](#errorhandler), [`MonadError`](#errorhandler) | Raise and handle errors. |
| [`Fail`](#fail), [`MonadFail`](#fail) | Represent failure. |
| [`Zero`](#zero), [`MonadZero`](#zero) | Represent no result. |
| [`Plus`](#plus), [`MonadPlus`](#plus), [`MonadZeroPlus`](#plus) | Combine results. |
| [`Or`](#or), [`MonadZeroOrPlus`](#or) | Choose an alternative. |
| [`MonadCont`](#monadcont) | Capture continuations. |
| [`Transformer`](#transformer), [`MonadTrans`](#transformer) | Lift actions from another monad. |
| [`cont`](#cont), [`reader`](#reader), [`state`](#the-monads), [`writer`](#writer) | Select an effect. |
| [`contT`](#the-transformers), [`errorT`](#errort), [`maybeT`](#the-transformers), [`readerT`](#the-transformers), [`stateT`](#the-transformers), [`writerT`](#the-transformers) | Combine effects. |
| [`monad`](#the-monad-struct) | Define a monad. |
| [`transformer`](#transformer-direct-transformer-applied-transformer), [`direct-transformer`](#transformer-direct-transformer-applied-transformer), [`applied-transformer`](#transformer-direct-transformer-applied-transformer) | Define a transformer. |
| [`<-`](#-) | Bind an action result. |
| [`du`](#du) | Sequence actions. |
| [`whenM`](#whenm-unlessm), [`unlessM`](#whenm-unlessm) | Run a conditional action. |
| [`apM`](#apm) | Apply a wrapped procedure. |
| [`asksM`](#asksm) | Read part of the environment. |
| [`filterM`](#filterm) | Filter with effects. |
| [`foldM`](#foldm) | Fold with effects. |
| [`getsM`](#getsm) | Read part of the state. |
| [`guardM`](#guardm) | Fail when a guard is false. |
| [`joinM`](#joinm) | Flatten one layer. |
| [`liftM`](#liftm) | Lift a procedure. |
| [`mapM`](#mapm-for-eachm), [`for-eachM`](#mapm-for-eachm) | Map or iterate with effects. |
| [`modifyM`](#modifym) | Update the state. |
| [`repeatM`](#repeatm) | Repeat an action. |
| [`sequenceM`](#sequencem) | Sequence a list of actions. |
| [`sumM`](#summ) | Combine alternatives. |
| [`zipWithM`](#zipwithm) | Combine two lists. |

## Reference

### Types and templates

#### Interfaces

What a monad can do is in its interfaces. Ask for the least that you use: a procedure that takes a
`Monad` works with all of them.

The signatures are those of the [interfaces](interface.md). With `(using (m monad : MonadState) ...)`, a
method is `(m.get)`. The generated procedure `(MonadState-get monad)` does the same for a single call.

#### Monad interfaces {#overview}

| Interface | inherits from `Monad` and | methods |
|---|---|---|
| [`Monad`](#monad) | | `return` `>>=` `>>` |
| [`MonadRunnable`](#runnable) | `Runnable` | `run` |
| [`MonadState`](#state) | `State` | `get` `put!` `state` `run` |
| [`MonadReader`](#monadreader) | | `ask` `local` |
| [`MonadWriter`](#monadwriter) | | `tell` `listen` `censor` |
| [`MonadError`](#errorhandler) | `ErrorHandler` | `throw` `catch` `error?` |
| [`MonadFail`](#fail) | `Fail` | `fail` |
| [`MonadZero`](#zero) | `Zero` | `zero` |
| [`MonadPlus`](#plus) | `Plus` | `plus` |
| [`MonadZeroPlus`](#plus) | `Zero` `Plus` | `zero` `plus` |
| [`MonadZeroOrPlus`](#or) | `Zero` `Or` `Plus` | `zero` `or` `plus` |
| [`MonadCont`](#monadcont) | | `call/cc` |
| [`MonadTrans`](#transformer) | `Transformer` | `lift` |

The short ones, such as `State`, only have the methods, for something that has a state but isn't a
monad. There is no short one for the reader and the writer, as `Reader` and `Writer` are interfaces
of `:std/io`.

And which monad implements what:

| | `return` `>>=` | `zero` `fail` `or` `plus` | `throw` `catch` | `get` `put!` | `ask` `local` | `tell` `listen` | `call/cc` | `run` |
|---|---|---|---|---|---|---|---|---|
| [`Identity`](#identity) | yes | | | | | | | |
| [lists](#lists) | yes | yes | | | | | | |
| [`MaybeMonad`](#maybemonad), `maybeT` | yes | yes | | | | | | |
| [`errorT`](#errort) | yes | | yes | | | | | |
| [`state`](#state-statet), `stateT` | yes | | | yes | | | | yes |
| [`reader`](#reader), `readerT` | yes | | | | yes | | | yes |
| [`writer`](#writer), `writerT` | yes | | | | | yes | | |
| [`cont`](#cont), `contT` | yes | | | | | | yes | yes |
| [`parsecT`](text/parsec.md) | yes | yes | yes | yes | | | | yes |

A transformer also has the methods of the monad inside it; see
[Transformers](#methods-reach-through-the-stack).

#### Monad

```scheme def
(interface Monad
  (return a)
  (>>= ma (f : :procedure))
  (>> ma mb))
```

- `return` makes a monadic value of `a`.
- `>>=` applies `f` to the value of `ma`. `f` has to return a monadic value.
- `>>` is `>>=` that ignores the value of `ma`. A struct that inherits from [`monad`](#the-monad-struct)
  doesn't need to define it.

They have to follow the [monad laws](#the-monad-laws).

#### Runnable

```scheme def
(interface (MonadRunnable Monad Runnable))
(interface Runnable
  (run . args))
```

`run` takes the result out of the monad. The arguments depend on the monad: usually the monadic
value, and what it has to be applied to, such as the first state. A transformer that has no `run` of its own uses
that of the monad inside.

#### State

```scheme def
(interface (MonadState Monad State)
  (state (f : :procedure)))
(interface (State Runnable)
  (get)
  (put! s))
```

- The value of `get` is the state.
- `put!` replaces the state by `s`. Its value is the previous state.
- `state` applies `f` to the state. `f` returns a pair `(value . new-state)`.

See also [`getsM`](#getsm) and [`modifyM`](#modifym).

#### MonadReader

```scheme def
(interface (MonadReader Monad)
  (ask)
  (local (f : :procedure) ma))
```

- The value of `ask` is the environment.
- `local` is `ma`, in the environment that `f` returns for the current one.

See also [`asksM`](#asksm).

#### MonadWriter

```scheme def
(interface (MonadWriter Monad)
  (tell output)
  (listen ma)
  (censor (f : :procedure) ma))
```

- `tell` adds `output`. Its value is void.
- The value of `listen` is a pair `(value . output)` of what `ma` did. The output is also still added.
- `censor` is `ma`, with `f` applied to its output.

#### ErrorHandler

```scheme def
(interface ErrorHandler
  (throw (message : :string) . irritants)
  (catch exp (handler : :procedure))
  (error? thing) => :boolean)
(interface (MonadError Monad ErrorHandler))
```

- `throw` is an error with that message and those irritants. What follows it is skipped.
- `catch` is `exp`, unless that has an error. Then it's what `handler` returns for the error, which has to be a
  monadic value.
- `error?` is true for what this monad takes as an error.

#### Fail

```scheme def
(interface Fail
  (fail . args))
(interface (MonadFail Monad Fail))
```

A failure. The arguments are the reason, for a monad that has a use for it. For lists and
`MaybeMonad` this is the same as `zero`.

#### Zero

```scheme def
(interface (MonadZero Monad Zero))
(interface Zero
  (zero))
```

No result at all. This is the identity of `plus` and `or`.

#### Plus

```scheme def
(interface (MonadPlus Monad Plus))
(interface (MonadZeroPlus Monad Zero Plus))
(interface Plus
  (plus a b))
```

All of the results of `a` and `b`, when the monad has room for that. Otherwise it's the same as `or`.

#### Or

```scheme def
(interface (MonadZeroOrPlus Monad Or Plus Zero))
(interface Or
  (or a b))
```

The results of `a`, or those of `b` if `a` has none.

#### MonadCont

```scheme def
(interface (MonadCont Monad)
  (call/cc (f : :procedure)))
```

Applies `f` to a procedure that leaves `call/cc` with the value it's given. `f` returns a monadic value,
which is the result if that procedure isn't used.

#### Transformer

```scheme def
(interface (MonadTrans Monad Transformer))
(interface Transformer
  (lift c))
```

`lift` makes a monadic value of the inner monad into one of this monad. It has to follow
[two laws](#lift).

### Implemented interfaces

Lists and instances of `monad` provide the [`Monad`](#monad) operations. The specific instance determines how a computation handles failure, multiple results and effects. The [catalog](#the-monads) gives examples of each.

- [Interfaces](#interfaces): `Monad`, `MonadState`, `MonadError` and the others, with their methods
- [Syntax and procedures](#syntax-and-procedures): `du`, `mapM`, `foldM`, `guardM` ...
- [The monads](#the-monads): a catalog, with what each of them is for
- [Transformers](#transformers): how to combine them, and how to write your own

The structure, and much of the content, comes from
[All About Monads](https://wiki.haskell.org/All_About_Monads) by Jeff Newbern. The
[parser combinators](text/parsec.md) of `:std/text/parsec` are a monad too.

### Macros

The macro and procedure examples below use these imports.

```scheme
(import :std/monad
        :std/struct/option)
```

#### <-

```scheme def
<-
```

Use `var <- ma` to bind the result of `ma` inside [`du`](#du).

#### du

```scheme def
(du m clause ... last)
(du (m monad : Interface) clause ... last)
(du ((m monad : Interface) ...) clause ... last)
```

This is the `do` of Haskell, which in Scheme is a loop. The first form uses an `m` that is already bound to an
interface. The others bind it first, like `using`. With more than one binding, the clauses are combined in
the first monad.

`var <- ma` binds `var` to the value of `ma` in the clauses that follow. The value of any other clause is
ignored. The last one is the result, and can't be a binding.

::: tip Examples:
```scheme
> (du (m [] : Monad)
    x <- [1 2]
    y <- [10 20]
    (m.return (+ x y)))
(11 21 12 22)
```
:::

It is the same as:

```scheme
> (using (m [] : Monad)
    (m.>>= [1 2]
           (lambda (x)
             (m.>>= [10 20]
                    (lambda (y)
                      (m.return (+ x y)))))))
(11 21 12 22)
```

A clause that ignores the value is also a `>>=`, and not a `>>`. So it's only evaluated if the monad
gets there.

Each clause is an expression. For a plain binding, use `let` with another `du` in it:

```scheme
> (du (m [] : Monad)
    x <- [1 2]
    (let (y (* x 10))
      (du m
        z <- [y (+ y 1)]
        (m.return [x z]))))
((1 10) (1 11) (2 20) (2 21))
```

In Emacs, `(put 'du 'gerbil-indent-function 1)` indents it like this.

#### whenM unlessM

```scheme def
(whenM m test body ...)
(unlessM m test body ...)
```

The monadic value of `body`, if `test` is true, or false for `unlessM`. Otherwise a `return` of void. `test` is a
plain value. The body is only evaluated if it's needed.

::: tip Examples:
```scheme
> (du (m writer : MonadWriter)
    (whenM m #t (m.tell '(this)))
    (unlessM m #t (m.tell '(not this)))
    (m.return 'done))
(done this)
```
:::

### Procedures

#### apM

```scheme def
(def (apM (m : Monad) mf . mas))
```

Like `liftM`, but the procedure is also the value of a monadic value.

::: tip Examples:
```scheme
> (apM [] [1+ 1-] [10 20])
(11 21 9 19)
```
:::

#### asksM

```scheme def
(def (asksM (m : MonadReader) (f : :procedure)))
```

`f` of the environment.

::: tip Examples:
```scheme
> ((asksM reader car) '(first second))
first
```
:::

#### filterM

```scheme def
(def (filterM (m : Monad) (pred : :procedure) (lst : List)))
```

The elements for which the value of `(pred element)` is true. In the list monad that can be both, which gives
all the subsets:

::: tip Examples:
```scheme
> (filterM [] (lambda (_) [#t #f]) [1 2])
((1 2) (1) (2) ())
```
:::

#### foldM

```scheme def
(def (foldM (m : Monad) (f : :procedure) init (lst : List)))
```

Like `foldl`: `f` takes an element and the value so far, and returns a monadic value with the next.

::: tip Examples:
```scheme
> (foldM MaybeMonad
         (lambda (x sum) (and (number? x) (Some (+ x sum))))
         0
         [1 2 'three])
#f
```
:::

#### getsM

```scheme def
(def (getsM (m : MonadState) (f : :procedure)))
```

`f` of the state.

#### guardM

```scheme def
(def (guardM (m : MonadZero) test))
```

`zero` if `test` is false, so that the rest is skipped. Otherwise a `return` of void.

::: tip Examples:
```scheme
> (du (m [] : MonadZero)
    a <- (iota 9)
    b <- (iota 9)
    (guardM m (and (< a b) (= 24 (* a b))))
    (m.return [a b]))
((3 8) (4 6))
```
:::

#### joinM

```scheme def
(def (joinM (m : Monad) mma))
```

When the value of `mma` is a monadic value, this is that one.

::: tip Examples:
```scheme
> (joinM [] [[1] [2 3]])
(1 2 3)
```
:::

#### liftM

```scheme def
(def (liftM (m : Monad) (f : :procedure) . mas))
```

Applies `f`, a plain procedure, to the values of `mas`.

::: tip Examples:
```scheme
> (liftM [] + [1 2] [10 20])
(11 21 12 22)
> (liftM MaybeMonad + (Some 1) #f)
#f
```
:::

#### mapM for-eachM

```scheme def
(def (for-eachM (m : Monad) (f : :procedure) (lst : List)))
(def (mapM (m : Monad) (f : :procedure) (lst : List)))
```

`f` returns a monadic value for each element. The value of `mapM` is a list of their values, and that of
`for-eachM` is void.

::: tip Examples:
```scheme
> (mapM writer (lambda (x) (cons (* x x) [x])) [1 2 3])
((1 4 9) 1 2 3)
```
:::

#### modifyM

```scheme def
(def (modifyM (m : MonadState) (f : :procedure)))
```

Replaces the state by `f` of it. The value is void.

::: tip Examples:
```scheme
> (cdr ((modifyM state 1+) 41))
42
> (car ((getsM state 1+) 41))
42
```
:::

#### repeatM

```scheme def
(def (repeatM (m : Monad) (n : :fixnum) ma))
```

Runs `ma` `n` times. The value is a list.

::: tip Examples:
```scheme
> (repeatM [] 2 [0 1])
((0 0) (0 1) (1 0) (1 1))
```
:::

#### sequenceM

```scheme def
(def (sequenceM (m : Monad) (mas : List)))
```

A list of the values of `mas`.

::: tip Examples:
```scheme
> (sequenceM [] [[1 2] [3]])
((1 3) (2 3))
> (sequenceM MaybeMonad [(Some 1) #f])
#f
```
:::

#### sumM

```scheme def
(def (sumM (m : MonadZeroPlus) (mas : List)))
```

The `plus` of all of `mas`, or `zero` when there are none.

::: tip Examples:
```scheme
> (sumM [] [[1] [] [2 3]])
(1 2 3)
```
:::

#### zipWithM

```scheme def
(def (zipWithM (m : Monad) (f : :procedure) (as : List) (bs : List)))
```

Like `mapM` for two lists. It stops at the end of the shorter one.

::: tip Examples:
```scheme
> (zipWithM [] list [1 2] [3 4])
((1 2) (1 4) (3 2) (3 4))
```
:::
