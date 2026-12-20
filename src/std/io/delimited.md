# Delimited input

`:std/io/delimited` constructs bounded reader views and exposes their unread byte
budget. Its procedures are re-exported by `:std/io`. The independent `Delimited`
mixin is defined in `:std/io/interface/base` and re-exported by `:std/io/interface`
and `:std/io`.

## Exports

| Export | Reference |
| --- | --- |
| `delimit-reader` | [Reader delimiter](#delimit-reader) |
| `delimit-buffered-reader` | [Buffered delimiter](#delimit-buffered-reader) |
| `delimited-remaining` | [Remaining budget](#delimited-remaining) |

## Consumption and availability

A delimiter's remaining count starts at its limit and decreases by bytes actually
consumed. Premature underlying EOF leaves a positive count. Put-back operations on
buffered delimiters increase the count again; peeking leaves it unchanged. Nested
views maintain their own counts and update their parent through ordinary reads,
skips, and put-back operations.

This count is the delimiter's budget, not buffered availability or the underlying
source's length. Zero means the declared limit has been consumed; it does not imply
that the underlying source is at EOF. Code that requires a complete stream must
check that boundary separately. Remaining does no I/O and does not establish that
a view is still usable after close or its owner's lifetime ends.

## Reference

### Delimited

Independent mixin with `(remaining) => :integer`. Implemented separately by plain
`delimited-reader`, buffered `delimited-input-buffer`, and message-reader
`message-delimited-view` instances, so their Reader/BufferedReader views can be
cast to Delimited without inheriting it into every reader interface.

```scheme
(using ((input (delimit-reader source size) : Reader)
        (bound (Delimited input) : Delimited))
  (io-copy! input destination)
  (unless (zero? (bound.remaining))
    (error "incomplete input")))
```

The mixin owns no additional resource and introduces no close method.

### delimit-reader

`(delimit-reader reader limit) => Reader` bounds reads to a nonnegative integer
limit. The returned reader also implements Delimited and DetachableBuffer. Closing
it closes the source; detaching skips unread input. Limits can exceed fixnum range.

### delimit-buffered-reader

`(delimit-buffered-reader reader limit) => BufferedReader` constructs a buffered
view over a supported buffered input. It also implements Delimited. The ordinary
`BufferedReader.delimit` methods return Delimited instances too, including message
reader delimiters. Message views retain their existing borrowed lifetime and no-op
close behavior.

### delimited-remaining

`(delimited-remaining object) => :integer` calls `Delimited.remaining` through
`defcall-interface-method`. It accepts a supporting object or an interface view
without requiring the caller to construct a separate Delimited wrapper.
