# The firewall's collections

`:std/net/waf/collection` holds what a firewall rule looks at: the collections behind SecLang's
variables (`ARGS`, `REQUEST_HEADERS`, `TX`, `REQUEST_URI`…), and the lookups a rule makes in them.
They are kept as OWASP Coraza v3.8.1 keeps them, so a rule finds the same values, under the same
keys, in the same order.

This module is one of the internals of [`:std/net/waf`](../waf.md), which fills a transaction's
collections from the request it is given. Import it to fill or read collections yourself: in a body
processor that puts what it parsed into `ARGS_POST`, an operator or action, or a test that checks
what a rule would see. A transaction's collections are reached with
[`:std/net/waf/transaction`](transaction.md)'s `tx-variable` and `tx-map`.

```scheme
(import :std/net/waf/collection)
```

## Overview

```scheme
(def (show ms) (map (lambda (m) (cons (matched-key m) (matched-value m))) ms))

> (def headers (new-cmap))
> (cmap-add! headers "Host" "example.com")
> (cmap-add! headers "X-Forwarded-For" "192.0.2.1")
> (cmap-add! headers "x-forwarded-for" "192.0.2.2")
> (cmap-get headers "X-FORWARDED-FOR")
("192.0.2.1" "192.0.2.2")
> (cmap-count headers)
2
> (cmap-entries headers)
(("Host" . "example.com") ("X-Forwarded-For" . "192.0.2.1") ("x-forwarded-for" . "192.0.2.2"))
> (show (collection-find headers "REQUEST_HEADERS" "x-forwarded-for"))
(("X-Forwarded-For" . "192.0.2.1") ("x-forwarded-for" . "192.0.2.2"))
> (map matched-value (collection-all (make-names headers) "REQUEST_HEADERS_NAMES"))
("Host" "X-Forwarded-For" "x-forwarded-for")
```

A collection is one of five kinds:

| Kind | Made by | Variables | What a rule gets |
|---|---|---|---|
| a single | [`single`](#single) | `REQUEST_URI`, `QUERY_STRING`, `REMOTE_ADDR`… | its one value, always, `""` too |
| a map | [`new-cmap`](#new-cmap) | `TX`, `ARGS_GET`, `REQUEST_HEADERS`… | the values under each key |
| the names of a map | [`make-names`](#make-names) | `REQUEST_HEADERS_NAMES`… | each key, as a value |
| a concatenation | [`make-concat`](#make-concat) | `ARGS`, `ARGS_NAMES` | what each part gives, in turn |
| a size | [`make-size`](#make-size) | `ARGS_COMBINED_SIZE` | the length of every key and value of some maps |

and a sixth, [`computed`](#computed), a map made only when a rule reads it (`RULE`).

A rule reads a collection with one of three lookups, each returning a list of
[`matched`](#matched) values, the name of the variable it read, a key and a value:

- [`collection-all`](#collection-all) for a variable with no key (`ARGS`);
- [`collection-find`](#collection-find) for a key (`ARGS:id`);
- [`collection-find-rx`](#collection-find-rx) for a key given as a regular expression
  (`ARGS:/^id_/`).

[`collection-get`](#collection-get) reads values alone, as a macro (`%{tx.score}`) does.

### Values are octet strings

Every key and value is an *octet string*: a string whose characters are bytes, codes 0 to 255, as
the request held them before any decoding (and as Go's strings are). A header sent as UTF-8 is its
bytes, one character each. Nothing here checks it; a character above 255 gives results that don't
match Coraza's.

### Keys and their case

A map made by `(new-cmap)` compares keys without case: `X-Forwarded-For` and `x-forwarded-for` are
one key. Each value keeps the key it was added under, in the case it came in, and that is the key a
rule reports. Keys are lowered as Go's `strings.ToLower` lowers them ([`lowercase`](#lowercase)),
not as `string-downcase` does.

A map made by `(new-cmap #t)` compares keys as they are. The engine makes none: Coraza keeps
`ARGS`'s keys' case only when it is built to (its `case_sensitive_args_keys` tag), and v3.8.1 isn't
by default.

A key may hold any number of values, in the order they were added. [`cmap-entries`](#cmap-entries)
and the lookups give the keys in the order each was first added, then each key's values in their
order.

### The names of a map

A map's names give each key as its own value, once per value under it, in the case it came in.
[`collection-find`](#collection-find) on the names looks for the key as it is given, without lowering
it, so it finds only a key given in lower case, as in Coraza:

```scheme
> (def names (make-names headers))
> (show (collection-find names "REQUEST_HEADERS_NAMES" "Host"))
()
> (map matched-value (collection-find names "REQUEST_HEADERS_NAMES" "host"))
("Host")
```

### What is shared

The list that [`collection-all`](#collection-all) returns for a map is made once per variable name
and kept until the map changes: every rule that reads `ARGS` gets the same list until a value is
added, set or removed. Don't change it. The variable name is compared with `eq?`, so pass the same
string each time (a transaction's engine uses the strings of
[`variable-names`](transaction.md#variable-names)); a new string each time makes and keeps a new
list each time.

## Exports

| Binding | Description |
| --- | --- |
| [`cmap`](#cmap) | A map of keys to values; `cmap?`. |
| [`cmap-add!`](#cmap-add) | Add a value under a key. |
| [`cmap-add-lowered!`](#cmap-add-lowered) | Add a value under a key already lowered. |
| [`cmap-count`](#cmap-count) | How many keys a map has. |
| [`cmap-entries`](#cmap-entries) | Every key and value of a map, in order. |
| [`cmap-get`](#cmap-get) | A key's values. |
| [`cmap-put1!`](#cmap-put1) | Make a value a lowered key's only one. |
| [`cmap-remove!`](#cmap-remove) | Take a key and its values out. |
| [`cmap-reset!`](#cmap-reset) | Empty a map. |
| [`cmap-set!`](#cmap-set) | Replace a key's values. |
| [`cmap-set-index!`](#cmap-set-index) | Replace one of a key's values, or add one. |
| [`collection-all`](#collection-all) | Every value of a collection. |
| [`collection-find`](#collection-find) | The values under a key. |
| [`collection-find-rx`](#collection-find-rx) | The values under the keys a pattern finds. |
| [`collection-get`](#collection-get) | The values a macro reads. |
| [`computed`](#computed) | A map made when it is read. |
| [`key-match?`](#key-match-p) | Whether a key pattern finds a key. |
| [`lowercase`](#lowercase) | Go's `strings.ToLower`, on an octet string. |
| [`make-concat`](#make-concat) | Collections read one after the other. |
| [`make-names`](#make-names) | The names of a map. |
| [`make-size`](#make-size) | The combined size of maps. |
| [`matched`](#matched) | One value a rule looks at. |
| [`new-cmap`](#new-cmap) | A new, empty map. |
| [`single`](#single) | A collection of one value. |

## Reference

### Types and templates

#### cmap

```scheme def
(defstruct cmap
  ((table           :- :t)
   (order           :- :list)
   (case-sensitive? :- :boolean)
   (values          :- :list)
   (names           :- :list))
  final: #t)
```

A map: keys to values, any number per key (see [Keys and their case](#keys-and-their-case)). Make
one with [`new-cmap`](#new-cmap), and read and change it with the `cmap-` procedures below. Only
the type and `cmap?` are exported, not its fields.

#### computed

```scheme def
(defstruct computed ((proc :- :t)) final: #t)
```

A map made each time it is read: `proc` is called with no arguments and returns a
[`cmap`](#cmap), or is `#f` for an empty one. A transaction's `RULE` is one, made from the rule
being evaluated: few rules read it, and every rule would otherwise have to fill it.
`computed-proc-set!` sets the procedure.

```scheme
> (show (collection-all (computed (lambda () headers)) "RULE"))
(("Host" . "example.com") ("X-Forwarded-For" . "192.0.2.1") ("x-forwarded-for" . "192.0.2.2"))
> (show (collection-all (computed #f) "RULE"))
()
```

#### make-concat

```scheme def
(defstruct concat ((parts :- :list)) final: #t)
```

Collections read one after another, under one variable name: `ARGS` is `ARGS_GET`, `ARGS_POST` and
`ARGS_PATH`, and `ARGS_NAMES` their names. Only the constructor `make-concat` is exported; it takes
the list of parts, maps or names. To change a concatenation, change its parts.

```scheme
(def get (new-cmap))
(def post (new-cmap))
(cmap-add! get "id" "12")
(cmap-add! post "name" "drew")

> (show (collection-all (make-concat [get post]) "ARGS"))
(("id" . "12") ("name" . "drew"))
> (map matched-value (collection-all (make-concat [(make-names get) (make-names post)]) "ARGS_NAMES"))
("id" "name")
```

#### make-names

```scheme def
(defstruct names ((cmap :- cmap)) final: #t)
```

The names of a map: `REQUEST_HEADERS_NAMES` for `REQUEST_HEADERS` (see
[The names of a map](#the-names-of-a-map)). Only the constructor `make-names` is exported; it
takes the map. The names follow the map as it changes.

#### make-size

```scheme def
(defstruct size ((cmaps :- :list)) final: #t)
```

The size of some maps: the lengths of every key and every value in them, added up, as one value, a
decimal string. `ARGS_COMBINED_SIZE` is the size of `ARGS_GET` and `ARGS_POST`. Only the
constructor `make-size` is exported; it takes the list of maps.

```scheme
> (show (collection-all (make-size [get post]) "ARGS_COMBINED_SIZE"))
(("" . "12"))
```

`id`, `12`, `name` and `drew` are 2 + 2 + 4 + 4 bytes.

#### matched

```scheme def
(defstruct matched
  ((variable :- :string)
   (key      :- :string)
   (value    :- :string))
  final: #t)
```

One value a rule looks at, as the lookups return it:

```scheme
(matched-variable m)  ; => the variable's name, as the lookup was given it: "ARGS"
(matched-key m)       ; => the key, in the case it came in; "" for a single or a size
(matched-value m)     ; => the value, an octet string
```

`(matched variable key value)` and `make-matched` make one.

#### single

```scheme def
(defstruct single ((value :- :string)) final: #t)
```

A collection of one value: `REQUEST_URI`, `QUERY_STRING`, `REMOTE_ADDR`… `single-value` reads it
and `single-value-set!` changes it. A single always gives one match, with the key `""`, even when
its value is `""`; a key given for it finds nothing.

```scheme
> (def uri (single "/index.php"))
> (show (collection-all uri "REQUEST_URI"))
(("" . "/index.php"))
> (show (collection-all (single "") "QUERY_STRING"))
(("" . ""))
> (show (collection-find uri "REQUEST_URI" "x"))
()
```

### Procedures

#### cmap-add!

```scheme def
(def (cmap-add! (m : cmap) (key : :string) (value : :string))
  => :void)
```

Add `value` under `key`, after the key's other values. The key is lowered to compare it, unless the
map is case-sensitive, and the value keeps `key` as it is given.

#### cmap-add-lowered!

```scheme def
(def (cmap-add-lowered! (m : cmap) (k : :string) (key : :string) (value : :string))
  => :void)
```

As [`cmap-add!`](#cmap-add), with `k` the key to compare, already lowered, and `key` the one to
keep with the value. It saves lowering a key the caller has lowered already. Nothing checks `k`: a
key given here that isn't lowered can't be found by [`cmap-get`](#cmap-get) in a map that lowers
its keys.

```scheme
> (def m (new-cmap))
> (cmap-add-lowered! m "Bad" "Bad" "x")
> (cmap-get m "Bad")
()
> (cmap-entries m)
(("Bad" . "x"))
```

#### cmap-count

```scheme def
(def (cmap-count (m : cmap))
  => :fixnum)
```

Return how many keys `m` has, not how many values.

#### cmap-entries

```scheme def
(def (cmap-entries (m : cmap))
  => :list)
```

Return every value of `m` as a pair, `(key . value)`, the key in the case it came in: the keys in
the order each was first added, and each key's values in their order. The list is new; the pairs in
it are the map's own, so don't change them.

#### cmap-get

```scheme def
(def (cmap-get (m : cmap) (key : :string))
  => :list)
```

Return the values under `key`, in their order, or `()` when there are none. The key is lowered
first unless the map is case-sensitive:

```scheme
> (def files (new-cmap #t))
> (cmap-add! files "Report.PDF" "1024")
> (cmap-get files "report.pdf")
()
> (cmap-get files "Report.PDF")
("1024")
```

#### cmap-put1!

```scheme def
(def (cmap-put1! (m : cmap) (lkey : :string) (key : :string) (value : :string))
  => :void)
```

Make `value`, kept with `key`, the only value under `lkey`, a key already lowered (as
[`cmap-add-lowered!`](#cmap-add-lowered) takes it). It is Coraza's `SetIndex(key, 0, value)` on a
key with one value, without lowering the key each time.

```scheme
> (def rule (new-cmap))
> (cmap-put1! rule "id" "ID" "942100")
> (cmap-put1! rule "id" "id" "942110")
> (cmap-entries rule)
(("id" . "942110"))
```

#### cmap-remove!

```scheme def
(def (cmap-remove! (m : cmap) (key : :string))
  => :void)
```

Take `key` and all its values out of `m`. A key that isn't there is no error.

```scheme
> (begin (cmap-remove! rule "ID") (cmap-count rule))
0
```

#### cmap-reset!

```scheme def
(def (cmap-reset! (m : cmap))
  => :void)
```

Take every key out of `m`, as the engine does to `MATCHED_VARS` before each rule.

#### cmap-set!

```scheme def
(def (cmap-set! (m : cmap) (key : :string) (values : :list))
  => :void)
```

Replace the values under `key` with `values`, a list of strings, each kept with `key` as it is
given. A new key goes after the others; a key already there keeps its place.

```scheme
> (def tx (new-cmap))
> (cmap-set! tx "Score" ["5"])
> (cmap-set! tx "score" ["7" "8"])
> (cmap-get tx "SCORE")
("7" "8")
```

#### cmap-set-index!

```scheme def
(def (cmap-set-index! (m : cmap) (key : :string) (index : :fixnum) (value : :string))
  => :void)
```

Replace the value at `index`, counted from 0, among those under `key`, or add `value` after the
last when there are not that many: an index past the end leaves no gap.

```scheme
> (cmap-set-index! tx "score" 1 "9")
> (cmap-set-index! tx "score" 5 "10")
> (cmap-get tx "SCORE")
("7" "9" "10")
```

#### collection-all

```scheme def
(def (collection-all c (variable : :string))
  => (:- :list))
```

Return every value of the collection `c` as [`matched`](#matched), under the name `variable`: one
for a single or a size, every value for a map (see [Keys and their case](#keys-and-their-case)),
every key for the names of a map, and each part's in turn for a concatenation. Anything that isn't
a collection gives `()`.

For a map, the list is kept and given again until the map changes (see
[What is shared](#what-is-shared)).

#### collection-find

```scheme def
(def (collection-find c (variable : :string) (key : :string))
  => (:- :list))
```

Return the values under `key` in `c` as [`matched`](#matched), under the name `variable`, in their
order. A map lowers the key unless it is case-sensitive; the names of a map don't (see
[The names of a map](#the-names-of-a-map)); a concatenation looks in each part. A single or a size
has no keys, and gives `()`.

The empty key gives a map's every value, as [`collection-all`](#collection-all) does, and `()` for
every other kind of collection, a concatenation too.

#### collection-find-rx

```scheme def
(def (collection-find-rx c (variable : :string) re)
  => (:- :list))
```

Return the values under every key that `re` finds, as [`matched`](#matched) under the name
`variable`: the keys in their order, and each key's values in theirs. `re` is a key pattern, as
[`key-match?`](#key-match-p) takes it, and is matched against each key as the map compares it:
lowered, unless the map is case-sensitive. So write the pattern in lower case.

```scheme
(import :std/text/rx)

> (show (collection-find-rx headers "REQUEST_HEADERS" (compile-rx "^x-")))
(("X-Forwarded-For" . "192.0.2.1") ("x-forwarded-for" . "192.0.2.2"))
> (show (collection-find-rx headers "REQUEST_HEADERS" "x-"))
(("X-Forwarded-For" . "192.0.2.1") ("x-forwarded-for" . "192.0.2.2"))
```

A single or a size gives `()`.

#### collection-get

```scheme def
(def (collection-get c (key : :string))
  => (:- :list))
```

Return the values a macro such as `%{tx.score}` reads, as strings: the values under `key` for a
map, and for the names of a map too (its values, not its names, as in Coraza); the value of a
single, or the size of a size, whatever the key; each part's in turn for a concatenation. `()` when
there is nothing.

```scheme
> (collection-get (make-names headers) "host")
("example.com")
> (collection-get uri "anything")
("/index.php")
```

#### key-match? {#key-match-p}

```scheme def
(def (key-match? re (key :- :string))
  => :boolean)
```

Return `#t` when the key pattern `re` finds `key`. A pattern is either a regular expression
compiled with `:std/text/rx`'s `compile-rx`, matched against the octet string `key`, or a string: a
prefix the key must start with, compared as it is. The rule compiler makes the string form for a
pattern that is only `^` and letters, digits, `_` and `-` (CRS's `TX:/^header_name_920450_/`),
with the `^` taken off: it is much faster than the regular expression.

```scheme
> (key-match? "x-" "x-forwarded-for")
#t
> (key-match? "X-" "x-forwarded-for")
#f
> (key-match? (compile-rx "for$") "x-forwarded-for")
#t
```

#### lowercase

```scheme def
(def (lowercase (s : :string))
  => :string)
```

Return the octet string `s` lowered as Go's `strings.ToLower` lowers it: ASCII letters one by one,
and when `s` has a byte from 128 up, the whole string read as UTF-8 and every letter lowered by
Unicode's rules, as the `lowercase` transformation does. A string with nothing to lower is returned
as it is, the same object.

```scheme
(def (bytes s) (map char->integer (string->list s)))

> (lowercase "Content-Type")
"content-type"
> (let (s "already lower") (eq? s (lowercase s)))
#t
> (bytes (lowercase "\xc3;\x89;T\xc3;\x89;"))
(195 169 116 195 169)
> (bytes (lowercase "A\xc9;"))
(97 239 191 189)
```

`ÉTÉ` in UTF-8 becomes `été`. As in Go, a byte that isn't valid UTF-8 becomes the three bytes of
U+FFFD, so the result can be longer than `s`.

#### new-cmap

```scheme def
(def (new-cmap (case-sensitive? #f))
  => cmap)
```

Return a new, empty map. Its keys compare without case, unless `case-sensitive?` is true (see
[Keys and their case](#keys-and-their-case)).
