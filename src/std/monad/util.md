# Monadic combinators

These combinators express mapping, folding and sequencing in terms of the
operations provided by a monad.

If each step in a list traversal can fail, the monadic mapping operation lets
that failure govern the rest of the traversal. The element procedure only
needs to describe one step.

```scheme
(import :std/monad/util)
```

## Exports

| Binding | Description |
| --- | --- |
| [`apM`](#apm) | Apply a wrapped procedure. |
| [`asksM`](#asksm) | Read part of the environment. |
| [`filterM`](#filterm) | Filter with effects. |
| [`foldM`](#foldm) | Fold with effects. |
| [`for-eachM`](#for-eachm) | Map or iterate with effects. |
| [`getsM`](#getsm) | Read part of the state. |
| [`guardM`](#guardm) | Fail when a guard is false. |
| [`joinM`](#joinm) | Flatten one layer. |
| [`liftM`](#liftm) | Lift a procedure. |
| [`mapM`](#mapm) | Map or iterate with effects. |
| [`modifyM`](#modifym) | Update the state. |
| [`repeatM`](#repeatm) | Repeat an action. |
| [`sequenceM`](#sequencem) | Sequence a list of actions. |
| [`sumM`](#summ) | Combine alternatives. |
| [`zipWithM`](#zipwithm) | Combine two lists. |
| [`unlessM`](#unlessm) | Run a conditional action. |
| [`whenM`](#whenm) | Run a conditional action. |

See also [Monads](../monad.md).

## Reference

### Constants

#### apM

```scheme def
(def (apM (m : Monad) mf . mas))
```

See [`apM`](../monad.md#apm) in the Monads reference.

#### asksM

```scheme def
(def (asksM (m : MonadReader) (f : :procedure)))
```

See [`asksM`](../monad.md#asksm) in the Monads reference.

#### filterM

```scheme def
(def (filterM (m : Monad) (pred : :procedure) (lst : List)))
```

See [`filterM`](../monad.md#filterm) in the Monads reference.

#### foldM

```scheme def
(def (foldM (m : Monad) (f : :procedure) init (lst : List)))
```

See [`foldM`](../monad.md#foldm) in the Monads reference.

#### for-eachM

```scheme def
(def (for-eachM (m : Monad) (f : :procedure) (lst : List)))
```

See [`for-eachM`](../monad.md#mapm-for-eachm) in the Monads reference.

#### getsM

```scheme def
(def (getsM (m : MonadState) (f : :procedure)))
```

See [`getsM`](../monad.md#getsm) in the Monads reference.

#### guardM

```scheme def
(def (guardM (m : MonadZero) test))
```

See [`guardM`](../monad.md#guardm) in the Monads reference.

#### joinM

```scheme def
(def (joinM (m : Monad) mma))
```

See [`joinM`](../monad.md#joinm) in the Monads reference.

#### liftM

```scheme def
(def (liftM (m : Monad) (f : :procedure) . mas))
```

See [`liftM`](../monad.md#liftm) in the Monads reference.

#### mapM

```scheme def
(def (mapM (m : Monad) (f : :procedure) (lst : List)))
```

See [`mapM`](../monad.md#mapm-for-eachm) in the Monads reference.

#### modifyM

```scheme def
(def (modifyM (m : MonadState) (f : :procedure)))
```

See [`modifyM`](../monad.md#modifym) in the Monads reference.

#### repeatM

```scheme def
(def (repeatM (m : Monad) (n : :fixnum) ma))
```

See [`repeatM`](../monad.md#repeatm) in the Monads reference.

#### sequenceM

```scheme def
(def (sequenceM (m : Monad) (mas : List)))
```

See [`sequenceM`](../monad.md#sequencem) in the Monads reference.

#### sumM

```scheme def
(def (sumM (m : MonadZeroPlus) (mas : List)))
```

See [`sumM`](../monad.md#summ) in the Monads reference.

#### zipWithM

```scheme def
(def (zipWithM (m : Monad) (f : :procedure) (as : List) (bs : List)))
```

See [`zipWithM`](../monad.md#zipwithm) in the Monads reference.

### Macros

#### unlessM

```scheme def
(unlessM m test body ...)
```

See [`unlessM`](../monad.md#whenm-unlessm) in the Monads reference.

#### whenM

```scheme def
(whenM m test body ...)
```

See [`whenM`](../monad.md#whenm-unlessm) in the Monads reference.
