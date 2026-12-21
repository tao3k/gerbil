# String Templates

::: tip To use the bindings from this module:
``` scheme
(import :std/text/template)
```
:::

## write-template
``` scheme
(write-template writer template key: value ...) -> string | void

  writer   := #f | #t | output port | BufferedWriter
  template := string
  key      := keyword naming a template variable
  value    := string
```

Writes *template* to *writer*, replacing each `${name}` with the value given
for the keyword `name:`. If a keyword is given more than once, the last value
wins. Values must be strings.

A backslash escapes the next character: `\$` writes a literal `$`, so `\${x}`
writes `${x}`. A `$` that is not followed by `{` is written as is.

*writer* follows the convention of `:std/io` buffered writers: `#f` returns
the result as a string, `#t` writes to `(current-output-port)`, and a port or
`BufferedWriter` is written to directly.

An undefined variable, an unterminated `${`, or a trailing `\` raise an error.

In v0.18 this was `(apply-template template args ...)`; it is now
`(write-template #t template args ...)`.

::: tip Examples:
``` scheme
> (write-template #f "The quick ${color} fox jumped over the lazy ${adversary}"
                  color: "brown" adversary: "dog")
"The quick brown fox jumped over the lazy dog"
> (write-template #t "${a}+${a}\n" a: "1")
1+1
> (write-template #f "\\${x} costs $5" x: "y")
"${x} costs $5"
> (write-template #f "${y}")
*** ERROR IN "text/template.ss"@59.35-59.50 [BUG]: BUG: undefined template variable
--- irritants: 'apply-template "${y}" "y"
```
:::
