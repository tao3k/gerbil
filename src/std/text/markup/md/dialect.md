# Markdown dialects

A dialect combines a set of extensions with a convention for heading
identifiers. Use a preset directly or derive a new configuration by changing
individual options.

Pick the preset used by the target site. A link to a heading depends on how
that dialect derives an identifier, even when two dialects render the heading
text identically.

```scheme
(import :std/text/markup/md/dialect)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`md-dialect`](#md-dialect) | Select Markdown extensions and heading ID rules. |
| [`commonmark`](#commonmark) | Use the CommonMark baseline, including raw HTML, with optional extensions disabled. |
| [`gerbil-docs`](#gerbil-docs) | Enable VuePress extensions, heading attributes and nested sections. |
| [`gfm`](#gfm) | Enable GitHub-style Markdown extensions, footnotes and math. |
| [`markdown-extra`](#markdown-extra) | Enable tables, footnotes, definition lists and heading attributes. |
| [`new-md-dialect`](#new-md-dialect) | Derive a dialect from a preset. |
| [`obsidian`](#obsidian) | Extend the GitHub preset with front matter, highlighted text and wiki links. |
| [`pandoc`](#pandoc) | Select Pandoc-style extensions including definition lists, math, containers and heading attributes. |
| [`vuepress`](#vuepress) | Extend the GitHub preset with front matter and fenced containers such as tips. |

See also [Markdown](../md.md).

## Reference

### Types and templates

#### md-dialect

```scheme def
(defstruct md-dialect
  ((tables?             : :boolean)   ; | a | b |, of GitHub
   (task-lists?         : :boolean)   ; - [x] done
   (strikethrough?      : :boolean)   ; ~~gone~~
   (autolinks?          : :boolean)   ; https://cons.io and www.cons.io, without < >
   (footnotes?          : :boolean)   ; [^note] and [^note]: text
   (containers?         : :boolean)   ; ::: tip Title ... :::, of VuePress and Pandoc
   (front-matter?       : :boolean)   ; YAML between --- lines at the start
   (raw-html?           : :boolean)   ; HTML blocks and tags, as they are
   (heading-attributes? : :boolean)   ; # Title {#id .class}
   (definition-lists?   : :boolean)   ; Term, then : definition
   (math?               : :boolean)   ; $x$ and $$x$$
   (superscript?        : :boolean)   ; x^2^
   (subscript?          : :boolean)   ; H~2~O
   (mark?               : :boolean)   ; ==marked==
   (wiki-links?         : :boolean)   ; [[Page]] and [[Page|text]]
   (smart-punctuation?  : :boolean)   ; "quotes", -- and ---, ...
   (sections?           : :boolean)   ; a section for each heading and what follows it
   (heading-ids         :? :symbol))
  final: #t)
```

See [`md-dialect`](../md.md#md-dialect) in the Markdown reference.

### Procedures

#### commonmark

```scheme def
(def commonmark
  (make-md-dialect #f #f #f #f #f #f #f #t #f #f #f #f #f #f #f #f #f #f))
```

Use the CommonMark baseline, including raw HTML, with optional extensions
disabled.

#### gerbil-docs

```scheme def
(def gerbil-docs
  (new-md-dialect base: vuepress heading-attributes?: #t sections?: #t))
```

Parse Gerbil documentation with VuePress extensions, explicit heading attributes
and nested sections.

#### gfm

```scheme def
(def gfm
  (new-md-dialect base: commonmark tables?: #t task-lists?: #t strikethrough?: #t
              autolinks?: #t footnotes?: #t math?: #t heading-ids: 'github))
```

Enable GitHub-style tables, task lists, strikethrough, autolinks and heading
identifiers, plus footnotes and math.

#### markdown-extra

```scheme def
(def markdown-extra
  (new-md-dialect base: commonmark tables?: #t footnotes?: #t heading-attributes?: #t
              definition-lists?: #t heading-ids: 'github))
```

Enable Markdown Extra features including tables, footnotes, definition lists and
heading attributes.

#### new-md-dialect

```scheme def
(def (new-md-dialect base: (base #f)
                     tables?: (tables? (void))
                     task-lists?: (task-lists? (void))
                     strikethrough?: (strikethrough? (void))
                     autolinks?: (autolinks? (void))
                     footnotes?: (footnotes? (void))
                     containers?: (containers? (void))
                     front-matter?: (front-matter? (void))
                     raw-html?: (raw-html? (void))
                     heading-attributes?: (heading-attributes? (void))
                     definition-lists?: (definition-lists? (void))
                     math?: (math? (void))
                     superscript?: (superscript? (void))
                     subscript?: (subscript? (void))
                     mark?: (mark? (void))
                     wiki-links?: (wiki-links? (void))
                     smart-punctuation?: (smart-punctuation? (void))
                     sections?: (sections? (void))
                     heading-ids: (heading-ids (void))))
```

See [`new-md-dialect`](../md.md#new-md-dialect) in the Markdown reference.

#### obsidian

```scheme def
(def obsidian
  (new-md-dialect base: gfm front-matter?: #t mark?: #t wiki-links?: #t))
```

Extend the GitHub preset with front matter, highlighted text and wiki links.

#### pandoc

```scheme def
(def pandoc
  (new-md-dialect base: commonmark tables?: #t task-lists?: #t strikethrough?: #t
              footnotes?: #t containers?: #t front-matter?: #t heading-attributes?: #t
              definition-lists?: #t math?: #t superscript?: #t subscript?: #t
              smart-punctuation?: #t heading-ids: 'pandoc))
```

Select Pandoc-style extensions including definition lists, math, containers and
heading attributes.

#### vuepress

```scheme def
(def vuepress
  (new-md-dialect base: gfm containers?: #t front-matter?: #t))
```

Extend the GitHub preset with front matter and fenced containers such as tips.
