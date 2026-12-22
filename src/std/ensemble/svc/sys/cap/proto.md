# Capability service messages

These request records carry capability administration operations between the
client and the service actor. Use the `Cap` interface to issue them from
applications.

Trace an administrative call through its request type to see which arguments
cross the actor boundary. The service interprets them against the Server's
current capability context.

```scheme
(import :std/ensemble/svc/sys/cap/proto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`!AddInputAnchor`](#addinputanchor) | Ask the service to register the token as an input anchor. |
| [`!AddOutputAnchor`](#addoutputanchor) | Ask the service to register the token as an output anchor. |
| [`!AddRoot`](#addroot) | Ask the service to add a principal's DID to the root set. |
| [`!Delegate`](#delegate) | Ask the service to derive a grant from the parent token. |
| [`!Grant`](#grant) | Ask the service to issue a grant to the audience. |
| [`!InputAnchors`](#inputanchors) | Request the input anchors it currently holds. |
| [`!ListTokens`](#listtokens) | Request a list of the tokens it holds. |
| [`!OutputAnchors`](#outputanchors) | Request the output anchors it currently holds. |
| [`!Principals`](#principals) | Request a list of its known principals. |
| [`!RemoveInputAnchor`](#removeinputanchor) | Ask the service to remove the input anchor. |
| [`!RemoveOutputAnchor`](#removeoutputanchor) | Ask the service to remove the output anchor. |
| [`!RemoveRoot`](#removeroot) | Ask the service to remove the DID from the root set. |
| [`!Request`](#request) | Common message type for requests to the capability service. |
| [`!Roots`](#roots) | Request a list of the roots, including implicit roots by default. |
| [`!Verify`](#verify) | Ask the service to check the token under its current policy. |

See also [Capability administration service](../cap.md).

## Reference

### Types and templates

#### !AddInputAnchor

```scheme def
(defclass (!AddInputAnchor !Request)
  ((token : Token))
  final: #t)
```

Requests that the service register the supplied token as an input anchor.

#### !AddOutputAnchor

```scheme def
(defclass (!AddOutputAnchor !Request)
  ((token : Token))
  final: #t)
```

Requests that the service register the supplied token as an output anchor.

#### !AddRoot

```scheme def
(defclass (!AddRoot !Request)
  ((did : :string))
  final: #t)
```

Requests that the service add a principal's DID to the root set.

#### !Delegate

```scheme def
(defclass (!Delegate !Request)
  ((parent   :  Token)
   (type     :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST) :- :fixnum)
   (audience :  :string)
   (protocol :  :string)
   (expire   :~ uint64? :- :integer)
   (group    :? :string)
   (subject  :  :string))
  final: #t)
```

Requests that the service derive a grant from the supplied parent token.

#### !Grant

```scheme def
(defclass (!Grant !Request)
  ((type     :~ (one-of ,DELEGATE ,INVOKE ,BROADCAST) :- :fixnum)
   (audience :  :string)
   (protocol :  :string)
   (expire   :~ uint64? :- :integer)
   (group    :? :string)
   (subject  :  :string))
  final: #t)
```

Requests that the service issue a grant to the specified audience.

#### !InputAnchors

```scheme def
(defclass (!InputAnchors !Request) () final: #t)
```

Requests that the service return the input anchors it currently holds.

#### !ListTokens

```scheme def
(defclass (!ListTokens !Request) () final: #t)
```

Requests that the service list the tokens it holds.

#### !OutputAnchors

```scheme def
(defclass (!OutputAnchors !Request) () final: #t)
```

Requests that the service return the output anchors it currently holds.

#### !Principals

```scheme def
(defclass (!Principals !Request) () final: #t)
```

Requests that the service list its known principals.

#### !RemoveInputAnchor

```scheme def
(defclass (!RemoveInputAnchor !Request)
  ((token : Token))
  final: #t)
```

Requests that the service remove the specified input anchor.

#### !RemoveOutputAnchor

```scheme def
(defclass (!RemoveOutputAnchor !Request)
  ((token : Token))
  final: #t)
```

Requests that the service remove the specified output anchor.

#### !RemoveRoot

```scheme def
(defclass (!RemoveRoot !Request)
  ((did : :string))
  final: #t)
```

Requests that the service remove the specified DID from the root set.

#### !Request

```scheme def
(defstruct !Request ())
```

Common message type for requests to the capability service.

#### !Roots

```scheme def
(defclass (!Roots !Request) ((implicit : :boolean := #t)) final: #t)
```

Requests that the service list the roots, including implicit roots by default.

#### !Verify

```scheme def
(defclass (!Verify !Request)
  ((token : Token))
  final: #t)
```

Requests that the service check the supplied token under its current policy.
