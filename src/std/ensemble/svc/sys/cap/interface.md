# Capability service interface

The `Cap` interface lets an administrator inspect the live Server's
principals, roots, anchors and saved tokens. For instance, `input-anchors` and
`output-anchors` report the two directions separately.

Use `CapConfig` for the settings supplied at startup and `CapStatus` for the
state reported by the running service.

```scheme
(import :std/ensemble/svc/sys/cap/interface)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`Cap`](#cap) | Inspect a server’s principals, trust anchors and saved tokens. |
| [`CapConfig`](#capconfig) | Set limits for the capability service. |
| [`CapStatus`](#capstatus) | Inspect the capability service's current state. |
| [`CapVerification`](#capverification) | Report the result of token verification under the current trust policy. |
| [`actor:/sys/cap`](#actorsyscap) | Name the capability service actor. |
| [`proto:/sys/cap`](#protosyscap) | Identify the capability service protocol. |
| [`cap-capacity?`](#cap-capacity) | Check a capability service capacity limit. |

See also [Capability administration service](../cap.md).

## Reference

### Types and templates

#### Cap

```scheme def
(interface Cap
  (principals)
  => List
  (roots (implicit? : :boolean := #t))
  => List
  (add-root! (did : :string))
  => :void
  (remove-root! (did : :string))
  => :void
  (input-anchors)
  => List
  (output-anchors)
  => List
  (add-input-anchor! (token : Token))
  => :void
  (remove-input-anchor! (token : Token))
  => :void
  (add-output-anchor! (token : Token))
  => :void
  (remove-output-anchor! (token : Token))
  => :void
  (list-tokens)
  => List
  (grant! (type     :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST) :- :fixnum)
          (audience :  :string)
          (subject  :  :string)
          (protocol :  :string)
          (expire   :~ uint64? :- :integer)
          (group    :? :string := #f))
  => Token
  (delegate! (parent   :  Token)
             (type     :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST) :- :fixnum)
             (audience :  :string)
             (subject  :  :string)
             (protocol :  :string)
             (expire   :~ uint64? :- :integer)
             (group    :? :string := #f))
  => Token
  (verify (token : Token))
  => CapVerification)
```

Tokens and inventory entries are immutable borrowed values locally. Issuance
uses the Server identity and saves the token before returning. No store or
native private key escapes this interface, and it has no close operation.

See [`Cap`](../cap.md#cap) in the Capability administration service reference.

#### CapConfig

```scheme def
(defclass CapConfig
  ((max-requests :~ cap-capacity? :- :fixnum := 16))
  final: #t)
```

See [`CapConfig`](../cap.md#capconfig) in the Capability administration service reference.

#### CapStatus

```scheme def
(defclass CapStatus
  ((active       : :fixnum)
   (max-requests : :fixnum))
  final: #t)
```

See [`CapStatus`](../cap.md#capstatus) in the Capability administration service reference.

#### CapVerification

```scheme def
(defclass CapVerification
  ((valid? :  :boolean)
   (reason :? :string := #f))
  final: #t)
```

See [`CapVerification`](../cap.md#capverification) in the Capability administration service reference.

### Constants

#### actor:/sys/cap

```scheme def
(def actor:/sys/cap "/sys/cap/v0")
```

Registered actor name for the `cap` service.

#### proto:/sys/cap

```scheme def
(def proto:/sys/cap "/sys/cap/v0")
```

Protocol identifier used for requests to the `cap` service.

### Macros

#### cap-capacity?

```scheme def
(cap-capacity? x)
```

See [`cap-capacity?`](../cap.md#cap-capacity) in the Capability administration service reference.
