# Mail headers

The header helpers normalize the supplied fields and serialize them before
the message body. Envelope addresses are handled by the SMTP transaction.

Headers describe the message a recipient sees. The SMTP envelope determines
where it goes. A mailing list, for instance, can keep its own address in the
visible header while delivering to individual subscribers.

```scheme
(import :std/net/smtp/headers)
```

## Exports

| Binding | Description |
| --- | --- |
| [`headers->alist`](#headers-alist) | Normalize header fields. |
| [`send-headers`](#send-headers) | Emit header lines. |

See also [SMTP mail submission](../smtp.md).

## Reference

### Procedures

#### headers->alist

```scheme def
(def (headers->alist (headers : List))
  => (:- (AList :t :t)))
```

See [`headers->alist`](../smtp.md#headers-alist) in the SMTP mail submission reference.

#### send-headers

```scheme def
(def (send-headers (headers  : List)
                   (send-one : (Fn (:string) :t)))
  => :void)
```

See [`send-headers`](../smtp.md#send-headers) in the SMTP mail submission reference.
