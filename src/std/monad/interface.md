# Monad interfaces

The core interface supplies sequencing and return. Additional interfaces
describe capabilities such as state, failure and choice. A procedure can
request only the capabilities it uses.

A procedure expressed in terms of return and bind can leave the interpretation
of a step to its caller. The same sequence can stop on absence or explore
several alternatives, depending on the chosen monad.

```scheme
(import :std/monad/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`ErrorHandler`](#errorhandler) | Raise and handle errors. |
| [`Fail`](#fail) | Represent failure. |
| [`Monad`](#monad) | Return and bind values. |
| [`MonadCont`](#monadcont) | Capture continuations. |
| [`MonadError`](#monaderror) | Raise and handle errors. |
| [`MonadFail`](#monadfail) | Represent failure. |
| [`MonadPlus`](#monadplus) | Combine results. |
| [`MonadReader`](#monadreader) | Access a shared environment. |
| [`MonadRunnable`](#monadrunnable) | Run computations. |
| [`MonadState`](#monadstate) | Read and update state. |
| [`MonadTrans`](#monadtrans) | Lift actions from another monad. |
| [`MonadWriter`](#monadwriter) | Collect output. |
| [`MonadZero`](#monadzero) | Represent no result. |
| [`MonadZeroOrPlus`](#monadzeroorplus) | Choose an alternative. |
| [`MonadZeroPlus`](#monadzeroplus) | Combine results. |
| [`Or`](#or) | Choose an alternative. |
| [`Plus`](#plus) | Combine results. |
| [`Runnable`](#runnable) | Run computations. |
| [`State`](#state) | Read and update state. |
| [`Transformer`](#transformer) | Lift actions from another monad. |
| [`Zero`](#zero) | Represent no result. |

See also [Monads](../monad.md).

## Reference

### Types and templates

#### ErrorHandler

```scheme def
(interface ErrorHandler
  (throw (message : :string) . irritants)
  (catch exp (handler : :procedure))
  (error? thing) => :boolean)
```

See [`ErrorHandler`](../monad.md#errorhandler) in the Monads reference.

#### Fail

```scheme def
(interface Fail
  (fail . args))
```

See [`Fail`](../monad.md#fail) in the Monads reference.

#### Monad

```scheme def
(interface Monad
  (return a)
  (>>= ma (f : :procedure))
  (>> ma mb))
```

See [`Monad`](../monad.md#monad) in the Monads reference.

#### MonadCont

```scheme def
(interface (MonadCont Monad)
  (call/cc (f : :procedure)))
```

See [`MonadCont`](../monad.md#monadcont) in the Monads reference.

#### MonadError

```scheme def
(interface (MonadError Monad ErrorHandler))
```

See [`MonadError`](../monad.md#errorhandler) in the Monads reference.

#### MonadFail

```scheme def
(interface (MonadFail Monad Fail))
```

See [`MonadFail`](../monad.md#fail) in the Monads reference.

#### MonadPlus

```scheme def
(interface (MonadPlus Monad Plus))
```

See [`MonadPlus`](../monad.md#plus) in the Monads reference.

#### MonadReader

```scheme def
(interface (MonadReader Monad)
  (ask)
  (local (f : :procedure) ma))
```

See [`MonadReader`](../monad.md#monadreader) in the Monads reference.

#### MonadRunnable

```scheme def
(interface (MonadRunnable Monad Runnable))
```

See [`MonadRunnable`](../monad.md#runnable) in the Monads reference.

#### MonadState

```scheme def
(interface (MonadState Monad State)
  (state (f : :procedure)))
```

See [`MonadState`](../monad.md#state) in the Monads reference.

#### MonadTrans

```scheme def
(interface (MonadTrans Monad Transformer))
```

See [`MonadTrans`](../monad.md#transformer) in the Monads reference.

#### MonadWriter

```scheme def
(interface (MonadWriter Monad)
  (tell output)
  (listen ma)
  (censor (f : :procedure) ma))
```

See [`MonadWriter`](../monad.md#monadwriter) in the Monads reference.

#### MonadZero

```scheme def
(interface (MonadZero Monad Zero))
```

See [`MonadZero`](../monad.md#zero) in the Monads reference.

#### MonadZeroOrPlus

```scheme def
(interface (MonadZeroOrPlus Monad Or Plus Zero))
```

See [`MonadZeroOrPlus`](../monad.md#or) in the Monads reference.

#### MonadZeroPlus

```scheme def
(interface (MonadZeroPlus Monad Zero Plus))
```

See [`MonadZeroPlus`](../monad.md#plus) in the Monads reference.

#### Or

```scheme def
(interface Or
  (or a b))
```

See [`Or`](../monad.md#or) in the Monads reference.

#### Plus

```scheme def
(interface Plus
  (plus a b))
```

See [`Plus`](../monad.md#plus) in the Monads reference.

#### Runnable

```scheme def
(interface Runnable
  (run . args))
```

See [`Runnable`](../monad.md#runnable) in the Monads reference.

#### State

```scheme def
(interface (State Runnable)
  (get)
  (put! s))
```

See [`State`](../monad.md#state) in the Monads reference.

#### Transformer

```scheme def
(interface Transformer
  (lift c))
```

See [`Transformer`](../monad.md#transformer) in the Monads reference.

#### Zero

```scheme def
(interface Zero
  (zero))
```

See [`Zero`](../monad.md#zero) in the Monads reference.
