# Pairs and Lists

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in doc/gambit, and run that again. -->

Pairs and lists, from standard Scheme and SRFI 1. The procedures that Gerbil adds are in [Lists](/reference/gerbil/runtime/lists.md), and more are in [`:std/list`](/reference/std/list/README.md).

These are primitives of the host, [Gambit](https://gambitscheme.org), which every Gerbil module has without an import.

## Pairs

### cons car cdr set-car! set-cdr!

```scheme def
(cons obj1 obj2)
(car pair)
(cdr pair)
(set-car! pair obj)
(set-cdr! pair obj)
```

`cons` returns a new pair. `car` and `cdr` return its first and its second part, and `set-car!` and `set-cdr!` change
them. A list is a pair whose `cdr` is a list, or the empty list `()`. `car` and `cdr` raise an exception for the empty list.

```scheme
> (cons 1 '(2 3))
(1 2 3)
> (cons 1 2)
(1 . 2)
> (cdr '(1 2 3))
(2 3)
```

### caar cadr cdar cddr …

```scheme def
(caar pair)
(cadr pair)
(cdar pair)
(cddr pair)
(caaar pair)
(caadr pair)
(cadar pair)
(caddr pair)
(cdaar pair)
(cdadr pair)
(cddar pair)
(cdddr pair)
(caaaar pair)
(caaadr pair)
(caadar pair)
(caaddr pair)
(cadaar pair)
(cadadr pair)
(caddar pair)
(cadddr pair)
(cdaaar pair)
(cdaadr pair)
(cdadar pair)
(cdaddr pair)
(cddaar pair)
(cddadr pair)
(cdddar pair)
(cddddr pair)
```

Compositions of `car` and `cdr`, up to four of them. Each `a` or `d` in the name is a `car` or a `cdr`, the last one
first: `(cadr x)` is `(car (cdr x))`.

```scheme
> (cadr '(1 2 3))
2
> (cddr '(1 2 3))
(3)
```

### xcons car+cdr

```scheme def
(xcons d a)
(car+cdr pair)
```

`xcons` is `cons` with its arguments exchanged. `car+cdr` returns two values, the `car` and the `cdr`.

```scheme
> (xcons '(2) 1)
(1 2)
```

## Tests

### pair? null? list?

```scheme def
(pair? obj)
(null? obj)
(list? obj)
```

`null?` tells whether *obj* is the empty list. `list?` tells whether it is a list, which ends with the empty list; it
goes through all of it.

```scheme
> (map list? '((1 2) () (1 . 2)))
(#t #t #f)
```

### proper-list? circular-list? dotted-list? null-list? not-pair?

```scheme def
(proper-list? obj)
(circular-list? obj)
(dotted-list? obj)
(null-list? list)
(not-pair? obj)
```

Every object is one of the first three: a list that ends with the empty list, one that never ends, or one that ends with
something else. An object that isn't a list at all is a dotted list of no elements. `null-list?` is `null?` for a proper
or a circular list, and `not-pair?` is the opposite of `pair?`.

```scheme
> (dotted-list? '(1 2 . 3))
#t
> (circular-list? (circular-list 1 2))
#t
```

## Making lists

### list cons* make-list list-tabulate iota circular-list

```scheme def
(list obj ...)
(cons* obj ... tail)
(make-list n [fill])
(list-tabulate n proc)
(iota count [start [step]])
(circular-list obj1 obj2 ...)
```

`list` returns a new list of its arguments. `cons*` does so too, but its last argument is the rest of the list. `make-list`
returns a list of *n* elements, all of them *fill*. `list-tabulate` calls *proc* with each index from 0 to *n* - 1, and
returns a list of the results. `iota` returns *count* numbers, from *start*, which defaults to 0, in steps of *step*,
which defaults to 1. `circular-list` returns a list that starts again after its last element, without end.

```scheme
> (cons* 1 2 '(3 4))
(1 2 3 4)
> (list-tabulate 4 square)
(0 1 4 9)
> (iota 3 10 5)
(10 15 20)
```

### list-copy

```scheme def
(list-copy list)
```

Returns a new list of the same elements. The elements themselves aren't copied.

```scheme
> (list-copy '(1 2 3))
(1 2 3)
```

## Parts of a list

### length length+

```scheme def
(length list)
(length+ list)
```

The number of elements. For a circular list, `length` raises an exception and `length+` returns `#f`.

```scheme
> (length '(a b c))
3
> (length+ (circular-list 1 2))
#f
```

### list-ref list-tail list-set list-set!

```scheme def
(list-ref list k)
(list-tail list k)
(list-set list k obj)
(list-set! list k obj)
```

`list-ref` returns the element at the index *k*, and `list-tail` the list without its first *k* elements. `list-set`
returns a list with another element at the index *k*, and `list-set!` changes the list itself. All of them go through
the list up to *k*.

```scheme
> (list-ref '(a b c) 1)
b
> (list-tail '(a b c) 1)
(b c)
> (list-set '(a b c) 1 'x)
(a x c)
```

### first second third fourth fifth sixth seventh eighth ninth tenth

```scheme def
(first list)
(second list)
(third list)
(fourth list)
(fifth list)
(sixth list)
(seventh list)
(eighth list)
(ninth list)
(tenth list)
```

The element at that place. They raise an exception if the list is too short.

```scheme
> (third '(a b c d))
c
```

### last last-pair

```scheme def
(last list)
(last-pair list)
```

`last` returns the last element of the list, which must not be empty, and `last-pair` the pair that holds it.

```scheme
> (last '(1 2 3))
3
> (last-pair '(1 2 3))
(3)
```

### take drop take-right drop-right split-at

```scheme def
(take list i)
(drop list i)
(take-right list i)
(drop-right list i)
(split-at list i)
```

`take` returns the first *i* elements and `drop` the rest. `take-right` returns the last *i* elements and `drop-right`
those before them. `split-at` returns two values: what `take` and `drop` do. They raise an exception if the list has
less than *i* elements.

```scheme
> (take '(1 2 3 4) 1)
(1)
> (take-right '(1 2 3 4) 1)
(4)
> (call-with-values (lambda () (split-at '(1 2 3 4) 1)) list)
((1) (2 3 4))
```

### take! drop-right! split-at!

```scheme def
(take! list i)
(drop-right! list i)
(split-at! list i)
```

The same as those without the `!`, but they may reuse the pairs of *list*. Use the result, and not *list* afterwards.

## Joining and reversing

### append append! concatenate concatenate!

```scheme def
(append list ...)
(append! list ...)
(concatenate list-of-lists [separator])
(concatenate! list-of-lists)
```

`append` returns the elements of all of the lists, one list after the other. The last argument isn't copied, and it can
be any object. `append!` may change its arguments to make the result. `concatenate` appends the lists in a list, with
the elements of the list *separator* between them if it is given.

```scheme
> (append '(1 2) '(3) '(4 5))
(1 2 3 4 5)
> (concatenate '((1) (2 3)))
(1 2 3)
> (concatenate '((1) (2) (3)) '(0))
(1 0 2 0 3)
```

### reverse reverse! append-reverse append-reverse!

```scheme def
(reverse list)
(reverse! list)
(append-reverse list tail)
(append-reverse! list tail)
```

`reverse` returns the elements in the opposite order. `append-reverse` does so in front of *tail*, as
`(append (reverse list) tail)` would, but in one step. Those with a `!` reuse the pairs of *list*.

```scheme
> (reverse '(1 2 3))
(3 2 1)
> (append-reverse '(2 1) '(3 4))
(1 2 3 4)
```

## Going through lists

### map for-each

```scheme def
(map proc list1 list2 ...)
(for-each proc list1 list2 ...)
```

`map` returns a list of what *proc* returns for each element. `for-each` calls *proc* for each element from first to
last, for its effects. With more lists, *proc* takes an element of each. `map` doesn't say in which order it makes the calls.

```scheme
> (map square '(1 2 3))
(1 4 9)
> (map + '(1 2) '(10 20))
(11 22)
```

### fold fold-right

```scheme def
(fold proc base list1 list2 ...)
(fold-right proc base list1 list2 ...)
```

These combine the elements: *proc* takes an element and the result so far, which is *base* at first. `fold` starts at the
first element and `fold-right` at the last one.

```scheme
> (fold + 0 '(1 2 3))
6
> (fold cons '() '(1 2 3))
(3 2 1)
> (fold-right cons '() '(1 2 3))
(1 2 3)
```

### any every

```scheme def
(any pred list1 list2 ...)
(every pred list1 list2 ...)
```

`any` returns the first true value that *pred* returns for an element, or `#f`. `every` returns `#f` as soon as *pred*
does, and otherwise what it returns for the last element; for an empty list, `#t`.

```scheme
> (any even? '(1 2 3))
#t
> (every even? '(2 3 4))
#f
```

## Searching and removing

### member memq memv

```scheme def
(member obj list [compare])
(memq obj list)
(memv obj list)
```

These return the rest of the list from the first element equal to *obj*, or `#f`. `member` compares with `equal?` or with
*compare*, `memq` with `eq?`, and `memv` with `eqv?`.

```scheme
> (memq 'b '(a b c))
(b c)
> (member "x" '("a" "b"))
#f
```

### assoc assq assv

```scheme def
(assoc obj alist [compare])
(assq obj alist)
(assv obj alist)
```

In a list of pairs, these return the first pair whose `car` is equal to *obj*, or `#f`. `assoc` compares with `equal?` or
with *compare*, `assq` with `eq?`, and `assv` with `eqv?`.

```scheme
> (assq 'b '((a . 1) (b . 2)))
(b . 2)
```

### filter remove partition

```scheme def
(filter pred list)
(remove pred list)
(partition pred list)
```

`filter` returns the elements for which *pred* is true, and `remove` the others. `partition` returns both lists as two
values. The order stays the same.

```scheme
> (filter even? '(1 2 3 4))
(2 4)
> (remove even? '(1 2 3 4))
(1 3)
> (call-with-values (lambda () (partition even? '(1 2 3 4))) list)
((2 4) (1 3))
```

### delete remq

```scheme def
(delete obj list [compare])
(remq obj list)
```

`delete` returns the list without the elements equal to *obj*, by `equal?` or by *compare*. `remq` compares with `eq?`.

```scheme
> (delete 2 '(1 2 3 2))
(1 3)
```

### filter! remove! partition! delete!

```scheme def
(filter! pred list)
(remove! pred list)
(partition! pred list)
(delete! obj list [compare])
```

The same as those without the `!`, but they may reuse the pairs of *list*. Use the result, and not *list* afterwards.

## Comparing and sorting

### list=

```scheme def
(list= compare list ...)
```

Whether the lists have the same length, and *compare* is true for the elements at the same place in them.

```scheme
> (list= = '(1 2) '(1 2))
#t
> (list= eq? '(a b) '(a))
#f
```

### list-sort list-sort!

```scheme def
(list-sort less? list)
(list-sort! less? list)
```

These return the elements in the order of *less?*. Equal elements keep their order. `list-sort!` may reuse the pairs
of *list*.

```scheme
> (list-sort < '(3 1 2))
(1 2 3)
```
