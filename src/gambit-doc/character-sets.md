# Character Sets

<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->

Sets of characters, as in SRFI 14.

These primitives are available in the Gerbil prelude. See the [Gambit reference](../gambit.md) for related topics.

## Making character sets

### char-set char-set-copy

```scheme def
(char-set char ...)
(char-set-copy char-set)
```

`char-set` returns a set of its arguments, and `char-set-copy` a copy of a set.

```scheme
> (char-set->list (char-set #\b #\a #\b))
(#\a #\b)
```

### ->char-set list->char-set string->char-set

```scheme def
(->char-set obj)
(list->char-set list [base])
(string->char-set string [base])
```

These return the set of the characters in a list or in a string, and of those in the set *base* if it is given.
`->char-set` takes a string, a character or a set.

```scheme
> (char-set-size (string->char-set "hello"))
4
```

### ucs-range->char-set

```scheme def
(ucs-range->char-set lower upper [error? [base]])
```

Returns the set of the characters whose code points are from *lower*, inclusive, to *upper*, exclusive, and of those in
the set *base* if it is given.

```scheme
> (char-set->string (ucs-range->char-set 65 70))
"ABCDE"
```

### char-set-filter

```scheme def
(char-set-filter pred char-set [base])
```

Returns the set of the characters for which *pred* is true, and of those in the set *base* if it is given.

```scheme
> (char-set->string (char-set-filter char-numeric? (char-set #\a #\1)))
"1"
```

### char-set-unfold

```scheme def
(char-set-unfold stop? mapper successor seed [base])
```

Makes a set from states, of which the first is *seed*: until (*stop?* *state*) is true, it adds the character
(*mapper* *state*) and goes on with (*successor* *state*).

```scheme
> (char-set->list (char-set-unfold null? car cdr '(#\x #\y)))
(#\x #\y)
```

### char-set:punctuation

```scheme def
char-set:punctuation
```

The set of the punctuation characters. It is a variable and not a procedure.

```scheme
> (char-set-contains? char-set:punctuation #\!)
#t
```

## Tests

### char-set? char-set-contains?

```scheme def
(char-set? obj)
(char-set-contains? char-set char)
```

`char-set?` tells whether *obj* is a character set, and `char-set-contains?` whether *char* is in the set.

```scheme
> (char-set-contains? (char-set #\a) #\b)
#f
```

### char-set= char-set<=

```scheme def
(char-set= char-set ...)
(char-set<= char-set ...)
```

Whether all of the sets are equal, and whether each is a subset of the next one.

```scheme
> (char-set<= (char-set #\a) (char-set #\a #\b))
#t
```

### char-set-every char-set-any

```scheme def
(char-set-every pred char-set)
(char-set-any pred char-set)
```

Whether *pred* is true for all of the characters of the set, or for some.

```scheme
> (char-set-every char-numeric? (char-set #\1 #\2))
#t
```

## The characters of a set

### char-set-size char-set-count

```scheme def
(char-set-size char-set)
(char-set-count pred char-set)
```

The number of characters in the set, and the number of those for which *pred* is true.

```scheme
> (char-set-count char-numeric? (char-set #\a #\1 #\2))
2
```

### char-set->list char-set->string

```scheme def
(char-set->list char-set)
(char-set->string char-set)
```

The characters of the set, as a list or a string.

### char-set-fold char-set-for-each char-set-map

```scheme def
(char-set-fold proc base char-set)
(char-set-for-each proc char-set)
(char-set-map proc char-set)
```

`char-set-fold` calls *proc* with each character and the result so far, which is *base* at first. `char-set-for-each` calls
*proc* with each character, for its effects. `char-set-map` returns the set of the characters that *proc* returns.

```scheme
> (char-set->string (char-set-map char-upcase (char-set #\a #\b)))
"AB"
```

### char-set-cursor char-set-ref char-set-cursor-next end-of-char-set?

```scheme def
(char-set-cursor char-set)
(char-set-ref char-set cursor)
(char-set-cursor-next char-set cursor)
(end-of-char-set? cursor)
```

A cursor is a place in a set. `char-set-cursor` returns one for the first character, `char-set-ref` returns the character
at a cursor, and `char-set-cursor-next` a cursor for the next one. `end-of-char-set?` tells whether there are no more. The
characters come in no particular order.

```scheme
> (let (set (char-set #\a)) (char-set-ref set (char-set-cursor set)))
#\a
```

### char-set-hash

```scheme def
(char-set-hash char-set [bound])
```

Returns a hash of the set, a nonnegative exact integer. Equal sets have the same one. If *bound* is given and isn't 0,
the hash is less than it.

## Set operations

### char-set-adjoin char-set-delete

```scheme def
(char-set-adjoin char-set char ...)
(char-set-delete char-set char ...)
```

These return the set with the characters added or removed.

```scheme
> (char-set->string (char-set-adjoin (char-set #\a) #\b))
"ab"
```

### char-set-union char-set-intersection char-set-difference char-set-xor char-set-complement

```scheme def
(char-set-union char-set ...)
(char-set-intersection char-set ...)
(char-set-difference char-set1 char-set2 ...)
(char-set-xor char-set ...)
(char-set-complement char-set)
```

The characters that are in any of the sets, in all of them, in the first one but in none of the others, or in an odd
number of them. `char-set-complement` returns the set of all characters that aren't in the set.

```scheme
> (char-set->string (char-set-intersection (char-set #\a #\b) (char-set #\b #\c)))
"b"
```

### char-set-diff+intersection

```scheme def
(char-set-diff+intersection char-set1 char-set2 ...)
```

Returns two values: the characters of the first set that are in none of the others, and those that are in one of them.

```scheme
> (call-with-values (lambda () (char-set-diff+intersection (char-set #\a #\b) (char-set #\b)))
    (lambda (a b) (list (char-set->list a) (char-set->list b))))
((#\a) (#\b))
```

## Operations that may change their argument

```scheme def
(list->char-set! list base)
(string->char-set! string base)
(ucs-range->char-set! lower upper error? base)
(char-set-filter! pred char-set base)
(char-set-unfold! stop? mapper successor seed base)
(char-set-adjoin! char-set char ...)
(char-set-delete! char-set char ...)
(char-set-complement! char-set)
(char-set-union! char-set1 char-set2 ...)
(char-set-intersection! char-set1 char-set2 ...)
(char-set-difference! char-set1 char-set2 ...)
(char-set-xor! char-set1 char-set2 ...)
(char-set-diff+intersection! char-set1 char-set2 ...)
```

The same as those without the `!`, but they may change the set that they start with: *base*, or the first one, and for
`char-set-diff+intersection!` the second one too. Use the result, and not these sets afterwards.
