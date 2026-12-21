## Characters

### char? char->integer integer->char

```scheme def
(char? obj)
(char->integer char)
(integer->char n)
```

`char?` tells whether *obj* is a character. The other two convert between a character and its Unicode code point.

```scheme
> (char->integer #\A)
65
> (integer->char 955)
#\λ
```

### char-alphabetic? char-numeric? char-whitespace? char-upper-case? char-lower-case?

```scheme def
(char-alphabetic? char)
(char-numeric? char)
(char-whitespace? char)
(char-upper-case? char)
(char-lower-case? char)
```

Tests of the kind of a character, by its Unicode properties.

```scheme
> (map char-alphabetic? '(#\a #\1 #\é))
(#t #f #t)
```

### char-upcase char-downcase char-foldcase

```scheme def
(char-upcase char)
(char-downcase char)
(char-foldcase char)
```

These return the character in upper case or in lower case, or folded for a comparison that ignores the case. A
character without another case is returned as it is.

```scheme
> (char-upcase #\a)
#\A
```

### digit-value

```scheme def
(digit-value char)
```

Returns the value of a decimal digit, or `#f` if *char* isn't one.

```scheme
> (digit-value #\7)
7
> (digit-value #\a)
#f
```

## Strings

A string is a sequence of characters, with indices from 0. *start* is inclusive and *end* is exclusive; they default to
the start and the end of the string. Literal strings must not be changed. Strings are compared with
[`string=?`](#extensions-to-string-procedures) and the like. More procedures are in
[Strings](/reference/gerbil/runtime/strings.md).

### string? make-string string

```scheme def
(string? obj)
(make-string k [char])
(string obj ...)
```

`string?` tells whether *obj* is a string. `make-string` returns a new string of *k* characters, all equal to *char* if
it is given. `string` returns a new string of the characters given; it takes other objects too, which it adds as
`display` shows them.

```scheme
> (make-string 3 #\-)
"---"
> (string #\a #\b)
"ab"
```

### string-length string-ref string-set!

```scheme def
(string-length string)
(string-ref string k)
(string-set! string k char)
```

`string-length` returns the number of characters, `string-ref` the character at the index *k*, and `string-set!`
changes that character.

```scheme
> (string-length "Gerbil")
6
> (string-ref "Gerbil" 0)
#\G
```

### string-append substring string-copy

```scheme def
(string-append string ...)
(substring string start end)
(string-copy string [start [end]])
```

These return new strings: the strings one after the other, or a part of a string.

```scheme
> (string-append "foo" "-" "bar")
"foo-bar"
> (substring "Gerbil" 1 3)
"er"
> (string-copy "Gerbil" 3)
"bil"
```

### string-copy! string-fill!

```scheme def
(string-copy! to at from [start [end]])
(string-fill! string char [start [end]])
```

`string-copy!` copies the characters of *from* into *to*, from the index *at*. The two can be the same string.
`string-fill!` sets the characters to *char*.

```scheme
> (let (s (make-string 5 #\.)) (string-copy! s 1 "abc") s)
".abc."
```

### string-upcase string-downcase string-foldcase

```scheme def
(string-upcase string)
(string-downcase string)
(string-foldcase string)
```

These return the string in upper case or in lower case, or folded for a comparison that ignores the case.

```scheme
> (string-upcase "Gerbil")
"GERBIL"
```

### string-map string-for-each

```scheme def
(string-map proc string1 string2 ...)
(string-for-each proc string1 string2 ...)
```

`string-map` returns a string of the characters that *proc* returns for those of the string. `string-for-each` calls
*proc* for each character in order, for its effects. With more strings, *proc* takes a character of each, and they stop
at the end of the shortest one.

```scheme
> (string-map char-upcase "abc")
"ABC"
```

### string->list list->string string->vector vector->string

```scheme def
(string->list string [start [end]])
(list->string list)
(string->vector string [start [end]])
(vector->string vector [start [end]])
```

Conversions between a string and a list or a vector of characters.

```scheme
> (string->list "abc")
(#\a #\b #\c)
> (list->string '(#\a #\b))
"ab"
```

### string->utf8 utf8->string

```scheme def
(string->utf8 string [start [end]])
(utf8->string u8vector [start [end]])
```

Conversions between a string and its UTF-8 encoding in an u8vector.

```scheme
> (string->utf8 "é")
#u8(195 169)
> (utf8->string #u8(97 98))
"ab"
```

<!-- manual -->
