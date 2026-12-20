<!-- © Gerbil contributors -->
# Resolver Utilities

`:std/ensemble/host/resolver/util` provides semantic status, configuration, Handle, and
bootstrap validation separately from the resolver interface declarations.

## Exports

| Export | Reference |
| --- | --- |
| `resolver-registration-status?` | [Status predicates](#status-predicates) |
| `resolver-result-status?` | [Status predicates](#status-predicates) |
| `resolver-error-code?` | [Status predicates](#status-predicates) |
| `normalize-resolver-config` | [Configuration normalization](#normalize-resolver-config) |
| `validate-resolver-actor`, `normalize-resolver-handle`, `resolver-handle<?` | [Handle utilities](#handle-utilities) |
| `admit-resolver-upstream` | [Bootstrap admission](#admit-resolver-upstream) |

## Reference

### Status predicates

`resolver-registration-status?`, `resolver-result-status?`, and
`resolver-error-code?` are predicate macros recognizing only the corresponding wire-stable constants from
[`resolver/interface`](interface.md).

### normalize-resolver-config

`(normalize-resolver-config config) => ResolverConfig` validates positive finite
capacities and durations, bounded actor names, publication lifetime against the
address-book maximum lifetime, RPC timeout against maximum query duration, and ordered
jitter/retry intervals. It returns an independent configuration containing a fresh
normalized address-book policy snapshot.

### Handle utilities

`(validate-resolver-actor actor config) => string` checks a nonempty actor name
within the configured byte limit without examining a host DID.
`(normalize-resolver-handle handle config) => Handle` additionally decodes and
canonically re-encodes the bounded host DID. Both require an already normalized
configuration and do not authenticate the value. `resolver-handle<?` orders Handles
by host DID and then actor name.

### admit-resolver-upstream

`(admit-resolver-upstream book upstream self) => Handle` accepts Handles already
normalized at their construction or ingress boundaries. It rejects self-membership
and requires a static local address-book record with at least one address. Dynamic-only
records are insufficient. It performs no DID decoding, DNS resolution, reachability probe,
or recursive lookup. Callers apply admission to startup seeds and new runtime additions.
