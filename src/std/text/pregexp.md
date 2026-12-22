# Regular Expressions

The `:std/text/pregexp` library provides the Dorai Sitaram's well known
portable Scheme regular expression library.

See the [pregexp](https://ds26gte.github.io/pregexp/index.html) page for details
of the regular expression language and examples.

Use a capture when a match has several fields you want to extract. If many
lines use the same pattern, compile it once with `pregexp` and pass the result
to the matching operations.

```scheme
(import :std/text/pregexp)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`pregexp`](#pregexp) | Compile a regular expression. |
| [`pregexp-match`](#pregexp-match) | Find a match. |
| [`pregexp-match-positions`](#pregexp-match-positions) | Get match offsets. |
| [`pregexp-quote`](#pregexp-quote) | Quote literal text. |
| [`pregexp-replace`](#pregexp-replace) | Replace the first match. |
| [`pregexp-replace*`](#pregexp-replace-1) | Replace every match. |
| [`pregexp-split`](#pregexp-split) | Split at matches. |

## Reference

### Procedures

#### pregexp

```scheme def
(def (pregexp s))
```

Compile the pattern string `s` for repeated searches.

#### pregexp-match

```scheme def
(def (pregexp-match pat str . opt-args))
```

Search `str` for the first match of `pat`. Return `#f` on failure.
On success the first list element is the entire matched substring. The
remaining elements are the captured substrings, with `#f` for a group
that did not participate. The optional arguments are the start and end
offsets accepted by [`pregexp-match-positions`](#pregexp-match-positions).

#### pregexp-match-positions

```scheme def
(def (pregexp-match-positions pat str (start #f) (end #f)))
```

Return the same groups as [`pregexp-match`](#pregexp-match), with each
substring represented by a pair of start and end offsets into `str`.
The start is inclusive and the end exclusive. Passing `#f` for a bound
selects the beginning or end of the string. Return `#f` if no match exists.

#### pregexp-quote

```scheme def
(def (pregexp-quote s))
```

Escape the characters in `s` that have special meaning in a pattern so the resulting pattern matches `s` literally.

#### pregexp-replace

```scheme def
(def (pregexp-replace pat str ins))
```

Return a string with the first match of `pat` in `str` replaced by the replacement string `ins`.

#### pregexp-replace*

```scheme def
(def (pregexp-replace* pat str ins))
```

Replace every match of `pat` in `str` using the replacement string `ins`.

#### pregexp-split

```scheme def
(def (pregexp-split pat str))
```

Use matches of `pat` as delimiters and return the substrings between them.
