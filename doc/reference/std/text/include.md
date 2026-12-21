# Including Text Files

In v0.19 this moved from `:std/misc/text`.

::: tip To use the bindings from this module:
``` scheme
(import :std/text/include)
```
:::

## include-text
``` scheme
(include-text path) -> string

  path := string literal; a file path, relative to the including source file
```

Macro that expands to the contents of the file at *path*, read at compile
time, as a string literal. A relative *path* is resolved against the directory
of the source file that uses the macro.

::: tip Examples:
``` scheme
;; minimal.vert, next to the source file:
;; #version 420 core
;;
;; void main(void)
;; {
;;     gl_Position = gl_Vertex;
;; }
(def vert-shader-src (include-text "minimal.vert"))

> vert-shader-src
"#version 420 core\n\nvoid main(void)\n{\n    gl_Position = gl_Vertex;\n}\n"
```
:::
