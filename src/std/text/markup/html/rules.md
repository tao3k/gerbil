# HTML tree rules

The builder consults these predicates and adjustments when choosing how to
process a token. The rules depend on the open elements and the namespace of
the current element.

The same tag name can have different consequences in a table, a paragraph or
embedded SVG. Look here for the categories of elements that share a tree
construction rule.

```scheme
(import :std/text/markup/html/rules)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`button-scope`](#button-scope) | Constant `10` |
| [`class-frameset`](#class-frameset) | Constant `128` |
| [`class-newline`](#class-newline) | Constant `32` |
| [`class-noscript`](#class-noscript) | Constant `64` |
| [`class-plaintext`](#class-plaintext) | Constant `16` |
| [`class-raw`](#class-raw) | Constant `2` |
| [`class-rcdata`](#class-rcdata) | Constant `8` |
| [`class-script`](#class-script) | Constant `4` |
| [`class-template`](#class-template) | Constant `256` |
| [`class-void`](#class-void) | Constant `1` |
| [`context-annotation`](#context-annotation) | Constant `4` |
| [`context-free`](#context-free) | Constant `-1` |
| [`context-html`](#context-html) | Constant `0` |
| [`context-svg`](#context-svg) | Constant `1` |
| [`context-text-point`](#context-text-point) | Constant `3` |
| [`flag-button-scope`](#flag-button-scope) | Constant `8` |
| [`flag-cell`](#flag-cell) | Constant `2048` |
| [`flag-foster`](#flag-foster) | Constant `512` |
| [`flag-heading`](#flag-heading) | Constant `1024` |
| [`flag-html-point`](#flag-html-point) | Constant `256` |
| [`flag-implied`](#flag-implied) | Constant `32` |
| [`flag-list-scope`](#flag-list-scope) | Constant `4` |
| [`flag-scope`](#flag-scope) | Constant `2` |
| [`flag-section`](#flag-section) | Constant `4096` |
| [`flag-special`](#flag-special) | Constant `1` |
| [`flag-table-scope`](#flag-table-scope) | Constant `16` |
| [`flag-text-point`](#flag-text-point) | Constant `128` |
| [`flag-thorough`](#flag-thorough) | Constant `64` |
| [`html-state-cdata`](#html-state-cdata) | Constant `5` |
| [`html-state-data`](#html-state-data) | Constant `0` |
| [`html-state-plaintext`](#html-state-plaintext) | Constant `4` |
| [`html-state-rawtext`](#html-state-rawtext) | Constant `2` |
| [`html-state-rcdata`](#html-state-rcdata) | Constant `1` |
| [`html-state-script-data`](#html-state-script-data) | Constant `3` |
| [`list-scope`](#list-scope) | Constant `6` |
| [`mathml-namespace-uri`](#mathml-namespace-uri) | Constant `"http://www.w3.org/1998/Math/MathML"` |
| [`ns-html`](#ns-html) | Constant `0` |
| [`ns-mathml`](#ns-mathml) | Constant `2` |
| [`ns-svg`](#ns-svg) | Constant `1` |
| [`svg-namespace-uri`](#svg-namespace-uri) | Constant `"http://www.w3.org/2000/svg"` |
| [`xlink-namespace-uri`](#xlink-namespace-uri) | Constant `"http://www.w3.org/1999/xlink"` |
| [`foreign-attribute-names`](#foreign-attribute-names) | Look up adjusted attribute names for elements in foreign namespaces. |
| [`child-context`](#child-context) | Select the parsing context for child tags, including SVG and MathML. |
| [`adjusted-element-local`](#adjusted-element-local) | Recover a folded tag's local spelling, including mixed-case SVG names. |
| [`adjusted-foreign-attribute-name`](#adjusted-foreign-attribute-name) | Map a folded foreign attribute name to the qualified name the parser would assign. |
| [`ascii-ci-prefix?`](#ascii-ci-prefix) | Test whether the string starts with the prefix, ignoring ASCII letter case. |
| [`ascii-ci=?`](#ascii-ci) | Compare two strings ignoring differences between ASCII upper and lower case. |
| [`ascii-downcase`](#ascii-downcase) | Lowercase ASCII letters while leaving other characters unchanged. |
| [`ascii-upper-in?`](#ascii-upper-in) | Test whether the string contains an ASCII capital letter. |
| [`atom-vector`](#atom-vector) | Index the supplied entries by numeric name atom, filling unlisted positions with the given default. |
| [`cdata-allowed?`](#cdata-allowed) | Check whether the current namespace permits a CDATA section. |
| [`class-has?`](#class-has) | Test whether a classification bit is present in the element class. |
| [`class-tokenizer-state`](#class-tokenizer-state) | Choose the tokenizer state for the element's contents, accounting for scripting in `noscript`. |
| [`element-class-of-atom`](#element-class-of-atom) | Classify an element from its interned name so the parser can select its content rules. |
| [`element-class-of-name`](#element-class-of-name) | Classify an element from its name spelling for use by the writer. |
| [`element-flags`](#element-flags) | Look up the element's parsing flags in its namespace. |
| [`element-local-round-trips?`](#element-local-round-trips) | Check whether serializing and reparsing the local name preserves its spelling. |
| [`font-breakout-attribute-atom?`](#font-breakout-attribute-atom) | Recognize a `font` attribute that causes the parser to leave foreign content. |
| [`font-breakout-attributes?`](#font-breakout-attributes) | Check whether the `font` attributes require the parser to return to HTML handling. |
| [`foreign-attribute-local-round-trips?`](#foreign-attribute-local-round-trips) | Check that a foreign attribute survives folding and namespace adjustment with its original local name. |
| [`foreign-breakout-atom?`](#foreign-breakout-atom) | Test an interned start tag for the rule that exits foreign content. |
| [`foreign-breakout-name?`](#foreign-breakout-name) | Apply the foreign content breakout rule to a tag name. |
| [`foreign-flags`](#foreign-flags) | Return the tree construction flags for an element in a foreign namespace. |
| [`html-attribute-name?`](#html-attribute-name) | Check whether the string can be emitted as an HTML attribute name. |
| [`html-doctype-id-ok?`](#html-doctype-id-ok) | Check whether the doctype identifier can be written in the required quoted form. |
| [`html-doctype-name-ok?`](#html-doctype-name-ok) | Check whether the doctype name survives HTML tokenization. |
| [`html-element-flags`](#html-element-flags) | Look up the parsing flags for an HTML element by name atom. |
| [`html-element-renamed?`](#html-element-renamed) | Recognize `image`, which the HTML tree builder can rename to `img`. |
| [`html-space-code?`](#html-space-code) | Recognize a character code classified as whitespace by HTML. |
| [`html-space-string?`](#html-space-string) | Test whether every character in the string is HTML whitespace. |
| [`html-special-element?`](#html-special-element) | Check the special-element flag used by the tree builder when processing open elements. |
| [`html-tag-name?`](#html-tag-name) | Check the syntax of a name before using it as an HTML tag. |
| [`known-name`](#known-name) | Retrieve the shared name object associated with a known HTML atom. |
| [`namespace-code`](#namespace-code) | Map a namespace URI to the internal code used by the tokenizer and builder. |
| [`namespace-uri`](#namespace-uri) | Return the namespace URI corresponding to an internal code. |
| [`newline-first?`](#newline-first) | Check whether the first child begins with a newline that the parser could discard. |
| [`noscript-data-ok?`](#noscript-data-ok) | Reject text containing a possible `noscript` end tag, ignoring ASCII case. |
| [`p-in-button-scope-after`](#p-in-button-scope-after) | Update whether a paragraph remains in button scope after entering an element. |
| [`pi-target-code?`](#pi-target-code) | Test whether a character code is allowed at the given position in a processing instruction target. |
| [`raw-text-ends?`](#raw-text-ends) | Check that raw text reaches its intended end tag. |
| [`reserved-pi-target?`](#reserved-pi-target) | Recognize the reserved targets `xml` and `xml-stylesheet` regardless of ASCII case. |
| [`script-text-ends?`](#script-text-ends) | Check that the script tokenizer will recognize the appended closing tag at the intended boundary. |
| [`start-tag-closes-p?`](#start-tag-closes-p) | Decide whether the incoming tag implicitly ends an open paragraph in the current parsing mode. |
| [`start-tag-namespace`](#start-tag-namespace) | Select the namespace of an incoming start tag from the parent context and the tag name. |
| [`written-attribute-name`](#written-attribute-name) | Choose the serialized spelling of an attribute from its own namespace and that of its element. |

See also [HTML](../html.md).

## Reference

### Constants

The `class-` bits describe elements, the `flag-` bits guide tree construction,
and the `html-state-` values select tokenizer states. Namespace identifiers
and context identifiers are separate sets of values.

#### button-scope

```scheme def
(defconst button-scope 10)
```

Combine the ordinary scope boundaries with the boundary introduced by a button.

#### class-frameset

```scheme def
(defconst class-frameset 128)
```

Identify a frameset element when determining which child tags the parser accepts.

#### class-newline

```scheme def
(defconst class-newline 32)
```

Mark elements for which the parser drops one initial newline.

#### class-noscript

```scheme def
(defconst class-noscript 64)
```

Select the handling of `noscript` according to the scripting flag.

#### class-plaintext

```scheme def
(defconst class-plaintext 16)
```

Switch to plain text for the rest of the input.

#### class-raw

```scheme def
(defconst class-raw 2)
```

Read raw text until the matching end tag.

#### class-rcdata

```scheme def
(defconst class-rcdata 8)
```

Read text and character references until the matching end tag.

#### class-script

```scheme def
(defconst class-script 4)
```

Select script data handling, including script escape sequences.

#### class-template

```scheme def
(defconst class-template 256)
```

Identify a template element when determining how to process its contents.

#### class-void

```scheme def
(defconst class-void 1)
```

Mark elements that have neither children nor an end tag.

#### context-annotation

```scheme def
(defconst context-annotation 4)
```

Represent a MathML `annotation-xml` element that is not an HTML integration point.

#### context-free

```scheme def
(defconst context-free -1)
```

Allow any namespace at the root of a fragment.

#### context-html

```scheme def
(defconst context-html 0)
```

Process children as HTML, switching namespaces for `svg` and `math`.

#### context-svg

```scheme def
(defconst context-svg 1)
```

Process children in the SVG namespace.

#### context-text-point

```scheme def
(defconst context-text-point 3)
```

Apply the child rules for a MathML text integration point.

#### flag-button-scope

```scheme def
(defconst flag-button-scope 8)
```

Mark a button as a boundary when testing for an element in button scope.

#### flag-cell

```scheme def
(defconst flag-cell 2048)
```

Identify a `td` or `th` table cell.

#### flag-foster

```scheme def
(defconst flag-foster 512)
```

Mark table elements for which the tree builder may move content outside the table.

#### flag-heading

```scheme def
(defconst flag-heading 1024)
```

Identify a heading from `h1` through `h6`.

#### flag-html-point

```scheme def
(defconst flag-html-point 256)
```

Identify a foreign element whose children can be parsed as HTML.

#### flag-implied

```scheme def
(defconst flag-implied 32)
```

Mark an element that can be closed by an implied end tag.

#### flag-list-scope

```scheme def
(defconst flag-list-scope 4)
```

Mark an `ol` or `ul` boundary for the list item scope test.

#### flag-scope

```scheme def
(defconst flag-scope 2)
```

Stop an ordinary scope search at this element.

#### flag-section

```scheme def
(defconst flag-section 4096)
```

Identify a `tbody`, `tfoot` or `thead` section.

#### flag-special

```scheme def
(defconst flag-special 1)
```

Identify an element in the HTML tree builder’s special category.

#### flag-table-scope

```scheme def
(defconst flag-table-scope 16)
```

Stop a table scope search at `html`, `table` or `template`.

#### flag-text-point

```scheme def
(defconst flag-text-point 128)
```

Identify a MathML text integration point.

#### flag-thorough

```scheme def
(defconst flag-thorough 64)
```

Mark an element for the thorough form of implied end tag generation.

#### html-state-cdata

```scheme def
(defconst html-state-cdata 5)
```

Read a CDATA section in foreign content.

#### html-state-data

```scheme def
(defconst html-state-data 0)
```

Recognize markup and character references in ordinary HTML text.

#### html-state-plaintext

```scheme def
(defconst html-state-plaintext 4)
```

Treat all remaining input as text.

#### html-state-rawtext

```scheme def
(defconst html-state-rawtext 2)
```

Recognize the matching end tag while treating character references literally.

#### html-state-rcdata

```scheme def
(defconst html-state-rcdata 1)
```

Recognize character references and the matching end tag in text.

#### html-state-script-data

```scheme def
(defconst html-state-script-data 3)
```

Use the tokenizer’s script data rules.

#### list-scope

```scheme def
(defconst list-scope 6)
```

Combine the ordinary scope boundaries with those introduced by ordered and unordered lists.

#### mathml-namespace-uri

```scheme def
(def mathml-namespace-uri "http://www.w3.org/1998/Math/MathML")
```

Namespace URI used for MathML elements in an HTML tree.

#### ns-html

```scheme def
(defconst ns-html 0)
```

Select HTML namespace rules for an element.

#### ns-mathml

```scheme def
(defconst ns-mathml 2)
```

Select MathML namespace rules for an element.

#### ns-svg

```scheme def
(defconst ns-svg 1)
```

Select SVG namespace rules for an element.

#### svg-namespace-uri

```scheme def
(def svg-namespace-uri "http://www.w3.org/2000/svg")
```

Namespace URI used for SVG elements in an HTML tree.

#### xlink-namespace-uri

```scheme def
(def xlink-namespace-uri "http://www.w3.org/1999/xlink")
```

Namespace URI assigned to qualified XLink attributes such as `xlink:href`.

#### foreign-attribute-names

```scheme def
foreign-attribute-names
```

Look up adjusted attribute names for elements in foreign namespaces.

### Macros

#### child-context

```scheme def
(child-context ns local encoding)
```

Determine the parsing context for child tags, taking integration points in SVG and
MathML into account.

### Procedures

#### adjusted-element-local

```scheme def
(def (adjusted-element-local (ns     :- :fixnum)
                             (folded :- :string))
  => :string)
```

Recover the local spelling used by the tree builder after folding a tag name,
including mixed-case SVG names.

#### adjusted-foreign-attribute-name

```scheme def
(def (adjusted-foreign-attribute-name (ns     :- :fixnum)
                                      (folded :- :string))
  => (Maybe XMLName))
```

Map a folded foreign attribute name to the qualified name the parser would assign.

#### ascii-ci-prefix?

```scheme def
(def (ascii-ci-prefix? (prefix :- :string)
                       (str    :- :string))
  => :boolean)
```

Test whether the string starts with the prefix, ignoring ASCII letter case.

#### ascii-ci=?

```scheme def
(def (ascii-ci=? (a :- :string)
                 (b :- :string))
  => :boolean)
```

Compare two strings ignoring differences between ASCII upper and lower case.

#### ascii-downcase

```scheme def
(def (ascii-downcase (str : :string))
  => :string)
```

Lowercase ASCII letters while leaving other characters unchanged.

#### ascii-upper-in?

```scheme def
(def (ascii-upper-in? (str :- :string))
  => :boolean)
```

Test whether the string contains an ASCII capital letter.

#### atom-vector

```scheme def
(def (atom-vector (entries :- List)
                  (absent  :- :t := 0))
  => :vector)
```

Index the supplied entries by numeric name atom, filling unlisted positions with
the given default.

#### cdata-allowed?

```scheme def
(definline (cdata-allowed? (ns :- :fixnum))
  => :boolean)
```

Check whether the current namespace permits a CDATA section.

#### class-has?

```scheme def
(definline (class-has? (class :- :fixnum)
                       (bit   :- :fixnum))
  => :boolean)
```

Test whether a classification bit is present in the element class.

#### class-tokenizer-state

```scheme def
(def (class-tokenizer-state (class      :- :fixnum)
                            (scripting? :- :boolean))
  => :fixnum)
```

Choose the tokenizer state for the element's contents, accounting for scripting in
`noscript`.

#### element-class-of-atom

```scheme def
(definline (element-class-of-atom (atom :- :fixnum))
  => :fixnum)
```

Classify an element from its interned name so the parser can select its content
rules.

#### element-class-of-name

```scheme def
(definline (element-class-of-name (str :- :string))
  => :fixnum)
```

Classify an element from its name spelling for use by the writer.

#### element-flags

```scheme def
(def (element-flags (ns       :- :fixnum)
                    (atom     :- :fixnum)
                    (encoding :? :string))
  => :fixnum)
```

Look up the element's parsing flags in its namespace.

#### element-local-round-trips?

```scheme def
(def (element-local-round-trips? (uri   :- :string)
                                 (local :- :string))
  => :boolean)
```

Check whether serializing and reparsing the local name preserves its spelling.

#### font-breakout-attribute-atom?

```scheme def
(definline (font-breakout-attribute-atom? (atom :- :fixnum))
  => :boolean)
```

Recognize a `font` attribute that causes the parser to leave foreign content.

#### font-breakout-attributes?

```scheme def
(def (font-breakout-attributes? (attrs :- List))
  => :boolean)
```

Check whether the `font` attributes require the parser to return to HTML handling.

#### foreign-attribute-local-round-trips?

```scheme def
(def (foreign-attribute-local-round-trips? (uri   :- :string)
                                           (local :- :string))
  => :boolean)
```

Check that a foreign attribute survives folding and namespace adjustment with its
original local name.

#### foreign-breakout-atom?

```scheme def
(definline (foreign-breakout-atom? (atom :- :fixnum))
  => :boolean)
```

Test an interned start tag for the rule that exits foreign content.

#### foreign-breakout-name?

```scheme def
(definline (foreign-breakout-name? (str :- :string))
  => :boolean)
```

Apply the foreign content breakout rule to a tag name.

#### foreign-flags

```scheme def
(def (foreign-flags (ns       :- :fixnum)
                    (local    :- :string)
                    (encoding :? :string))
  => :fixnum)
```

Return the tree construction flags for an element in a foreign namespace.

#### html-attribute-name?

```scheme def
(def (html-attribute-name? (str : :string))
  => :boolean)
```

Check whether the string can be emitted as an HTML attribute name.

#### html-doctype-id-ok?

```scheme def
(def (html-doctype-id-ok? (id :- :string))
  => :boolean)
```

Check whether the doctype identifier can be written in the required quoted form.

#### html-doctype-name-ok?

```scheme def
(def (html-doctype-name-ok? (name :- :string)
                            (ids? :- :boolean))
  => :boolean)
```

Check whether the doctype name survives HTML tokenization.

#### html-element-flags

```scheme def
(definline (html-element-flags (atom :- :fixnum))
  => :fixnum)
```

Look up the parsing flags for an HTML element by name atom.

#### html-element-renamed?

```scheme def
(definline (html-element-renamed? (local :- :string))
  => :boolean)
```

Recognize `image`, which the HTML tree builder can rename to `img`.

#### html-space-code?

```scheme def
(definline (html-space-code? (c :- :fixnum))
  => :boolean)
```

Recognize a character code classified as whitespace by HTML.

#### html-space-string?

```scheme def
(def (html-space-string? (str :- :string))
  => :boolean)
```

Test whether every character in the string is HTML whitespace.

#### html-special-element?

```scheme def
(def (html-special-element? (flags :- :fixnum))
  => :boolean)
```

Check the special-element flag used by the tree builder when processing open
elements.

#### html-tag-name?

```scheme def
(def (html-tag-name? (str : :string))
  => :boolean)
```

Check the syntax of a name before using it as an HTML tag.

#### known-name

```scheme def
(definline (known-name (atom :- :fixnum))
  => XMLName)
```

Retrieve the shared name object associated with a known HTML atom.

#### namespace-code

```scheme def
(definline (namespace-code (uri :- :string))
  => :fixnum)
```

Map a namespace URI to the internal code used by the tokenizer and builder.

#### namespace-uri

```scheme def
(def (namespace-uri (ns :- :fixnum))
  => :string)
```

Return the namespace URI corresponding to an internal code.

#### newline-first?

```scheme def
(def (newline-first? (kids :- List))
  => :boolean)
```

Check whether the first child begins with a newline that the parser could discard.

#### noscript-data-ok?

```scheme def
(def (noscript-data-ok? (data :- :string))
  => :boolean)
```

Reject text containing a possible `noscript` end tag, ignoring ASCII case.

#### p-in-button-scope-after

```scheme def
(definline (p-in-button-scope-after (ns     :- :fixnum)
                                    (atom   :- :fixnum)
                                    (flags  :- :fixnum)
                                    (below? :- :boolean))
  => :boolean)
```

Update whether a paragraph remains in button scope after entering an element.

#### pi-target-code?

```scheme def
(def (pi-target-code? (c      :- :fixnum)
                      (first? :- :boolean))
  => :boolean)
```

Test whether a character code is allowed at the given position in a processing
instruction target.

#### raw-text-ends?

```scheme def
(def (raw-text-ends? (local   :- :string)
                     (script? :- :boolean)
                     (data    :- :string))
  => :boolean)
```

Check that raw text reaches the intended end tag without closing the element
early, using script-specific rules when needed.

#### reserved-pi-target?

```scheme def
(def (reserved-pi-target? (target :- :string))
  => :boolean)
```

Recognize the reserved targets `xml` and `xml-stylesheet` regardless of ASCII
case.

#### script-text-ends?

```scheme def
(def (script-text-ends? (data :- :string))
  => :boolean)
```

Check that the script tokenizer will recognize the appended closing tag at the
intended boundary.

#### start-tag-closes-p?

```scheme def
(definline (start-tag-closes-p? (atom          :- :fixnum)
                                (quirks?       :- :boolean)
                                (form-ignored? :- :boolean))
  => :boolean)
```

Decide whether the incoming tag implicitly ends an open paragraph in the current
parsing mode.

#### start-tag-namespace

```scheme def
(definline (start-tag-namespace (context        :- :fixnum)
                                (local          :- :string)
                                (font-breakout? :- :boolean))
  => :fixnum)
```

Select the namespace of an incoming start tag from the parent context and the tag
name.

#### written-attribute-name

```scheme def
(definline (written-attribute-name (element-uri   :- :string)
                                   (uri           :- :string)
                                   (local         :- :string)
                                   (prefix        :- :string)
                                   (html-case-ok? :- :boolean))
  => (Maybe :string))
```

Choose the serialized spelling of an attribute from its own namespace and that of
its element.
