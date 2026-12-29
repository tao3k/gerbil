# Object caches

## Overview

Reuse objects that are expensive to initialize. An object cache keeps
a bounded number of idle objects. For a key-value lookup cache with
automatic eviction see [`:std/struct/lru`](struct/lru.md).

A parser can borrow a scratch buffer for a single parse and return it for the
next call. Keep the parsed result independent of that buffer so a later
borrower can overwrite it.

```scheme
(import :std/cache)
```

### A pool of scratch buffers

```scheme
(import :std/sync/spinlock)
(def buffers
  (ObjectCache 'scratch (SpinLock) [] 0 16
               (lambda () (make-u8vector 64 0))
               (lambda (item) (u8vector-fill! item 0))))
(def item (object-cache-get buffers))
(u8vector-set! item 0 42)
(object-cache-put! buffers item)
(ObjectCache-size buffers)     ; => 1
(def next (object-cache-get buffers))
(u8vector-ref next 0)          ; => 0
(object-cache-put! buffers next)
(object-cache-flush! buffers)
```

Return each object once and stop using it after return. Allocation and
reset run while holding the cache spin lock. Keep these procedures short
and avoid reentering the cache.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Cache`](#cache) | Define a cache implementation. |
| [`CacheOps`](#cacheops) | Implement cache management. |
| [`GlobalCache`](#globalcache) | Identify the cache registry. |
| [`ObjectCache`](#objectcache) | Hold idle objects. |
| [`DEFAULT-OBJECT-CACHE-SIZE`](#default-object-cache-size) | Read the standard capacity. |
| [`defobject-cache`](#defobject-cache) | Define and register a typed object cache. |
| [`global-cache-flush!`](#global-cache-flush) | Flush all registered caches. |
| [`global-cache-register!`](#global-cache-register) | Register a cache. |
| [`global-cache-size`](#global-cache-size) | Count retained entries. |
| [`object-cache-flush!`](#object-cache-flush) | Drop retained objects. |
| [`object-cache-get`](#object-cache-get) | Take an idle object or allocate one. |
| [`object-cache-put!`](#object-cache-put) | Give back an object. |

## Reference

### Types and templates

#### Cache

```scheme def
(defstruct Cache
  ((name :- :symbol)
   (lock :- SpinLock)))
```

Base structure holding a symbolic name and a spin lock. A registered cache must implement `CacheOps`.

#### CacheOps

```scheme def
(interface CacheOps
  (size) => :fixnum
  (flush!) => :void)
```

Report the current size and discard retained entries when asked.

#### GlobalCache

```scheme def
(defstruct (GlobalCache Cache)
  ((caches   :- List))
  final: #t)
```

The process registry holds references to its registered caches.

#### ObjectCache

```scheme def
(defstruct (ObjectCache Cache)
  ((objects  :- List)
   (size     :- :fixnum)
   (max-size :- :fixnum)
   (new      :- :procedure)
   (reset!   :- :procedure))
  final: #t)
```

A cache with a free list, an idle count and a capacity. The constructor and reset procedure govern acquisition and return. Normally created by `defobject-cache`.

### Implemented interfaces

[`ObjectCache`](#objectcache) implements [`CacheOps`](#cacheops).
The cache registry can query its size and flush it without knowing
how to allocate or recycle its objects.

### Constants

#### DEFAULT-OBJECT-CACHE-SIZE

```scheme def
(def DEFAULT-OBJECT-CACHE-SIZE 128)
```

The standard capacity is 128 objects. Pass it as the final argument to `defobject-cache`.

### Macros

#### defobject-cache

```scheme def
(defobject-cache cache name klass new reset! max-size)
```

The intended operations are `cache.get`, `cache.put!`, `cache.size` and `cache.flush!`. The generated size procedure currently refers to an unbound `cache.size`. Use the explicit constructor above until this is fixed. The registration name is a literal symbol. The capacity limits idle objects, so acquiring from an empty cache never waits for a return.

### Procedures

#### global-cache-flush!

```scheme def
(def (global-cache-flush!)
  => :void)
```

Invoke each registered cache’s flush method. Registrations remain in place.

#### global-cache-register!

```scheme def
(def (global-cache-register! (cache : Cache))
  => :void)
```

Add the cache to the process registry. Register each cache only once. The registry retains the cache.

#### global-cache-size

```scheme def
(def (global-cache-size)
  => :fixnum)
```

Sum the sizes reported by all registered caches. The unit is entries.

#### object-cache-flush!

```scheme def
(def (object-cache-flush! (cache : ObjectCache))
  => :void)
```

Clear the idle list and count. Outstanding borrowers keep their objects.

#### object-cache-get

```scheme def
(def (object-cache-get (cache : ObjectCache)))
```

Remove the most recently returned object or call the zero-argument constructor on a miss.

#### object-cache-put!

```scheme def
(def (object-cache-put! (cache : ObjectCache) o)
  => :void)
```

Reset and retain the object if the cache has room. A full cache discards it without invoking the reset procedure.
