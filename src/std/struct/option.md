# Optional values

```scheme
(import :std/struct/option)
```

An option is either `#f` (absent) or a member of `SomeOf` (present).
The usual constructor, `Some`, accepts any payload, including `#f`.
Declare a concrete instance to give the payload a type.

```scheme
(definstance Count (SomeOf :fixnum))
(def n (Count 4))
(Count? (option-map 1+ n))  ;; => #t
(option-ref n)              ;; => 4
```

## Some and make-Some

```scheme
(Some value) => Some
(make-Some value) => Some
```

Construct a transparent, final struct containing `value`. Use `Some` in
a match pattern to bind the payload, or pass `make-Some` as a procedure.

```scheme
(match (Some #f) ((Some x) (list x))) ;; => (#f)
```

## Some::t

```scheme
Some::t
```

The type descriptor for instances of `Some`.

```scheme
(eq? (class-of (Some 42)) Some::t) ;; => #t
```

## Some?

```scheme
(Some? obj) => :boolean
```

Returns true when `obj` is an instance of `Some`.

```scheme
(Some? (Some #f)) ;; => #t
(Some? #f)        ;; => #f
```

## option?

```scheme
(option? obj) => :boolean
```

Recognizes both forms of an option.

```scheme
(option? (Some #f)) ;; => #t
(option? #f)        ;; => #t
(option? [#f])      ;; => #f
```

## value->option

```scheme
(value->option value (absent #f)) => (Maybe Some)
(:> Count (value->option value absent)) => (Maybe Count)
```

Returns `#f` when `value` and `absent` are `eqv?`. A present value is
wrapped in `Some` by default. Use `:>` to select a concrete `SomeOf` instance.
Only present values must satisfy its payload contract.

```scheme
(:> Count (value->option 42))                ;; => (Count 42)
(:> Count (value->option 'missing 'missing)) ;; => #f
```

Use Gerbil’s `absent-value` sentinel when omission and explicit `#f` have
different meanings.

```scheme
(def (setting (value absent-value)) (value->option value absent-value))
(setting)    ;; => #f
(setting #f) ;; => (Some #f)
(setting 42) ;; => (Some 42)
```

## Some-value

```scheme
(Some-value (opt : Some)) => :t
```

Returns the payload of `opt`.

```scheme
(Some-value (Some [])) ;; => ()
```

## option-ref

```scheme
(option-ref (opt :? (SomeOf T))) => T
(option-ref (opt :? (SomeOf T)) (default : D)) => (U T D)
```

Returns the payload of a present option, including a false payload.
For an absent option, returns the supplied default, including `absent-value`.
Calling `option-ref` with an absent option and no default raises a `ContextError`.

```scheme
(option-ref (Some #f) 'missing) ;; => #f
(option-ref #f 'missing)        ;; => missing
```

## option-get

```scheme
(option-get (opt :? (SomeOf T))) => (Maybe T)
```

Equivalent to `(option-ref opt #f)`.

## option-ref/else

```scheme
(option-ref/else (opt :? (SomeOf T)) (fallback : (Fn () D))) => (U T D)
```

Returns the payload of a present option, including `#f`. For an absent
option, calls the zero-argument procedure `fallback` and returns its result.
Use `option-get` for a fallback of `#f`.

Suppose `cached-setting` returns an option. A cache miss (`#f`) triggers
the database lookup. A cached false setting (`(Some #f)`) returns `#f`
without querying the database.

```scheme
(def (read-setting name)
  (option-ref/else (cached-setting name)
    (lambda () (database-fetch-setting name))))
```

## option->list

```scheme
(option->list (opt :? (SomeOf T))) => (List T)
```

Returns a singleton list containing the payload of a `Some`, or the
empty list for `#f`.

```scheme
(option->list (Some #f)) ;; => (#f)
(option->list #f)        ;; => ()
```

## option-map

```scheme
(option-map f opt)
```

For a present option, calls `f` on the payload and constructs a fresh
instance of the same concrete class. Its slot contract checks the result.
For `#f`, returns `#f` without calling `f`.

```scheme
(option-map not (Some #t))            ;; => (Some #f)
(option-map 1+ (Count 4))             ;; => (Count 5)
(option-map number->string (Count 4)) ;; raises a contract violation
```

## option-bind

```scheme
(option-bind (opt :? (SomeOf T)) (f : (Fn (T) S))) => (Maybe S)
```

For `(Some x)`, calls `f` on `x` and returns its option directly. The
procedure must return a member of `SomeOf` or `#f`. Any other result raises a contract
violation. For an absent input, returns `#f` without calling `f`.

```scheme
(option-bind (Some #t) not) ;; => #f
(option-bind (Some "four") (lambda (s) (Count (string-length s)))) ;; => (Count 4)
```

## option-for-each

```scheme
(option-for-each (f : (Fn (T) :t)) (opt :? (SomeOf T))) => :void
```

For `(Some x)`, calls `f` once on `x` for effect and discards its result.
For `#f`, skips the call. Both cases return `(void)`.

```scheme
(with-output-to-string
  (lambda () (option-for-each display (Some 42)))) ;; => "42"
```

## option-map/list

```scheme
(option-map/list (f : (Fn (T) (Maybe (SomeOf R)))) (items : (List T))) => (Maybe Some)
```

Applies `f` from left to right. If every call returns a present option, returns
an ordinary `Some` containing the list of payloads in input order. Empty input
yields `(Some [])`. A callback result of `#f` stops traversal and returns `#f`.
Any other result raises a contract violation.

```scheme
(option-map/list make-Some [1 #f])              ;; => (Some (1 #f))
(option-map/list identity [(Some 1) #f])       ;; => #f
```
