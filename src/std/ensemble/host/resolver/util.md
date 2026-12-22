<!-- © Gerbil contributors -->
# Resolver Utilities

`:std/ensemble/host/resolver/util` provides semantic status, configuration, Handle, and
bootstrap validation separately from the resolver interface declarations.

Validate handles and bootstrap entries before starting a resolver actor
or opening network connections.

```scheme
(import :std/ensemble/host/resolver/util)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`resolver-error-code?`](#status-predicates) | Recognize a resolver error code. |
| [`resolver-registration-status?`](#status-predicates) | Recognize a registration status. |
| [`resolver-result-status?`](#status-predicates) | Recognize a lookup status. |
| [`admit-resolver-upstream`](#admit-resolver-upstream) | Check an upstream against the resolver's admission rules. |
| [`validate-resolver-actor`](#handle-utilities), [`normalize-resolver-handle`](#handle-utilities), [`resolver-handle<?`](#handle-utilities) | Validate, normalize and order resolver handles. |
| [`normalize-resolver-config`](#normalize-resolver-config) | Validate the configuration and resolve its defaults. |

## Reference

### Macros

#### Status predicates

```scheme def
(resolver-registration-status? expr)
(resolver-result-status? expr)
(resolver-error-code? expr)
```

`resolver-registration-status?`, `resolver-result-status?`, and
`resolver-error-code?` are predicate macros recognizing only the corresponding wire-stable constants from
[`resolver/interface`](interface.md).

### Procedures

#### admit-resolver-upstream

```scheme def
(def (admit-resolver-upstream (book     : AddressBook)
                              (upstream : Handle)
                              (self     : Handle))
  => Handle)
```

`admit-resolver-upstream` accepts Handles already
normalized at their construction or ingress boundaries. It rejects self-membership
and requires a static local address-book record with at least one address. Dynamic-only
records are insufficient. It performs no DID decoding, DNS resolution, reachability probe,
or recursive lookup. Callers apply admission to startup seeds and new runtime additions.

#### Handle utilities

```scheme def
(def (normalize-resolver-handle (handle : Handle)
                                (config : ResolverConfig))
  => Handle)
(def (resolver-handle<? (left  : Handle)
                        (right : Handle))
  => :boolean)
(def (validate-resolver-actor (actor  : :string)
                              (config : ResolverConfig))
  => :string)
```

`(validate-resolver-actor actor config) => string` checks a nonempty actor name
within the configured byte limit without examining a host DID.
`(normalize-resolver-handle handle config) => Handle` additionally decodes and
canonically re-encodes the bounded host DID. Both require an already normalized
configuration and do not authenticate the value. `resolver-handle<?` orders Handles
by host DID and then actor name.

#### normalize-resolver-config

```scheme def
(def (normalize-resolver-config (config : ResolverConfig))
  => ResolverConfig)
```

`normalize-resolver-config` validates positive finite
capacities and durations, bounded actor names, publication lifetime against the
address-book maximum lifetime, RPC timeout against maximum query duration, and ordered
jitter/retry intervals. It returns an independent configuration containing a fresh
normalized address-book policy snapshot.
