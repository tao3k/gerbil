# Input buffer operations

The input side tracks unread bytes between refills. Prepending bytes changes
the logical input order without requiring the source to support seeking.

A parser might read a few bytes to identify a document format. Put the prefix
back before handing the reader to a decoder that expects to see the entire
document, starting with the signature.

```scheme
(import :std/io/bio/input)
```

## Exports

| Binding | Description |
| --- | --- |
| [`bio-input-available`](#bio-input-available) | Return the number of bytes between the current read position and the end of the buffered input. |
| [`bio-prepend!`](#bio-prepend) | Make room for a prefix and write it before the unread bytes. |
| [`bio-put-back`](#bio-put-back) | Arrange for the next read to see the supplied byte or sequence of bytes first. |
| [`bio-put-back-many`](#bio-put-back-many) | Prepend a sequence of bytes in reading order, retaining the unread suffix. |
| [`bio-put-back-one`](#bio-put-back-one) | Put one byte immediately before the unread input. |

See also [Buffered byte streams](../bio.md).

## Reference

### Procedures

#### bio-input-available

```scheme def
(def (bio-input-available (bio : basic-input-buffer))
  => :fixnum)
```

Return the number of bytes between the current read position and the end of the
buffered input.

#### bio-prepend!

```scheme def
(def (bio-prepend! (bio    : basic-input-buffer)
                   (n      : :fixnum)
                   (write! : :procedure))
  => :void)
```

The prefix no longer fits before rlo. Shift unread bytes just far enough to
put the prefix at zero and leave the remaining capacity for refills.

#### bio-put-back

```scheme def
(def (bio-put-back (bio            : basic-input-buffer)
                   (previous-input : :t))
  => :void)
```

Arrange for the next read to see the supplied byte or sequence of bytes first.

#### bio-put-back-many

```scheme def
(def (bio-put-back-many (bio            : basic-input-buffer)
                        (previous-input : List))
  => :void)
```

Prepend a sequence of bytes in reading order, retaining the unread suffix.

#### bio-put-back-one

```scheme def
(def (bio-put-back-one (bio : basic-input-buffer)
                       (u8  : :fixnum))
  => :void)
```

Put one byte immediately before the unread input.
