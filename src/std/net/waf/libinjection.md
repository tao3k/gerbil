# SQL injection and cross-site script detection

`:std/net/waf/libinjection` tells whether a value from a request looks like SQL injection or a
cross-site script, as [libinjection](https://github.com/libinjection/libinjection) does. It is
translated from libinjection-go v0.3.3, the version that the Coraza web application firewall uses for
its `@detectSQLi` and `@detectXSS` operators. The translation follows that source branch by branch, so every
input gets the same answer.

```scheme
(import :std/net/waf/libinjection)
```

## Overview

```scheme
> (sqli? "1' or '1'='1")
"s&sos"
> (sqli? "1 union select 1,2,3--")
"1UE1c"
> (sqli? "hello world")
#f
> (xss? "<img src=x onerror=alert(1)>")
#t
> (xss? "<b>bold</b>")
#f
```

Neither procedure matches patterns. [`sqli?`](#sqli-p) reads the value as SQL would, and
[`xss?`](#xss-p) reads it as a browser would. Each then decides from what it read.

### The input is bytes

Both take an *octet string*: a string whose characters are bytes, codes 0 to 255, as a server holds
a request's raw bytes before decoding them (and as Go's strings are). A value that came as UTF-8
should be passed as its bytes, not decoded:

```scheme
(def (octets (bytes : :u8vector))
  (let* ((n (u8vector-length bytes)) (s (make-string n)))
    (let loop ((i 0))
      (when (fx< i n)
        (string-set! s i (integer->char (u8vector-ref bytes i)))
        (loop (fx1+ i))))
    s))

(sqli? (octets (string->utf8 "1 or 1=1 -- ü")))
```

A string with a character above 255 isn't an octet string: both procedures refuse it with a
`ContractViolation`.

### SQL injection

`sqli?` turns the value into tokens: strings, numbers, keywords, operators, comments, functions,
words. It folds them (`UNION ALL` becomes one token), and writes
the first five as a *fingerprint*, one letter per token type: `s` a string, `&` a logical operator,
`o` an operator, `1` a number, `U` a union, `E` an expression keyword such as `SELECT`, `c` a
comment, and so on. A
fingerprint on libinjection's list of SQL injection's, 8,367 of them, is an injection, unless
one of libinjection's checks shows a common false alarm (a lone `1U`, a value that only ends in a
`#` comment, `INTO OUTFILE` alone).

The value is read six ways: as it is, as if it followed a `'`, and as if it followed a `"`, each as
ANSI SQL and as MySQL (whose `#` starts a comment and whose `--x` is two operators). A value is SQL
injection if any of the six readings says so. A value meant to escape a quoted parameter
(`admin'--`) is caught by the reading after a `'`.

The answer is the fingerprint of the reading that matched, a string, or `#f`. The fingerprint `X`
stands for "evil": input that SQL parsers read differently (MySQL's `/*!` comments, a `/*` inside a
comment), refused whatever follows.

### Cross-site scripts

`xss?` runs an HTML5 tokenizer, the states of the HTML standard's §12.2.4 (data, tag open,
attribute name, the three quoted attribute values, comments and the bogus comment, `<%…%>`), over
the value in five contexts: as page text (only when the value holds a `<`), and as if it started
inside an attribute's name or a quoted value, single, double or back-quoted. In each, it is a
script when it reads:

- a tag that runs or loads code: `script`, `iframe`, `frame`, `object`, `embed`, `applet`,
  `base`, `link`, `meta`, `style`, `xml` and the others on libinjection's list, or any tag whose
  name begins with `svg` or `xsl`;
- an event attribute: `on` and one of the 432 event names libinjection knows (`onerror`,
  `onload`, …), or `xmlns`, `xlink`, `datasrc`, `dataformatas`;
- a `style` or `filter` attribute, whatever its value;
- a URL attribute (`href`, `src`, `action`, `formaction`, `poster`, `background`, `xlink:href`
  and the others on the list) whose value starts with `java` (so `javascript:`), `vbscript`,
  `data` or `view-source`, after any leading spaces, control bytes and bytes from 127 up, and
  with HTML entities decoded (`&#x6a;avascript:`);
- a doctype; a comment with a backquote, IE's conditional syntax (`<!--[if`), an XML
  declaration, `<?import` or `<!ENTITY`.

NULs inside names are dropped before they are compared, as browsers drop them (`<scr\0ipt>`).

### What it costs, and what it misses

Both read the value once per context, in time proportional to its length, with no regular
expressions. Neither knows what the
value is for: a field meant to hold SQL or HTML (a CMS's editor) raises false alarms by design, and
the usual firewall rule sets apply them only to the values where code is never expected. Like
libinjection itself, they catch the common forms of each attack, not every one.

### Licence

The module is translated from libinjection-go, and its tables are generated from libinjection-go's
data. Both are distributed under Gerbil's licences (LGPL or Apache 2.0), and both files keep
libinjection-go's BSD notice (Copyright (c) 2022-Present, Coraza) in their headers, as that licence
asks. libinjection-go is in turn a translation of libinjection, under libinjection's licence.

## Exports

| Binding | Description |
| --- | --- |
| [`sqli?`](#sqli-p) | The fingerprint of the SQL injection in a value, or `#f`. |
| [`xss?`](#xss-p) | Whether a value holds a cross-site script. |

The tables they use are in [`:std/net/waf/libinjection-data`](libinjection-data.md).

## Reference

### Procedures

#### sqli? {#sqli-p}

```scheme def
(def (sqli? (input : :string))
  => (Maybe :string))
```

Return the fingerprint of the SQL injection found in the octet string `input`, a string of up to
five token-type letters, or `#f` when there is none. The empty string is `#f`.

```scheme
> (sqli? "' OR 1=1 --")
"s&1c"
> (sqli? "1;drop table users")
"1;Tnn"
> (sqli? "/*!union*/ select")
"X"
> (sqli? "")
#f
```

#### xss? {#xss-p}

```scheme def
(def (xss? (input : :string))
  => :boolean)
```

Return `#t` when the octet string `input` holds a cross-site script in any of the five contexts.

```scheme
> (xss? "<script>alert(1)</script>")
#t
> (xss? "\" onfocus=alert(1) x=\"")
#t
> (xss? "<a href=\"&#x6a;avascript:x\">")
#t
> (xss? "a < b and c > d")
#f
```
