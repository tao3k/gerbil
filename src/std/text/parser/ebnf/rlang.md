# Regular languages

Regular languages describe the patterns accepted by the lexer. Taking a
derivative consumes one character and produces the language of valid
suffixes.

A rule for an identifier can combine an initial character class with a
repetition of a larger class. The same operations underlie the compact
patterns accepted by the lexer syntax.

```scheme
(import :std/text/parser/ebnf/rlang)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`@dot`](#dot) | Match any character. |
| [`@eps`](#eps) | The language containing only the empty string. |
| [`@nul`](#nul) | The empty language. |
| [`@alt`](#alt) | Construct a language matching any one of the alternatives. |
| [`@cat`](#cat) | Concatenate languages so their inputs must match in order. |
| [`@char`](#char) | Construct a language matching one occurrence of the given character. |
| [`@charset`](#charset) | Match one character from the supplied set. |
| [`@eps?`](#eps-p) | Test whether the expression is the language containing only the empty string. |
| [`@maybe`](#maybe) | Make the language optional by also accepting the empty string. |
| [`@negset`](#negset) | Match one character outside the supplied set. |
| [`@nul?`](#nul-p) | Test whether the expression is the empty language, which accepts no strings. |
| [`@rep*`](#rep) | Match zero or more consecutive occurrences of the language. |
| [`@rep+`](#rep-binding) | Match one or more consecutive occurrences of the language. |
| [`delta`](#delta) | Determine whether the language accepts the empty string. |
| [`deriv`](#deriv) | Compute the language of suffixes accepted after one character. |
| [`recognizes?`](#recognizes) | Test whether the full sequence belongs to the language by taking successive derivatives. |

See also [Lexer and parser generators](../ebnf.md).

## Reference

### Constants

#### @dot

```scheme def
(def @dot
  (@negset []))
```

Match any character.

#### @eps

```scheme def
(def @eps (make-eps))
```

The language containing only the empty string.

#### @nul

```scheme def
(def @nul (make-nul))
```

The empty language.

### Procedures

#### @alt

```scheme def
(def (@alt L))
(def (@alt L1 L2))
(def (@alt L1 L2 . rest))
```

Construct a language matching any one of the alternatives.

#### @cat

```scheme def
(def (@cat L))
(def (@cat L1 L2))
(def (@cat L1 L2 . rest))
```

Concatenate languages so their inputs must match in order.

#### @char

```scheme def
(def (@char c))
```

Construct a language matching one occurrence of the given character.

#### @charset

```scheme def
(def (@charset chars))
```

Match one character from the supplied set.

#### @eps? {#eps-p}

```scheme def
(def (@eps? L))
```

Test whether the expression is the language containing only the empty string.

#### @maybe

```scheme def
(def (@maybe L))
```

Make the language optional by also accepting the empty string.

#### @negset

```scheme def
(def (@negset chars))
```

Match one character outside the supplied set.

#### @nul? {#nul-p}

```scheme def
(def (@nul? L))
```

Test whether the expression is the empty language, which accepts no strings.

#### @rep*

```scheme def
(def (@rep* L))
```

Match zero or more consecutive occurrences of the language.

#### @rep+ {#rep-binding}

```scheme def
(def (@rep+ L))
```

Match one or more consecutive occurrences of the language.

#### delta

```scheme def
(def (delta L))
```

Determine whether the language accepts the empty string.

#### deriv

```scheme def
(def (deriv L c))
```

Compute the derivative with respect to a character, the language of suffixes still
accepted after consuming it.

#### recognizes?

```scheme def
(def (recognizes? L chars))
```

Test whether the full sequence belongs to the language by taking successive
derivatives.
