## Comparing objects

### eq? eqv? equal?

```scheme def
(eq? obj1 obj2)
(eqv? obj1 obj2)
(equal? obj1 obj2)
```

`eq?` tells whether both are the same object. `eqv?` is also true for numbers of the same value and exactness.
`equal?` also compares what is in pairs, vectors, strings, boxes and the like. Compare numbers with `eqv?` or `=`, and not `eq?`.

```scheme
> (eq? 'a 'a)
#t
> (eqv? 1.5 1.5)
#t
> (eqv? 1 1.)
#f
> (equal? '(1 "two") (list 1 "two"))
#t
```

## Booleans and symbols

### not boolean? boolean=?

```scheme def
(not obj)
(boolean? obj)
(boolean=? boolean1 boolean2 ...)
```

Only `#f` is false: `not` returns `#t` for it, and `#f` for all other objects. `boolean?` tells whether *obj* is `#t` or
`#f`, and `boolean=?` whether its arguments are the same boolean.

```scheme
> (not '())
#f
> (boolean? #f)
#t
```

### symbol? symbol->string string->symbol symbol=?

```scheme def
(symbol? obj)
(symbol->string symbol)
(string->symbol string)
(symbol=? symbol1 symbol2 ...)
```

`symbol->string` returns the name of a symbol, which must not be changed, and `string->symbol` the symbol of that name.
`symbol=?` tells whether its arguments are the same symbol.

```scheme
> (symbol->string 'gerbil)
"gerbil"
> (string->symbol "Hello world")
|Hello world|
```

## Procedures

### procedure? apply

```scheme def
(procedure? obj)
(apply proc obj ... list)
```

`procedure?` tells whether *obj* is a procedure. `apply` calls *proc* with the objects and then the elements of *list* as
its arguments.

```scheme
> (procedure? car)
#t
> (apply + 1 2 '(3 4))
10
```

### values call-with-values

```scheme def
(values obj ...)
(call-with-values producer consumer)
```

`values` returns all of its arguments, as multiple values. `call-with-values` calls *producer* without arguments, and then
*consumer* with the values that it returned.

```scheme
> (call-with-values (lambda () (values 1 2)) +)
3
```

### dynamic-wind

```scheme def
(dynamic-wind before thunk after)
```

Calls the three procedures in this order, without arguments, and returns the values of *thunk*. It calls *after* also when
control leaves *thunk* in another way, through a continuation or an exception that is caught outside, and *before* when it
comes back in.

```scheme
> (let (trace '())
    (dynamic-wind
      (lambda () (set! trace (cons 'in trace)))
      (lambda () (set! trace (cons 'body trace)))
      (lambda () (set! trace (cons 'out trace))))
    (reverse trace))
(in body out)
```

## Promises

### force promise? touch

```scheme def
(force obj)
(promise? obj)
(touch obj)
```

A promise is what `delay` returns. `force` returns its value, which it computes at the first call only; other objects it
returns as they are. `touch` does what `force` does for a promise. The `make-promise` of Gerbil isn't that of R7RS, as it
takes a procedure: it is in [Control Flow](/reference/gerbil/runtime/control-flow.md).

```scheme
> (force (delay (+ 1 2)))
3
> (force 5)
5
```

<!-- manual -->

## Environments and features

### interaction-environment scheme-report-environment null-environment

```scheme def
(interaction-environment)
(scheme-report-environment version)
(null-environment version)
```

The environments of standard Scheme for `eval`; *version* is 5. They are here for compatibility.

### features

```scheme def
(features)
```

Returns the features that `cond-expand` of the host knows, as a list.

```scheme
> (and (memq 'gambit (features)) #t)
#t
```

## Foreign objects

A foreign object holds a pointer of C. The [FFI](/guide/ffi.md) makes them.

### foreign? foreign-tags foreign-address

```scheme def
(foreign? obj)
(foreign-tags foreign)
(foreign-address foreign)
```

`foreign?` tells whether *obj* is a foreign object. `foreign-tags` returns the list of the symbols that name its C type, or
`#f`, and `foreign-address` its pointer as an integer.

```scheme
> (foreign? 1)
#f
```

### foreign-release! foreign-released?

```scheme def
(foreign-release! foreign)
(foreign-released? foreign)
```

`foreign-release!` calls the release function of the object now, which the garbage collector would do otherwise. The object
can't be passed to C any more. `foreign-released?` tells whether that has happened.
