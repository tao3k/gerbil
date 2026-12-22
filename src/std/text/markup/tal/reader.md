# Reading TAL templates

The reader collects a template and the source locations needed by the
compiler. This step precedes evaluation of the embedded expressions.

A directive may occupy only one attribute in a large document. Retaining its
position lets the compiler point to the template source when a Gerbil
expression fails to expand.

```scheme
(import :std/text/markup/tal/reader)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`TALPositions`](#talpositions) | Associates template nodes with their source positions for expansion diagnostics. |
| [`TALTemplate`](#taltemplate) | Holds the parsed template and the location information needed by the compiler. |
| [`read-tal-template`](#read-tal-template) | Parse a template string and record source positions for errors in the template directives. |
| [`tal-name?`](#tal-name) | Test for an attribute name beginning with `tal:` and a nonempty local part. |
| [`tal-offset-locator`](#tal-offset-locator) | Build a lookup procedure that translates template offsets into source locations. |
| [`template-attribute-name`](#template-attribute-name) | Resolve an attribute name in the element's namespace. |

See also [TAL: the Template Attribute Language](../tal.md).

## Reference

### Types and templates

#### TALPositions

```scheme def
(definstance TALPositions (Table XML :fixnum))
```

Associates template nodes with their source positions for expansion diagnostics.

#### TALTemplate

```scheme def
(defstruct TALTemplate
  ((nodes     :- List)
   (positions :- TALPositions))
  final: #t)
```

Holds the parsed template and the location information needed by the compiler.

### Procedures

#### read-tal-template

```scheme def
(def (read-tal-template (str  :- :string)
                        (fail :- :procedure))
  => TALTemplate)
```

Parse a template string and record source positions for errors in the template
directives.

#### tal-name?

```scheme def
(def (tal-name? (name :- :string))
  => :boolean)
```

Test for an attribute name beginning with `tal:` and a nonempty local part.

#### tal-offset-locator

```scheme def
(def (tal-offset-locator (str :- :string))
  => :procedure)
```

Build a lookup procedure that translates template offsets into source locations.

#### template-attribute-name

```scheme def
(def (template-attribute-name (ns   :- :fixnum)
                              (name :- :string))
  => XMLName)
```

Resolve a template attribute in its element namespace, applying foreign name
adjustments when appropriate.
