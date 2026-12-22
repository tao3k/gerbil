# Syntax errors

A useful diagnostic names the invalid construct, shows the enclosing
form and singles out the offending subform. Retain the original syntax
until after validation so the exception printer can locate it.

For example, if the third argument in a macro call must be an identifier, pass
that argument as the detail and the whole call as the enclosing form. The
diagnostic can then show both the mistake and its context.

## raise-syntax-error

`(raise-syntax-error context message form detail ...)` raises a syntax
exception. A false context requests the enclosing expansion context.
`form` and the additional details are the irritants. The exception also
captures the current expander context, marks and phase.

```scheme
(defsyntax (checked-name stx)
  (syntax-case stx ()
    ((_ name)
     (if (identifier? #'name)
       #'(quote name)
       (raise-syntax-error #f "expected an identifier" stx #'name)))))
(checked-name temperature)            ; temperature
```

Passing a number instead identifies the original argument as the detail.
Use `syntax/loc` when constructing code that another macro will validate.

## syntax-error?

`(syntax-error? obj)` recognizes a syntax exception. A source-processing
tool can use it in a `catch` clause and let unrelated exceptions propagate.
`make-syntax-error` is the underlying constructor. A transformer normally
uses `raise-syntax-error` to capture the active phase and context.
