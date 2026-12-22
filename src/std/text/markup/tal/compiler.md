# Compiling TAL templates

The compiler turns a parsed template into Gerbil code. It uses the template
positions retained by the reader to associate expressions with their source.

The template text is known during expansion, while a value such as the current
user's name arrives at render time. The generated code connects those two
parts of the template.

```scheme
(import :std/text/markup/tal/compiler)
```

## Exports

| Binding | Description |
| --- | --- |
| [`compile-tal-template`](#compile-tal-template) | Compile a parsed template into Gerbil code that evaluates directives and emits the resulting markup. |

See also [TAL: the Template Attribute Language](../tal.md).

## Reference

### Procedures

#### compile-tal-template

```scheme def
(def (compile-tal-template (template :- TALTemplate)
                           (fail     :- :procedure)
                           (user     :- :procedure))
  => List)
```

Compile a parsed template into Gerbil code that evaluates directives and emits the
resulting markup.
