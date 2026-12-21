# The markup languages: notes for agents

The top [AGENTS.md](../../../../AGENTS.md) and [src/std/AGENTS.md](../../AGENTS.md) apply too.
[base/README.md](base/README.md) documents the hierarchy, the passes, the dialects of Markdown
and the renderer; read it first. The documentation site that uses these is in
[doc/AGENTS.md](../../../../doc/AGENTS.md).

## Decisions

Don't reopen these without asking.

- `base/` has what all the markup languages share: the classes of the nodes (`base/ast.ss`),
  the passes over a document (`base/document.ss`), the text helpers (`base/text.ss`) and the
  HTML renderer (`base/render.ss`). There is no markup language named "base", so the name
  can't clash. `markup/html.ss` is the HTML parser, so the renderer isn't named after HTML.
- Nothing in `base/` mentions a language. Each language has a final subclass of each kind,
  named with its prefix and in its own directory: `djot-paragraph`, `md-paragraph`, and later
  `org-paragraph` in `org/ast.ss`. The same thing has the same place, name and type in each.
- Djot and Markdown are siblings, not one under the other; they share the renderer.
- Make nodes with the constructors of the language (`make-md-heading`); test and read them with
  the `markup-` names (`markup-heading?`); extend through the language's own class.
- The Markdown parser should read just about every dialect, so its extensions are switches in
  `md/dialect.ss`, with presets (`commonmark`, `gfm`, `vuepress`, `pandoc`, `markdown-extra`,
  `obsidian`, `gerbil-docs`). Heading ids are GitHub's by default.
- Parsers use `:std/text/parsec` where they can (Markdown's inlines do; its blocks go line by
  line). Djot's parser is hand-written.

## Traps

- Accessors of inherited slots exist under the subclass's name too (`djot-document-references`
  comes from `markup-document`); defining them again is a rebind conflict.
- `(.or a b)` takes exactly two parsers; use `.choice` for more.
- The typed compiler rejects returns it can't verify: type the loop variables of a named let,
  or cast with `(: expr :type)`. `char-whitespace?` is untyped, and `memv` returns a list.
- Compile with `make stdlib`; `gxc` on one file into `/tmp` resolves imports against stale
  copies in `build/lib`.
- Tests: `./build.sh test std/text/markup/md-test.ss`, `djot-test.ss` and
  `djot/conformance-test.ss`.
