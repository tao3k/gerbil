# Legacy HTML to SXML parser

This compatibility parser reads HTML as nested SXML lists. Use it when the
next operation expects that representation, for example when running an
existing [SXPath query](../sxpath.md).

For new transformations, the [HTML reader](../../html/reader.md) produces
typed nodes and supports both complete pages and fragments.

```scheme
(import :std/text/markup/sxml/html/parser)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`default-html->sxml-plist`](#default-html-sxml-plist) | Default parser options used by `html->sxml`. |
| [`html-character-escapes`](#html-character-escapes) | Map characters to their default HTML escapes. |
| [`html->sxml`](#html-sxml) | Read HTML into the list representation used by the SXML procedures. |
| [`html-escape`](#html-escape) | Escape a string for HTML output. |
| [`html-strip`](#html-strip) | The HTML parser’s tag-stripping operation. |
| [`make-html-parser`](#make-html-parser) | Construct a parser that converts HTML input into SXML using the supplied options. |
| [`sxml->html`](#sxml-html) | Render SXML as HTML. |

See also [HTML: Hyper Text Markup Language Module](../html.md).

## Reference

### Constants

#### default-html->sxml-plist

```scheme def
default-html->sxml-plist
```

Default parser options used by `html->sxml`.

#### html-character-escapes

See [`html-character-escapes`](../html.md#html-character-escapes) in the HTML: Hyper Text Markup Language Module reference.

### Procedures

#### html->sxml

```scheme def
(def (html->sxml
      port-or-string
      start: (start (pgetq start: default-html->sxml-plist))
      end: (end (pgetq end: default-html->sxml-plist))
      decl: (decl (pgetq decl: default-html->sxml-plist))
      process: (process (pgetq process: default-html->sxml-plist))
      comment: (comment (pgetq comment: default-html->sxml-plist))
      text: (text (pgetq text: default-html->sxml-plist))
      entity: (entity #f) entities: (entities *default-entities*)
      tag-levels: (tag-levels *tag-levels*)
      unnestables: (unnestables *unnestables*)
      bodyless: (bodyless (current-html-void-tags))
      literals: (literals (current-html-raw-tags))
      terminators: (terminators *terminators*)))
```

Read HTML into the list representation used by the SXML procedures.

#### html-escape

```scheme def
(def (html-escape str (port #f) escapes: (esc #f)))
```

See [`html-escape`](../html.md#html-escape) in the HTML: Hyper Text Markup Language Module reference.

#### html-strip

```scheme def
(define (html-strip . o))
```

The HTML parser’s tag-stripping operation.

#### make-html-parser

```scheme def
(def (make-html-parser
      start: (start #f) end: (end #f) text: (text #f) comment: (comment #f)
      decl: (decl #f) process: (process #f) entity: (entity #f)
      entities: (entities *default-entities*)
      tag-levels: (tag-levels *tag-levels*)
      unnestables: (unnestables *unnestables*)
      bodyless: (bodyless (current-html-void-tags))
      literals: (literals (current-html-raw-tags))
      terminators: (terminators *terminators*)))
```

Construct a parser that converts HTML input into SXML using the supplied options.

#### sxml->html

```scheme def
(def (sxml->html sxml (port #f)))
```

See [`sxml->html`](../html.md#sxml-html) in the HTML: Hyper Text Markup Language Module reference.
