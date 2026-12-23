# Text differences

Compare two strings by character or by line, tidy the result for a reader,
or write it as a unified diff that `patch` and `git apply` read.

```scheme
(import :std/text/diff)
```

## Overview

A diff is a list of edits in order. An edit is a pair of a kind and a text:

| Edit | The text is |
| --- | --- |
| `(equal . text)` | in both |
| `(delete . text)` | only in the old one |
| `(insert . text)` | only in the new one |

The `equal` and `delete` texts together are the old text. The `equal` and
`insert` texts are the new one. Between two `equal` texts, what is deleted
comes before what is inserted, except where
[`diff-cleanup-semantic`](#diff-cleanup-semantic) found an overlap.

```scheme
(string-diff "The cat sat." "The hat sat.")
;; => ((equal . "The ") (delete . "c") (insert . "h") (equal . "at sat."))

(line-diff "a\nb\n" "a\nc\n")
;; => ((equal . "a\n") (delete . "b\n") (insert . "c\n"))

(display (unified-diff "a\nb\n" "a\nc\n" old-name: "a/letters" new-name: "b/letters"))
;; --- a/letters
;; +++ b/letters
;; @@ -1,2 +1,2 @@
;;  a
;; -b
;; +c
```

### A diff to show someone

The smallest diff of two texts isn't always a readable one. It keeps every
letter the two happen to share:

```scheme
(def diff (string-diff "a mouse ran" "the sofas ran"))
;; => ((delete . "a") (insert . "the") (equal . " ") (delete . "m") (insert . "s")
;;     (equal . "o") (delete . "u") (insert . "fa") (equal . "s") (delete . "e")
;;     (equal . " ran"))

(diff-cleanup-semantic diff)
;; => ((delete . "a mouse") (insert . "the sofas") (equal . " ran"))
```

To mark what changed within a line, as code review pages do, clean up the
diff of the two lines and wrap each `delete` and `insert`.

### Time

The algorithm is Myers' with linear space. It takes time proportional to
_N_ × _D_, where _N_ is the length of the texts and _D_ the number of
characters, or lines, that differ. Similar texts are quick to compare,
however long they are. Large texts with little in common are slow, so give
`timeout:` when the texts come from outside.

`timeout:` is a number of seconds. When it has passed, what isn't compared
yet is deleted and inserted whole, between the beginning and the end the
two have in common. The result is still a correct diff. The time is checked
between steps, not during one, so a comparison can take somewhat longer than
it was given. With
a timeout, the search also takes a shortcut when the texts share a
substring at least half as long as the longer one, and then the diff may
not be the smallest. Without one, `line-diff` gives the smallest number of
lines. So does `string-diff` with characters, unless the parts that differ
are both longer than 100 characters: then it compares whole lines first,
and the characters of the changed lines after that.

### Origin

The implementation of the character diff and its cleanups follows
[go-diff](https://github.com/sergi/go-diff) (MIT licence), a port of
Google's [diff-match-patch](https://github.com/google/diff-match-patch).
Known differences:

- Between equally good diffs, the two can choose another one.
- Without a timeout, this module doesn't take the shortcut described above.
- go-diff counts bytes in some places where this module counts characters;
  see `measure:`.

## Exports

| Binding | Purpose |
| --- | --- |
| [`diff-cleanup-efficiency`](#diff-cleanup-efficiency) | Reduce the number of edits. |
| [`diff-cleanup-semantic`](#diff-cleanup-semantic) | Make a diff easier to read. |
| [`line-diff`](#line-diff) | Compare two texts by line. |
| [`string-diff`](#string-diff) | Compare two strings by character. |
| [`unified-diff`](#unified-diff) | Compare two texts and write the changes as a patch. |

## Reference

### Procedures

#### diff-cleanup-efficiency

```scheme def
(def (diff-cleanup-efficiency (diff : (AList :symbol :string))
                              edit-cost: (edit-cost : :fixnum := 4)
                              measure: (measure :~ procedure? := string-length))
  => (AList :symbol :string))
```

Return `diff` with fewer edits, for a program that pays for each one. An
`equal` text shorter than `edit-cost` is deleted and inserted too when
there is a deletion and an insertion on both sides of it. If one of those
four is missing, it must be shorter than half of `edit-cost`.

`measure` gives the length of an `equal` text.

```scheme
(diff-cleanup-efficiency
 '((delete . "ab") (insert . "12") (equal . "xyz") (delete . "cd") (insert . "34")))
;; => ((delete . "abxyzcd") (insert . "12xyz34"))
```

#### diff-cleanup-semantic

```scheme def
(def (diff-cleanup-semantic (diff : (AList :symbol :string))
                            measure: (measure :~ procedure? := string-length))
  => (AList :symbol :string))
```

Return `diff` changed to be read by a person:

- An `equal` text no longer than the changes on each side of it is deleted
  and inserted too.
- A change between two `equal` texts slides to where it begins and ends
  best: at an empty line, a line, a sentence or a word.
- When the end of a deletion is the start of the insertion after it, or the
  other way around, that part becomes `equal` if it is at least half of
  either. Then an insertion can come before a deletion.

`measure` gives the length of such an overlap. Letters and digits are the
ASCII ones when looking for words.

```scheme
(diff-cleanup-semantic '((equal . "The c") (insert . "ow and the c") (equal . "at.")))
;; => ((equal . "The ") (insert . "cow and the ") (equal . "cat."))
```

#### line-diff

```scheme def
(def (line-diff (old : :string)
                (new : :string)
                timeout: (timeout :? :real := #f))
  => (AList :symbol :string))
```

Compare two texts by line. There is one edit per line, whose text ends with
its newline. Only the last line of a text can be without one, and it differs
from the same line with a newline. Raises an error if the texts have more
than 1,112,064 distinct lines between them.

#### string-diff

```scheme def
(def (string-diff (old : :string)
                  (new : :string)
                  timeout: (timeout :? :real := #f))
  => (AList :symbol :string))
```

Compare two strings by character. Neighbouring edits differ in kind, and no
edit has an empty text. The diff of two equal strings is one `equal` edit, or
the empty list for two empty strings.

#### unified-diff

```scheme def
(def (unified-diff (old : :string)
                   (new : :string)
                   old-name: (old-name : :string := "old")
                   new-name: (new-name : :string := "new")
                   context: (context :~ fx>=0? :- :fixnum := 3)
                   timeout: (timeout :? :real := #f))
  => :string)
```

Compare two texts by line and return the changes in the unified format, with
`context` equal lines around each. Equal texts give the empty string. A last
line without a newline is marked as `diff` and `git` do. A `context` larger
than the texts gives them whole. `git apply` can refuse a patch made with a
`context` of 0 unless it is given `--unidiff-zero`.

The names are written as they are. The caller quotes one that contains a
newline or a tab.
