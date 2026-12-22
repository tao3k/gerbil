# The Parsec contract

The Parsec interface describes parser construction and composition. A caller
can use the operations through this interface without knowing the
representation of a parser.

A grammar expressed against the interface can share its construction and
sequencing operations across parsers. The stream determines what counts as an
input item and how its position advances.

```scheme
(import :std/text/parsec/interface)
```

## Exports

| Binding | Description |
| --- | --- |
| [`Parsec`](#parsec) | Compose parsers through interface methods. |

See also [Parser Combinators](../parsec.md).

## Reference

### Types and templates

#### Parsec

```scheme def
(interface (Parsec MonadState MonadError MonadTrans Fail Zero Or Plus)
  (satisfy (pred : :procedure))
  (eof)
  (peek-token)
  (try (p : :procedure))
  (look-ahead (p : :procedure))
  (not (p : :procedure))
  (label (p : :procedure) (what : :string))
  (xoff)
  (location)
  (input)
  (input-set! input)
  (user)
  (user-set! value)
  (liftM (f : :procedure) . ps)

  (any-token)
  (many  (p : :procedure))
  (many1 (p : :procedure))
  (skip-many  (p : :procedure))
  (skip-many1 (p : :procedure))
  (many-till (p : :procedure) (end : :procedure))
  (count (n : :fixnum) (p : :procedure))
  (choice . ps)
  (option default (p : :procedure))
  (optional (p : :procedure))
  (between (open : :procedure) (close : :procedure) (p : :procedure))
  (sep-by      (p : :procedure) (sep : :procedure))
  (sep-by1     (p : :procedure) (sep : :procedure))
  (end-by      (p : :procedure) (sep : :procedure))
  (end-by1     (p : :procedure) (sep : :procedure))
  (sep-end-by  (p : :procedure) (sep : :procedure))
  (sep-end-by1 (p : :procedure) (sep : :procedure))
  (chainl1 (p : :procedure) (op : :procedure))
  (chainr1 (p : :procedure) (op : :procedure))

  (char (c : :char))
  (string (str : :string) (c=? :- :procedure := char=?))
  (one-of (chars : :string))
  (none-of (chars : :string))
  (take-while  (pred : :procedure))
  (take-while1 (pred : :procedure))
  (letter)
  (digit)
  (alphanumeric)
  (space)
  (spaces)
  (newline)
  (end-of-line)
  (natural))
```

See [`Parsec`](../parsec.md#parsec) in the Parser Combinators reference.
