# The firewall's transformations

`:std/net/waf/transform` holds the transformations of the web application firewall
[`:std/net/waf`](../waf.md): the `t:` actions of ModSecurity's rule language (SecLang), such as
`t:urlDecodeUni` and `t:lowercase`, that a rule applies to a value before its operator tests it.
Each gives, byte for byte, what OWASP Coraza v3.8.1 gives, so the OWASP Core Rule Set sees the
same values. This module is part of the firewall's engine: most programs import only
`:std/net/waf`, whose rules name the transformations in their text. Import this one to apply a
transformation yourself (to see what a rule sees, or to test a rule), or to list the names the
engine knows.

```scheme
(import :std/net/waf/transform)
```

## Overview

```scheme
> (def decode (transformation "urlDecodeUni"))
> (decode "%3CSCRIPT%3E%u0041")
"<SCRIPT>A"
> ((transformation "lowercase") (decode "%3CSCRIPT%3E"))
"<script>"
> ((transformation "LOWERCASE") "SeLeCt")
"select"
> (transformation "nonesuch")
#f
> (length (transformation-names))
34
```

[`transformation`](#transformation) finds a transformation by its name, in any case, and
returns a procedure of one value. A rule's `t:` actions are applied in order, each to what the
one before returned; [`:std/net/waf/rule`](rule.md) does that, and keeps the result of each step
for the other rules of the phase.

### Values are octet strings

A transformation takes and returns an *octet string*: a string whose characters are bytes, codes
0 to 255, as a request's text is before anyone decodes it. A value that came as UTF-8 is passed
as its bytes, two characters for `é`. [`string->octets`](#string-octets) makes one from text,
and [`octets->string`](#octets-string) reads one back as UTF-8:

```scheme
> (string->octets "é")
"Ã©"
> (octets->string (string->octets "é"))
"é"
> ((transformation "length") (string->octets "é"))
"2"
```

The transformations that work on characters (`lowercase`, `uppercase`, `removeWhitespace`,
`utf8toUnicode`) read the octet string as UTF-8, as Go's own functions do in Coraza, and write
UTF-8 back. A byte that isn't part of valid UTF-8 reads as U+FFFD and comes out as its three
bytes, `EF BF BD`. So a string with characters above 127 that is *not* an octet string is
changed:

```scheme
> ((transformation "uppercase") "straße")
"STRAï¿½E"
> (octets->string ((transformation "uppercase") (string->octets "straße")))
"STRAßE"
> ((transformation "lowercase") (string #\A #\xff))
"aï¿½"
```

No transformation raises. A value that can't be decoded (an odd number of hex digits, a broken
`%` escape) is left as it is, or decoded as far as it goes, as in Coraza.

### The transformations

| Name | What it does |
| --- | --- |
| `base64Decode` | Decode Base64, stopping at the first `=`, space or character outside the alphabet; CR and LF are skipped. |
| `base64DecodeExt` | Decode Base64 forgivingly: the URL alphabet (`-`, `_`) too; whitespace, `.` and other characters are skipped. |
| `base64Encode` | Encode as Base64, with `=` padding. |
| `cmdLine` | As ModSecurity's: drop `\` `"` `'` `^`; make each run of spaces, tabs, newlines, `,` and `;` one space; drop a space before `/` or `(`; lower ASCII's case. |
| `compressWhitespace` | Make each run of white space (tab, LF, VT, FF, CR, space, U+0085, U+00A0, a lone byte `A0`) one space. |
| `cssDecode` | Decode CSS escapes: `\` and up to six hex digits (and one white space after them), `\` and a newline (dropped), `\` and any other character. |
| `escapeSeqDecode` | Decode C's escapes: `\n` `\t` `\r` `\a` `\b` `\f` `\v` `\\` `\?` `\'` `\"`, `\xHH`, octal `\ooo`; `\` and another character is that character. |
| `hexDecode` | Decode pairs of hex digits into bytes; an odd length or a non-hex character leaves the value unchanged. |
| `hexEncode` | Write each byte as two lower-case hex digits. |
| `htmlEntityDecode` | Decode HTML's character references, named and numeric, as Go's `html.UnescapeString`; the result is UTF-8. |
| `jsDecode` | Decode JavaScript's escapes: `\xHH`, `\uHHHH`, `\u{H…}`, octal, `\n` and the others; `\` and another character is that character. |
| `length` | The value's length in bytes, as a decimal string. |
| `lowercase` | Lower the case of each character, read as UTF-8. |
| `md5` | The MD5 digest: 16 raw bytes, not hex. |
| `none` | The value unchanged. In a rule, `t:none` removes the transformations before it. |
| `normalisePath`, `normalizePath` | Clean a path as Go's `path.Clean`: no `.`, no `//`, `..` resolved; a trailing `/` is kept, and a path that cleans to `.` is empty. |
| `normalisePathWin`, `normalizePathWin` | `\` to `/`, then `normalizePath`, then drop NTFS streams (`:x`, `::$DATA`) and the dots and spaces that end a segment. |
| `removeComments` | Remove `/* … */` and `<!-- … -->` comments; a `--` or `#` outside a comment ends the value. |
| `removeCommentsChar` | Remove the markers `/*`, `*/`, `<!--`, `-->`, `--` and `#`, keeping what is between them. |
| `removeNulls` | Remove NUL bytes. |
| `removeWhitespace` | Remove each white space character (Go's `unicode.IsSpace`), read as UTF-8. |
| `replaceComments` | Replace each `/* … */` comment, or one left open at the end, with a space. |
| `replaceNulls` | Replace each NUL byte with a space. |
| `sha1` | The SHA-1 digest: 20 raw bytes, not hex. |
| `trim` | Remove space, tab, LF, CR, FF and VT from both ends. |
| `trimLeft` | The same, from the start only. |
| `trimRight` | The same, from the end only. |
| `uppercase` | Raise the case of each character, read as UTF-8. |
| `urlDecode` | Decode `%HH` and `+`; a `%` without two hex digits stays. |
| `urlDecodeUni` | `urlDecode`, and `%uHHHH` too, as one byte (see below). |
| `urlEncode` | Encode for a URL: space as `+`; ASCII letters, digits and `*` kept; every other byte `%hh`. |
| `utf8toUnicode` | Write each character beyond ASCII, read as UTF-8, as `%uhhhh`; an invalid byte is `%ufffd`. |

`normalisePath` and `normalizePath` are the same procedure, as are the two `…Win` names: 34
names for 32 transformations.

### Examples

The URL decoders. `urlDecode` decodes once, so a value encoded twice needs it twice.
`urlDecodeUni` writes `%uHHHH` as one byte: the ASCII character the code point is closest to
(ModSecurity's best-fit table for code page 20127); else, for the full-width forms U+FF01 to
U+FF5E, the ASCII character they stand for; else the low byte of the code:

```scheme
> ((transformation "urlDecode") "a%41+b%zz%4")
"aA b%zz%4"
> ((transformation "urlDecode") "%2525")
"%25"
> ((transformation "urlDecodeUni") "%u0041%uff21%U00e9+%41%u12")
"AAe A%u12"
> ((transformation "urlDecodeUni") "%u0142")
"l"
> ((transformation "urlDecodeUni") "%u2215")
"\x15;"
> ((transformation "urlEncode") "a b*/")
"a+b*%2f"
```

`jsDecode` also keeps only the low byte of a `\u` escape, but for the full-width forms:

```scheme
> ((transformation "jsDecode") "\\x41\\u0042\\uff21\\u{43}\\101\\n")
"ABACA\n"
> ((transformation "jsDecode") "\\u0142")
"B"
> ((transformation "cssDecode") "\\6a\\61 vascript")
"javascript"
> ((transformation "escapeSeqDecode") "\\x41\\101\\n\\q")
"AA\nq"
```

`htmlEntityDecode` writes what it decodes as UTF-8, so its result is an octet string. A numeric
reference from 128 to 159 is the Windows-1252 character, and 0, a surrogate or a number beyond
U+10FFFF is U+FFFD. A few named references (`&amp`, `&not`, …) need no `;`, as in browsers:

```scheme
> ((transformation "htmlEntityDecode") "&#x6a;avascript&colon;")
"javascript:"
> ((transformation "htmlEntityDecode") "&lt;&#65;&#x42&amp&notit;")
"<AB&Â¬it;"
> (octets->string ((transformation "htmlEntityDecode") "&not;&eacute;"))
"¬é"
```

The comment removers differ. `removeComments` stops at a `--` or `#` outside a comment and drops
the rest, and a comment still open at the end leaves a space; `replaceComments` knows only
`/* … */`; `removeCommentsChar` removes only the markers:

```scheme
> ((transformation "removeComments") "a/*x*/bc--d")
"abc"
> ((transformation "removeComments") "1/*!union*/select")
"1select"
> ((transformation "removeComments") "a/*x")
"a "
> ((transformation "replaceComments") "a/*x*/b/*")
"a b "
> ((transformation "removeCommentsChar") "a/*b*/c--d#e<!--f-->")
"abcdef"
```

Paths. `normalizePath` resolves a `..` only where there is a segment to go back over, so a
relative path keeps its leading `..`s:

```scheme
> ((transformation "normalizePath") "/a/b/../../../c/./")
"/c/"
> ((transformation "normalizePath") "a//b/./c/")
"a/b/c/"
> ((transformation "normalizePath") "../../etc/passwd")
"../../etc/passwd"
> ((transformation "normalizePathWin") "C:\\x\\y. .\\z::$DATA")
"C:/x/y/z"
> ((transformation "normalizePathWin") "..\\..\\windows\\win.ini")
"../../windows/win.ini"
```

Base64. `base64Decode` stops at the first character it can't read and keeps what it decoded
before it; `base64DecodeExt` skips that character:

```scheme
> ((transformation "base64Decode") "aGVsbG8=")
"hello"
> ((transformation "base64Decode") "aGVs!bG8=")
"hel"
> ((transformation "base64DecodeExt") "aGVs!bG8")
"hello"
> ((transformation "base64Encode") "hello")
"aGVsbG8="
```

Command lines, white space and the rest:

```scheme
> ((transformation "cmdLine") "C\"A\"T /etc ;  (X),Y")
"cat/etc(x) y"
> ((transformation "compressWhitespace") "a \t\n b")
"a b"
> ((transformation "removeWhitespace") "a b\tc\n")
"abc"
> ((transformation "trim") " \t a b \n")
"a b"
> ((transformation "hexDecode") "414243")
"ABC"
> ((transformation "hexDecode") "41424")
"41424"
> ((transformation "utf8toUnicode") (string->octets "é😀"))
"%u00e9%u1f600"
> ((transformation "hexEncode") ((transformation "sha1") "abc"))
"a9993e364706816aba3e25717850c26c9cd0d89d"
```

## Exports

| Binding | Description |
| --- | --- |
| [`octets->string`](#octets-string) | Read an octet string as UTF-8. |
| [`string->octets`](#string-octets) | The UTF-8 of a string, as an octet string. |
| [`transformation`](#transformation) | The procedure of a transformation's name, or `#f`. |
| [`transformation-names`](#transformation-names) | The names of every transformation. |

## Reference

### Procedures

#### octets->string

```scheme def
(def (octets->string (s : :string))
  => :string)
```

Return the text that the octet string `s` holds as UTF-8. Bytes that aren't valid UTF-8 raise
an error, as `utf8->string` does:

```scheme
> (octets->string (string->octets "é"))
"é"
> (octets->string (string #\xff))
*** ERROR -- Invalid UTF-8 encoding
```

#### string->octets

```scheme def
(def (string->octets (s : :string))
  => :string)
```

Return the UTF-8 of `s` as an octet string: one character for each byte.

```scheme
> (string->octets "é")
"Ã©"
> (string-length (string->octets "€"))
3
```

#### transformation

```scheme def
(def (transformation (name : :string))
  => (:- (Maybe :procedure)))
```

Return the procedure of the transformation `name`, in any case (`"urlDecodeUni"`,
`"URLDECODEUNI"`), or `#f` if there is none. The procedure takes an octet string and returns
one; [The transformations](#the-transformations) says what each does.

```scheme
> ((transformation "urlDecodeUni") "%u0041%uff21+b")
"AA b"
> (transformation "nonesuch")
#f
```

#### transformation-names

```scheme def
(def (transformation-names)
  => :list)
```

Return the names of the transformations, in lower case and in no particular order: 34 of them,
the aliases included.

```scheme
> (list-sort string<? (transformation-names))
("base64decode" "base64decodeext" "base64encode" "cmdline" "compresswhitespace" "cssdecode"
 "escapeseqdecode" "hexdecode" "hexencode" "htmlentitydecode" "jsdecode" "length" "lowercase"
 "md5" "none" "normalisepath" "normalisepathwin" "normalizepath" "normalizepathwin"
 "removecomments" "removecommentschar" "removenulls" "removewhitespace" "replacecomments"
 "replacenulls" "sha1" "trim" "trimleft" "trimright" "uppercase" "urldecode" "urldecodeuni"
 "urlencode" "utf8tounicode")
```
