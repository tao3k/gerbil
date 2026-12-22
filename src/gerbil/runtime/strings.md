# Strings

Use these procedures to search, split and join strings or convert text to
and from byte vectors. String indices count characters. The number of
bytes depends on the encoding.

For example, a search in `"λx"` finds `x` at index 1. Its UTF-8 bytes start at
offset 2. Keep the character index for string operations and convert the
prefix length when working with encoded data.

## Character encodings

```scheme def
(def (bytes->string (bstr : :u8vector)
                       (enc  : :symbol := 'UTF-8))
  => :string)
(def (string->bytes (str : :string)
                       (enc : :symbol := 'UTF-8))
  => :u8vector)
(def (substring->bytes (str : :string)
                       (start :~ fx>=0? :- :fixnum)
                       (end :~ fx>=0? :- :fixnum)
                       (enc 'UTF-8))
  => :u8vector)
```

`bytes->string` decodes a byte vector. `string->bytes` encodes the whole
string, and `substring->bytes` encodes the characters from `start` up to
but excluding `end`. Indices count characters. The resulting byte vector
can have a different length. UTF-8 uses `utf8->string` and `string->utf8`
directly. Other encodings use Gambit's `char-encoding:` port setting.

```scheme
(substring->bytes "aλb" 1 2)         ; #u8(206 187)
(bytes->string #u8(206 187))         ; "λ"
```

## Tests and searches

```scheme def
(def (string-empty? (str : :string))
  => :boolean)
(def (string-prefix? (prefix : :string) (str : :string)) => :boolean)
(def (string-index (str : :string)
                   (criterion :~ (? (or char? procedure?)) :- (U :char (Fn (:char) :t)))
                   (start :~ fx>=0? :- :fixnum := 0)
                   (end :~ (maybe (in-range-inclusive? #f (string-length str)))
                        :- (Maybe :fixnum) := #f))
  => (:- (Maybe :fixnum)))
(def (string-rindex (str : :string)
                    (criterion :~ (? (or char? procedure?)) :- (U :char (Fn (:char) :t)))
                    (start :~ (in-range? #f (string-length str))
                           :- :fixnum := (:- (- (string-length str) 1) :fixnum))
                    (end :~ fx>=0? :- :fixnum := 0))
  => (:- (Maybe :fixnum)))
```

`string-empty?` tests for length zero. `string-prefix?` tests whether
`str` begins with `prefix`. The searches accept either a character or a
predicate on characters and return an index in the original string or
`#f` if no character matches.

- `string-index` searches forward from `start`, excluding `end`.
  A false end means the length of the string.
- `string-rindex` searches backward from `start` **including** `end`.
  The default search includes index zero.

```scheme
(string-index "a/b/c" #\/ 2)         ; 3
(string-index "a/b/c" #\/ 2 3)       ; #f
(string-rindex "a/b/c" #\/ 3 3)      ; 3
(string-index "v19" char-numeric?)   ; 1
```

## Splitting and joining

```scheme def
(def (string-split (str : :string) (char : :char))
  => (:- (List :string)))
(def (string-join (strs :^ (List :string))
                  (join : (U :char :string)))
  => :string)
```

`string-split` cuts at occurrences of a single character. `string-join`
places its separator between successive strings. It accepts a string of
any length as well as a single character.

```scheme
(string-join (string-split "gerbil/core" #\/) " :: ") ; "gerbil :: core"
```

## Building strings

```scheme def
(def* as-string
  ((x)
   => :string)
  (args
   => :string))
(def (display-as-string x (port :~ output-port? :- :port))
  => :void)
(def (string-template . parts)
  => :string)
```

`as-string` concatenates name components. `display-as-string` writes
components to a port, descending into pairs and vectors. Strings,
characters, symbols, keywords and numbers contribute text. Booleans,
the empty list, void and EOF contribute nothing.

`string-template` uses the display representation of each part, including
booleans. It implements ordinary [string templates](../core/data.md#template).

```scheme
(as-string 'job "-" 12 #f)           ; "job-12"
(string-template "active=" #f)       ; "active=#f"
```
