# The firewall's operators

`:std/net/waf/operator` holds the operators of the web application firewall
[`:std/net/waf`](../waf.md): the `@rx`, `@pm`, `@eq`, `@detectSQLi` and the others that a rule
of ModSecurity's rule language (SecLang) tests each value with. Each one answers as it does in
OWASP Coraza v3.8.1, so the OWASP Core Rule Set matches what it matches there. This module is
part of the firewall's engine: most programs import only `:std/net/waf`, whose rules name their
operators in their text. Import this one to test an operator on its own, to list the operators
the engine knows, or for [`utf8-valid?`](#utf8-valid-p) and
[`matches-arbitrary-bytes?`](#matches-arbitrary-bytes-p).

```scheme
(import :std/net/waf/operator)
```

## Overview

```scheme
(import :std/net/waf :std/net/waf/rule :std/net/waf/operator
        :std/net/waf/transform :std/net/waf/transaction :std/net/waf/collection)

(def tx (waf-transaction (compile-waf []) "doc"))

> ((compile-operator "contains" "select") tx "id=1 union select")
#t
> ((compile-operator "rx" "^\\d+$") tx "12a")
#f
> ((compile-operator "pm" "union select") tx "1 UNION ALL")
#t
> ((compile-operator "ipMatch" "10.0.0.0/8, ::1") tx "10.1.2.3")
#t
> ((compile-operator "detectSQLi" "") tx "1' or '1'='1")
#t
```

[`compile-operator`](#compile-operator) takes an operator's name, without its `@` and in any
case, and its argument, the text after the name in the rule. It returns a procedure of a
transaction and a value, true when the value matches. The work that only depends on the argument
(compiling a pattern, building a word list) is done once, there.

The value is an *octet string*: a string whose characters are bytes, codes 0 to 255, as a
request's text is before anyone decodes it. The transaction is where an operator finds the
macros of its argument (`%{tx.limit}`) and where it captures (`TX:0` to `TX:9`); one made by
`waf-transaction` with no rules is enough to try an operator out.

The rule does the rest: its transformations come first, and `!@` is the rule's negation of the
answer, not an operator ([`:std/net/waf/rule`](rule.md)).

### The operators

| Operator | True when the value… |
| --- | --- |
| `@beginsWith s` | starts with `s`. |
| `@contains s` | holds `s`. |
| `@detectSQLi` | is SQL injection, as libinjection reads it; captures the fingerprint as `TX:0`. |
| `@detectXSS` | holds a cross-site script, as libinjection reads it. |
| `@endsWith s` | ends with `s`. |
| `@eq n` | is the number `n`. |
| `@ge n` | is at least `n`. |
| `@gt n` | is more than `n`. |
| `@ipMatch list` | is an IPv4 or IPv6 address in the list: addresses and CIDR networks, separated by commas. |
| `@le n` | is at most `n`. |
| `@lt n` | is less than `n`. |
| `@noMatch` | never. |
| `@pm words` | holds one of the words, separated by spaces, in any ASCII case. |
| `@pmFromFile file`, `@pmf file` | holds one of the phrases of the file, one per line, in any ASCII case. |
| `@rx pattern` | matches the regular expression; this is also the operator of a rule that names none. |
| `@streq s` | is `s`. |
| `@unconditionalMatch` | always. |
| `@validateByteRange ranges` | holds a byte outside the ranges, such as `32-126,9,10`. |
| `@validateUrlEncoding` | holds a `%` that two hex digits don't follow. |
| `@validateUtf8Encoding` | isn't valid UTF-8. |
| `@within s` | is in `s`. |

The `@validate…` operators are true when the value is *not* valid: a rule that uses one blocks
what it matches, as the others do.

Coraza's other operators (`@geoLookup`, `@inspectFile`, `@ipMatchFromFile`,
`@ipMatchFromDataset`, `@pmFromDataset`, `@rbl`, `@restpath`, `@strmatch`, `@validateNid`,
`@validateSchema`) aren't here: a rule that uses one is refused. The Core Rule Set uses none of
them.

### Strings and numbers

`@streq`, `@contains`, `@within`, `@beginsWith` and `@endsWith` compare bytes, in their case:
the argument's UTF-8 with the value's bytes, so a rule's `@streq é` matches a value sent as
`%C3%A9`. `@within` looks for the value anywhere in its argument, not only for a whole word of
it:

```scheme
> ((compile-operator "streq" "POST") tx "post")
#f
> ((compile-operator "streq" "é") tx (string->octets "é"))
#t
> ((compile-operator "within" "GET HEAD POST") tx "HEAD")
#t
> ((compile-operator "within" "GET HEAD POST") tx "T HE")
#t
```

`@eq`, `@ge`, `@gt`, `@le` and `@lt` read the value and the argument as Go's `strconv.Atoi`
does: an optional sign and decimal digits, nothing else. Anything else is 0, so a value that
isn't a number equals 0:

```scheme
> ((compile-operator "eq" "0") tx "abc")
#t
> ((compile-operator "eq" "5") tx " 5")
#f
> ((compile-operator "lt" "5") tx "-3")
#t
```

The argument of these ten operators may hold macros, expanded each time the operator runs:

```scheme
> (cmap-set! (tx-map tx "TX") "limit" ["5"])
> ((compile-operator "gt" "%{tx.limit}") tx "7")
#t
```

(`cmap-set!` is `:std/net/waf/collection`'s, `tx-map` `:std/net/waf/transaction`'s, `string->octets` `:std/net/waf/transform`'s.)

### Phrase lists

`@pm` and `@pmFromFile` find the leftmost longest phrase, with ASCII letters in either case. When
the rule captures, each phrase found, up to ten, goes to `TX:0`, `TX:1`, …. `@pmFromFile`'s file
has one phrase per line, trimmed; empty lines and lines that start with `#` are skipped. A
relative name is found in `directory:`, which the rule compiler gives as the directory of the
rule's file. A word beyond ASCII is matched as its UTF-8, its ASCII letters in either case and
the rest as they are:

```scheme
> ((compile-operator "pm" "café thé") tx (string->octets "un Café"))
#t
> ((compile-operator "pm" "café thé") tx (string->octets "un CAFÉ"))
#f
```

An empty word (two spaces in a row in `@pm`'s argument) matches every value, as
Coraza's matcher does.

### Regular expressions

`@rx` compiles its pattern with [`:std/text/rx`](../../text/rx.md), RE2's syntax with no
backtracking, as Coraza uses Go's `regexp`. The pattern is given `(?sm)` first, so `.` matches a
newline and `^` and `$` match at each line, as in Coraza. The value is matched as bytes, so a
pattern's UTF-8 matches the UTF-8 in the value:

```scheme
> ((compile-operator "rx" "a.b") tx "a\nb")
#t
> ((compile-operator "rx" "^b") tx "a\nb")
#t
> ((compile-operator "rx" "^caf.$") tx (string->octets "café"))
#t
```

When the rule captures, the match goes to `TX:0` and its first eight groups to `TX:1` to `TX:8`
(an empty string for a group that took no part). Here the transaction is told the rule captures,
as the rule compiler's `capture` action does:

```scheme
(transaction-capture?-set! tx #t)

> ((compile-operator "rx" "(\\w+)=(\\d+)") tx "q=abc=7")
#t
> (map (lambda (i) (cmap-get (tx-map tx "TX") (number->string i))) '(0 1 2 3))
(("abc=7") ("abc") ("7") (""))
```

#### Patterns of bytes

A pattern may ask for bytes that can't be UTF-8, such as `\xff` or `\x{e9}` alone. Coraza then
compiles it with Go's `binaryregexp`, whose characters are bytes; so does `@rx`, with
`compile-rx`'s `bytes:` option. [`matches-arbitrary-bytes?`](#matches-arbitrary-bytes-p) is the
test: it decodes the pattern's `\xHH` and `\x{HH}` escapes into bytes, leaves the rest as the
pattern's UTF-8, and is true when the result isn't valid UTF-8.

In a pattern of bytes, `.` and each class match exactly one byte, and a character beyond ASCII
written in the pattern stands for its UTF-8 bytes, as in Coraza. As in Coraza, such a pattern is
compiled *without* the `(?sm)` before it: there, `.` doesn't match a newline, and `^` and `$`
match only at the ends of the value:

```scheme
> (matches-arbitrary-bytes? "caf\\x{e9}")
#t
> ((compile-operator "rx" "^caf\\xe9$") tx "caf\xe9;")
#t
> ((compile-operator "rx" "^\\xff.$") tx (string #\xff #\xc3 #\xa9))
#f
> ((compile-operator "rx" "^\\xff..$") tx (string #\xff #\xc3 #\xa9))
#t
> ((compile-operator "rx" "\\xff.b") tx "\xff;\nb")
#f
> ((compile-operator "rx" "é\\xff") tx (string-append (string->octets "é") (string #\xff)))
#t
```

A pattern whose escapes spell valid UTF-8 (`\xc3\xa9`) is a pattern of text, as is one with no
escapes at all.

## Exports

| Binding | Description |
| --- | --- |
| [`compile-operator`](#compile-operator) | The procedure of an operator and its argument. |
| [`matches-arbitrary-bytes?`](#matches-arbitrary-bytes-p) | Whether a pattern must match bytes. |
| [`operator-names`](#operator-names) | The names of every operator. |
| [`utf8-valid?`](#utf8-valid-p) | Whether an octet string is valid UTF-8. |

## Reference

### Procedures

#### compile-operator

```scheme def
(def (compile-operator (name : :string) (argument : :string) directory: (directory "."))
  => (:- :procedure))
```

Return the procedure of the operator `name` (without `@`, in any case) with its `argument`: a
procedure of a transaction and an octet string, true when the value matches.
[The operators](#the-operators) says what each does. `directory:` is where `@pmFromFile` finds a
relative file name.

A name that isn't an operator, or an argument the operator can't use, raises a
`ContractViolation`, as does an `@rx` pattern that `compile-rx` refuses (its irritants show the
pattern with `(?sm)` before it):

```scheme
> (compile-operator "nonesuch" "")
*** ERROR IN "net/waf/operator.ss"@23.27-23.43 [ContractViolation]: contract violation
--- irritants: compile-operator expectation: "a known operator" "nonesuch"
> (compile-operator "validateByteRange" "1-300")
*** ERROR IN "net/waf/operator.ss"@285.50-285.66 [ContractViolation]: contract violation
--- irritants: compile-operator expectation: "a byte" "300"
> (compile-operator "rx" "a(b")
*** ERROR IN "std/text/rx.ss"@150.25-150.35 [ContractViolation]: contract violation
--- irritants: compile-rx expectation: "\")\"" "(?sm)a(b" 8
```

`@pmFromFile` reads its file here, so a file that can't be read raises its error here too.

#### matches-arbitrary-bytes? {#matches-arbitrary-bytes-p}

```scheme def
(def (matches-arbitrary-bytes? (pattern : :string))
  => :boolean)
```

Return `#t` when the regular expression `pattern` (text, not an octet string) must be matched as
bytes, as Coraza's `matchesArbitraryBytes` decides: its `\xHH` and `\x{HH}` escapes, decoded,
with the rest of it as UTF-8, aren't valid UTF-8. See [Patterns of bytes](#patterns-of-bytes).

```scheme
> (matches-arbitrary-bytes? "a\\xff")
#t
> (matches-arbitrary-bytes? "\\x{ff}b")
#t
> (matches-arbitrary-bytes? "\\xc3\\xa9")
#f
> (matches-arbitrary-bytes? "café")
#f
> (matches-arbitrary-bytes? "abc\\x4")
#f
```

#### operator-names

```scheme def
(def (operator-names)
  => :list)
```

Return the names of the operators, in lower case and in no particular order: 22 of them,
`pmf` included.

```scheme
> (list-sort string<? (operator-names))
("beginswith" "contains" "detectsqli" "detectxss" "endswith" "eq" "ge" "gt" "ipmatch" "le" "lt"
 "nomatch" "pm" "pmf" "pmfromfile" "rx" "streq" "unconditionalmatch" "validatebyterange"
 "validateurlencoding" "validateutf8encoding" "within")
```

#### utf8-valid? {#utf8-valid-p}

```scheme def
(def (utf8-valid? (s : :string))
  => :boolean)
```

Return `#t` when the octet string `s` is valid UTF-8, as Go's `utf8.Valid`: no stray continuation
byte, no overlong form, no surrogate, nothing beyond U+10FFFF. `@validateUtf8Encoding` is its
negation. The string must be bytes: `"é"` is the single byte `E9`, which isn't UTF-8.

```scheme
> (utf8-valid? (string->octets "café"))
#t
> (utf8-valid? (string #\xc0 #\xaf))
#f
> (utf8-valid? (string #\xed #\xa0 #\x80))
#f
> (utf8-valid? "é")
#f
```
