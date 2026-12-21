# Texinfo

`:std/text/markup/txi` reads [Texinfo](https://www.gnu.org/software/texinfo/), the format of the manuals of GNU
and of Gambit, as a [markup document](base/README.md).

::: tip To use the bindings from this module:
```scheme
(import :std/text/markup/txi)
```
:::

```scheme
> (txi->html (string->txi "Call @code{car} with @var{pair}."))
"<p>Call <code>car</code> with <em>pair</em>.</p>\n"
```

## Reading and rendering

### string->txi
```scheme def
(string->txi input values: (values [])) => txi-document
```

The document of the string `input`. `values` is an alist of strings, as if the document had `@set` each. They are for a
manual that gets its version from a file that it includes, as `@include` lines are skipped.

::: tip Examples:
```scheme
> (txi->html (string->txi "Version @value{VERSION}" values: '(("VERSION" . "1.0"))))
"<p>Version 1.0</p>\n"
```
:::

A command that the parser doesn't know, a missing `@end` and the like raise a [`ParsecError`](../parsec.md#parsecerror)
with the line and column.

### read-txi
```scheme def
(read-txi input values: (values [])) => txi-document
```

The same, for all that can be read from `input`, a source of `:std/io`.

### txi->html txi->html-fragment
```scheme def
(txi->html document) => :string
(txi->html-fragment document) => :list
```

The document as HTML, as text or as nodes of [`:std/text/markup/html`](html.md).

### txi-node-id
```scheme def
(txi-node-id name) => :string
```

The id in the HTML of the node or anchor `name`: `"object-ports"` for `"Object ports"`.

## Definitions

Texinfo has definitions of procedures, variables and so on, which the other markup languages don't:

```text
@deffn procedure vector-copy @var{vector} @r{[}@var{start}@r{]}
@deffnx procedure subvector @var{vector} @var{start} @var{end}
The text.
@end deffn
```

This is a `txi-definition-block`, a definition list whose terms are the lines.

### txi-definition-block-lines
```scheme def
(txi-definition-block-lines block) => :list
```

The lines, each a `txi-definition-line` with the slots `category` (`"procedure"`), `name` (`"vector-copy"`) and
`arguments`, the nodes after the name.

### txi-definition-block-body
```scheme def
(txi-definition-block-body block) => :list
```

The blocks of the text.

## What it reads

The parser reads for the web: the contents of `@ifhtml` and `@ifnottex` count, those of `@iftex`, `@ifinfo` and
`@menu` don't. Those of `@ifset` and `@ifclear` count by the values of `@set` and `values:`. `@ifcommanddefined` and
`@ifcommandnotdefined` are errors. The index, comments and what is about the printed page are left out.

| | |
|---|---|
| Structure | `@node` `@chapter` `@section` `@subsection` `@subsubsection`, and their kinds without a number |
| Blocks | paragraphs, `@example` and the like, `@verbatim`, `@quotation`, `@itemize`, `@enumerate`, `@table`, `@multitable` |
| Definitions | `@deffn` `@defvr` `@deftp` `@defun` `@defmac` `@defspec` `@defvar` `@defopt`, with the `x` of each |
| Text | `@code` `@samp` `@var` `@emph` `@strong` `@dfn` and the like, quotes, dashes, accents and symbols |
| Links | `@ref` `@xref` `@pxref` `@uref` `@anchor` |
| Definitions of the document | `@macro` `@set` `@clear` `@value` `@ifset` `@ifclear` `@settitle` |

There is no markup inside code: `@code{(f @var{x})}` is `(f x)`.
