# Rendering TAL templates

Compiled templates use these operations to evaluate directives, escape
values and emit the result to the active output port.

The same compiled template can render many pages. Each invocation supplies
fresh data and directs the result to the output selected for that invocation.

```scheme
(import :std/text/markup/tal/runtime)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`tal-on-error-scope`](#tal-on-error-scope) | Save the output position and run the error handler from that position if the body fails. |
| [`tal-scope`](#tal-scope) | Save the output position so a failing nested render can discard its partial output. |
| [`tal-user`](#tal-user) | Evaluate a user expression, drain its printed output into the render buffer and return its value. |
| [`current-tal-output-port`](#current-tal-output-port) | Select the destination. |
| [`current-tal-switch`](#current-tal-switch) | Dynamic state of the innermost switch, including whether a case has already matched. |
| [`current-tal:on-error`](#current-talon-error) | Select an error handler. |
| [`make-tal-repeat`](#make-tal-repeat) | Initialize the iteration state for a repeated template fragment. |
| [`repeat-end?`](#repeat-end) | Test whether the current iteration is the last. |
| [`repeat-even?`](#repeat-even) | Test whether the zero-based iteration index is even. |
| [`repeat-index`](#repeat-index) | Return the current zero-based iteration position. |
| [`repeat-Letter`](#repeat-letter) | Format the repetition number as an uppercase alphabetic label. |
| [`repeat-letter`](#repeat-letter-binding) | Format the repetition number as a lowercase alphabetic label. |
| [`repeat-number`](#repeat-number) | Return the one-based iteration number for display. |
| [`repeat-odd?`](#repeat-odd) | Test whether the zero-based iteration index is odd. |
| [`repeat-Roman`](#repeat-roman) | Format the repetition number in uppercase Roman numerals. |
| [`repeat-roman`](#repeat-roman-binding) | Format the repetition number in lowercase Roman numerals. |
| [`repeat-start?`](#repeat-start) | Test whether this is the first iteration. |
| [`tal-case-else?`](#tal-case-else) | Select the fallback branch when no earlier case matched the active switch. |
| [`tal-case?`](#tal-case) | Match the value against the current switch and remember the first successful case. |
| [`tal-emit-as-is!`](#tal-emit-as-is) | Write a byte vector directly or emit the value as text without HTML escaping. |
| [`tal-emit-as-is-raw-text!`](#tal-emit-as-is-raw-text) | Emit an as-is value in the raw text context of its containing element. |
| [`tal-emit-attribute!`](#tal-emit-attribute) | Write the attribute with the escaping required for its value. |
| [`tal-emit-bytes!`](#tal-emit-bytes) | Append pre-encoded template bytes to the render buffer. |
| [`tal-emit-raw!`](#tal-emit-raw) | Emit the value as with `tal-emit-as-is!`, also suppressing `#!void` and `default:`. |
| [`tal-emit-raw-text!`](#tal-emit-raw-text) | Write text in a raw text element after checking its end-tag rules. |
| [`tal-emit-text!`](#tal-emit-text) | Convert the value to text and escape it for HTML. |
| [`tal-render-template`](#tal-render-template) | Run the compiled template in a render context and deliver its output. |
| [`tal-repeat-item`](#tal-repeat-item) | Return the item at the current iteration position. |
| [`tal-repeat-next!`](#tal-repeat-next) | Advance the repetition state and report whether another item is available. |
| [`tal:write`](#talwrite) | Write a template value. |

See also [TAL: the Template Attribute Language](../tal.md).

## Reference

### Macros

#### tal-on-error-scope

```scheme def
(tal-on-error-scope r err body handler)
```

Save the output position and run the error handler from that position if the body
fails.

#### tal-scope

```scheme def
(tal-scope r body ...)
```

Save the output position so a failing nested render can discard its partial
output.

#### tal-user

```scheme def
(tal-user r expr)
```

Evaluate a user expression, drain its printed output into the render buffer and
return its value.

### Procedures

#### current-tal-output-port

```scheme def
(current-tal-output-port)
(current-tal-output-port value)
```

See [`current-tal-output-port`](../tal.md#current-tal-output-port) in the TAL: the Template Attribute Language reference.

#### current-tal-switch

```scheme def
(current-tal-switch)
(current-tal-switch value)
```

Dynamic state of the innermost switch, including whether a case has already
matched.

#### current-tal:on-error

See [`current-tal:on-error`](../tal.md#current-talon-error) in the TAL: the Template Attribute Language reference.

#### make-tal-repeat

```scheme def
(def (make-tal-repeat (seq : :t))
  => TALRepeat)
```

Initialize the iteration state for a repeated template fragment.

#### repeat-end?

```scheme def
(def (repeat-end? (r :- TALRepeat))
  => :boolean)
```

Test whether the current iteration is the last.

#### repeat-even?

```scheme def
(def (repeat-even? (r :- TALRepeat))
  => :boolean)
```

Test whether the zero-based iteration index is even.

#### repeat-index

```scheme def
(def (repeat-index (r :- TALRepeat))
  => :fixnum)
```

Return the current zero-based iteration position.

#### repeat-Letter

```scheme def
(def (repeat-Letter (r :- TALRepeat))
  => :string)
```

Format the repetition number as an uppercase alphabetic label.

#### repeat-letter {#repeat-letter-binding}

```scheme def
(def (repeat-letter (r :- TALRepeat))
  => :string)
```

Format the repetition number as a lowercase alphabetic label.

#### repeat-number

```scheme def
(def (repeat-number (r :- TALRepeat))
  => :fixnum)
```

Return the one-based iteration number for display.

#### repeat-odd?

```scheme def
(def (repeat-odd? (r :- TALRepeat))
  => :boolean)
```

Test whether the zero-based iteration index is odd.

#### repeat-Roman

```scheme def
(def (repeat-Roman (r :- TALRepeat))
  => :string)
```

Format the repetition number in uppercase Roman numerals.

#### repeat-roman {#repeat-roman-binding}

```scheme def
(def (repeat-roman (r :- TALRepeat))
  => :string)
```

Format the repetition number in lowercase Roman numerals.

#### repeat-start?

```scheme def
(def (repeat-start? (r :- TALRepeat))
  => :boolean)
```

Test whether this is the first iteration.

#### tal-case-else?

```scheme def
(def (tal-case-else?)
  => :boolean)
```

Select the fallback branch when no earlier case matched the active switch.

#### tal-case?

```scheme def
(def (tal-case? (value : :t))
  => :boolean)
```

Match the value against the current switch and remember the first successful case.

#### tal-emit-as-is!

```scheme def
(def (tal-emit-as-is! (r     :- TALRender)
                      (value :- :t))
  => :void)
```

Write a byte vector directly or emit the value as text without HTML escaping. A
value of `#f` emits nothing.

#### tal-emit-as-is-raw-text!

```scheme def
(def (tal-emit-as-is-raw-text! (r         :- TALRender)
                               (local     :- :string)
                               (script?   :- :boolean)
                               (noscript? :- :boolean)
                               (value     :- :t))
  => :void)
```

Emit an as-is value in the raw text context of its containing element.

#### tal-emit-attribute!

```scheme def
(def (tal-emit-attribute! (r       :- TALRender)
                          (prefix  :- :u8vector)
                          (default :? :u8vector)
                          (value   :- :t))
  => :void)
```

Write the attribute with the escaping required for its value.

#### tal-emit-bytes!

```scheme def
(def (tal-emit-bytes! (r     :- TALRender)
                      (bytes :- :u8vector))
  => :void)
```

Append pre-encoded template bytes to the render buffer.

#### tal-emit-raw!

```scheme def
(def (tal-emit-raw! (r     :- TALRender)
                    (value :- :t))
  => :void)
```

Emit the value as with `tal-emit-as-is!`, also suppressing `#!void` and
`default:`.

#### tal-emit-raw-text!

```scheme def
(def (tal-emit-raw-text! (r         :- TALRender)
                         (local     :- :string)
                         (script?   :- :boolean)
                         (noscript? :- :boolean)
                         (value     :- :t))
  => :void)
```

Write text in a raw text element after checking its end-tag rules.

#### tal-emit-text!

```scheme def
(def (tal-emit-text! (r     :- TALRender)
                     (value :- :t))
  => :void)
```

Convert the value to text and escape it for HTML. A value of `#f` emits nothing.

#### tal-render-template

```scheme def
(def (tal-render-template (body :- :procedure))
  => :void)
```

Run the compiled template in a render context and deliver its output.

#### tal-repeat-item

```scheme def
(def (tal-repeat-item (r :- TALRepeat))
  => :t)
```

Return the item at the current iteration position.

#### tal-repeat-next!

```scheme def
(def (tal-repeat-next! (r :- TALRepeat))
  => :boolean)
```

Advance the repetition state and report whether another item is available.

#### tal:write

```scheme def
(def (tal:write (thing : :t))
  => :string)
```

See [`tal:write`](../tal.md#talwrite) in the TAL: the Template Attribute Language reference.
