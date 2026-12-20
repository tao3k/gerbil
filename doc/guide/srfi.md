# SRFI compatibility

[gerbil-srfi](https://git.cons.io/mighty-gerbils/gerbil-srfi) packages
the Scheme Requests for Implementation libraries separately from the
v0.19 distribution. Its [library index](https://git.cons.io/mighty-gerbils/gerbil-srfi#library-index)
links each supported number to the specification and its implementation.

```sh
gerbil pkg install git.cons.io/mighty-gerbils/gerbil-srfi
```

In a Gerbil module, import the operations you need by number.

```scheme
(import (only-in :srfi/1 iota fold))
(displayln (fold + 0 (iota 7)))  ; 21
```

The [R7RS prelude](./r7rs.md) depends on this package. In a Scheme
program use `(import (only (srfi 1) iota fold))` for the same bindings.
Component libraries follow the same convention. For example,
`(srfi 160 u8)` names `:srfi/160/u8`.

Some of the same operations are available in the
prelude or in the standard library. For instance, the introduction
uses `cut` directly and imports `:std/iter` for iteration.

When porting an older application, use the [earlier module index](../reference/srfi/)
to identify the SRFI a binding came from. The [SRFI repository](https://srfi.schemers.org/)
contains the specifications.
