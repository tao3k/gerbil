# HTML entities and best-fit ASCII

`:std/net/waf/tables` holds two lookup tables for the transformations of
[`:std/net/waf`](../waf.md), the web application firewall: HTML's named character references, as
golang.org/x/net/html v0.64.0 knows them, for `htmlEntityDecode`; and the best-fit table that
folds a Unicode code point to an ASCII byte, as Coraza v3.8.1 has it from ModSecurity's
`unicode.mapping`, for `urlDecodeUni`. It is part of the firewall's internals, and is generated:
not meant to be edited by hand. Most programs only import `:std/net/waf`; import this module to
look up an entity or a best fit the way the firewall does, or to work on the transformations.

```scheme
(import :std/net/waf/tables)
```

## Overview

```scheme
(import :std/net/waf/tables)

> (html-entity "lt;")
60
> (html-entity "NotEqualTilde;")
(8770 . 824)
> (html-entity "bogus;")
#f
> (best-fit-ascii #xFF1C)
60
> (best-fit-ascii #x2019)
39
> (best-fit-ascii #x4E2D)
#f
```

### HTML entities

[`html-entity`](#html-entity) maps the name of an entity, what comes after the `&`, to the code
point it stands for, or to a pair of two code points for the 93 entities that are two characters
(`&NotEqualTilde;` is U+2242 and U+0338). The table is HTML5's list as golang.org/x/net/html's
`entity.go` has it (the same names as Go's own `html` package): 2,231 names, case sensitive. 2,125
of them end in `;`. The other 106 are the old names that browsers also read without the `;`
(`&amp`, `&lt`, `&nbsp`, `&not`), each of which also has its `;` form.

The `htmlEntityDecode` transformation (see [`transformation`](transform.md#transformation) in
`:std/net/waf/transform`) decodes as golang.org/x/net/html's `UnescapeString` does. It looks up the
name up to and including a `;`; when that isn't an entity, it tries the name's first
[`html-entity-longest-without-semicolon`](#html-entity-longest-without-semicolon) characters, then
one fewer, and so on, among the names without a `;`. So `&notit;` is read as `&not` and `it;`. The
code points it finds are written as UTF-8 bytes.

The XML body processor in [`:std/net/waf/body`](body.md) uses its own, smaller list (Go's `encoding/xml`
`HTMLEntity`), not this one.

### Best-fit ASCII

[`best-fit-ascii`](#best-fit-ascii) maps a code point to the ASCII byte it is folded to, or `#f`.
The table has 370 entries, from U+00A0 to U+FF5E: accented Latin letters to their base letter
(U+00E9 `é` to `e`), typographic quotes and dashes to `'`, `"` and `-`, the fullwidth forms
U+FF01 to U+FF5E to their ASCII twins (U+FF1C `＜` to `<`). It is Coraza's
`unicode_bestfit.go`, which mirrors the codepage 20127 (US-ASCII) section of ModSecurity's
`unicode.mapping`, the map that the Core Rule Set's reference setups load with
`SecUnicodeMapFile`.

The `urlDecodeUni` transformation uses it for each `%uXXXX` escape: the best fit when there is
one, and otherwise the low byte of the code, as ModSecurity does. So `%uFF1Cscript%uFF1E` decodes
to `<script>`, which is why the table matters: a rule that looks for `<` after `urlDecodeUni` sees
the fullwidth one too.

It is not a defence against look-alike characters: Cyrillic `а` (U+0430) has no entry, so
`%u0430` decodes to its low byte, the digit `0`, not to `a`.

### Regenerating it

`tables-gen.ss`, beside it, makes the file. It is pinned to two releases, and checks each file's
sha256 before reading it:

| Input | Release | Commit | File |
| --- | --- | --- | --- |
| golang.org/x/net | v0.64.0 | `65c284c7f939c05cc59a39ffb1ce2d420c74c273` | `html/entity.go` |
| OWASP Coraza | v3.8.1 | `9f8521398d1ff023b958fad0b944cac265763866` | `internal/transformations/unicode_bestfit.go` |

From the checkout's root:

```sh
git clone --depth 1 --branch v0.64.0 https://github.com/golang/net /tmp/x-net
git clone --depth 1 --branch v3.8.1 https://github.com/corazawaf/coraza /tmp/coraza
./run.sh gxi src/std/net/waf/tables-gen.ss check /tmp/x-net /tmp/coraza src/std/net/waf/tables.ss
```

`check` makes the file in memory and compares it with the one in the tree. It prints `same` and
exits 0, or names the first line that differs and exits 1. `write` in its place writes the file.

The generator reads x/net's `entity` and `entity2` maps and its `longestEntityWithoutSemicolon`,
and Coraza's `unicodeBestFitASCII`, line by line, in their order. It refuses any line of another
shape, and any count other than the releases' (2138 and 93 entities, 370 best fits).

To update: pin the new releases in `tables-gen.ss` (tags, commits, sha256 and counts), run
`write`, run `std/net/waf/transform-test.ss`, and review the table's diff.

### Licence

The tables are generated from golang.org/x/net/html's data (BSD) and OWASP Coraza v3.8.1's
(Apache License 2.0, mirroring ModSecurity's, also Apache 2.0). They are distributed under Gerbil's
licences (LGPL or Apache 2.0) and keep those projects' notices, in `NOTICE` beside the
source, as their licences ask.

## Exports

| Binding | Description |
| --- | --- |
| [`html-entity`](#html-entity) | The code point, or two, of an HTML entity's name. |
| [`html-entity-longest-without-semicolon`](#html-entity-longest-without-semicolon) | The length of the longest entity name with no `;`. |
| [`best-fit-ascii`](#best-fit-ascii) | The ASCII byte a code point is folded to, or `#f`. |

## Reference

### Constants

#### html-entity-longest-without-semicolon

```scheme def
(def html-entity-longest-without-semicolon 6)
```

The length of the longest entity name that has no `;` (`curren`, `middot`, `frac34`), golang.org/x/net/html's
`longestEntityWithoutSemicolon`: the most characters `htmlEntityDecode` tries when a name with
its `;` isn't an entity.

### Procedures

#### html-entity

```scheme def
(def (html-entity (name : :string)))
```

Return the code point of the entity `name`, given without its `&` and with its `;` if it has one,
as a fixnum; a pair of two code points for an entity that is two characters; or `#f` when `name`
is no entity. It declares no result type, as Gerbil has no type for a fixnum or a pair. A `name`
that isn't a string raises a `ContractViolation`.

```scheme
> (html-entity "lt")
60
> (html-entity "notin;")
8713
> (html-entity "Lt")
#f
> (html-entity "Lt;")
8810
```

#### best-fit-ascii

```scheme def
(def (best-fit-ascii (code : :fixnum))
  => (:- (Maybe :fixnum)))
```

Return the ASCII byte, 32 to 126, that the code point `code` is folded to, or `#f` when the table
has no entry for it, as for every code point below U+00A0. A `code` that isn't a fixnum raises a
`ContractViolation`.

```scheme
> (best-fit-ascii #x00E9)
101
> (best-fit-ascii #xFF41)
97
> (best-fit-ascii #x00A0)
32
> (best-fit-ascii #x0430)
#f
> (best-fit-ascii 65)
#f
```
