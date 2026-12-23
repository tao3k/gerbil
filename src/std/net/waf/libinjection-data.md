# libinjection's tables

`:std/net/waf/libinjection-data` holds the tables that
[`:std/net/waf/libinjection`](libinjection.md) reads: SQL's keywords, operators and functions, the
fingerprints of SQL injection, and the names of HTML's event attributes. It is generated from
libinjection-go v0.3.3 (its `sqli_data.go` and `xss_decls.go`) and is not meant to be edited by
hand.

```scheme
(import :std/net/waf/libinjection-data)
```

## Regenerating it

`libinjection-gen.ss`, beside it, makes the file. It is pinned to one release: libinjection-go
v0.3.3, commit `f6c336efc0ddac2597fd27d3b1b7db9c87613e8d`, and the sha256 of the two files it
reads, which it checks before reading them. From the checkout's root:

```sh
git clone --depth 1 --branch v0.3.3 https://github.com/corazawaf/libinjection-go /tmp/libinjection-go
./run.sh gxi src/std/net/waf/libinjection-gen.ss check /tmp/libinjection-go src/std/net/waf/libinjection-data.ss
```

`check` makes the file in memory and compares it with the one in the tree. It prints `same` and
exits 0, or names the first line that differs and exits 1. `write` in its place writes the file.

The generator reads `sqlKeywords` from `sqli_data.go` and `blackEvents` from `xss_decls.go`, line
by line. It refuses any line of another shape, and any count other than the release's (9352
keywords, 432 events). It writes them in the release's order, with the licence text taken from
the release's `LICENSE`.

To update: pin the new release in `libinjection-gen.ss` (its tag, commit, the two sha256 and the
two counts), run `write`, run `std/net/waf/libinjection-test.ss`, and review the table's diff.

## Exports

| Binding | Description |
| --- | --- |
| [`black-event?`](#black-event-p) | Whether a name is an event attribute's. |
| [`sql-keyword`](#sql-keyword) | The token type of an SQL word, operator or fingerprint. |

## Reference

### Procedures

#### black-event? {#black-event-p}

```scheme def
(def (black-event? (name : :string))
  => (:- :boolean))
```

Return `#t` when `name`, in upper case and without its `ON`, is one of the 432 event attributes
libinjection knows (`ERROR` for `onerror`).

#### sql-keyword

```scheme def
(def (sql-keyword (key : :string))
  => (:- (Maybe :fixnum)))
```

Return the token type of `key`, a word already in upper case, an operator or a fingerprint, as the
code of its letter (`(char->integer #\k)` for a keyword, `#\F` for a fingerprint of SQL injection),
or `#f` when it is none. The table holds 9,352 entries, 8,367 of them fingerprints.
