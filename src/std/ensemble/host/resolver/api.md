# Resolver API

`:std/ensemble/host/resolver/api` collects the public resolver interface, protocol API,
configuration normalization and actor constructor. Applications normally import
[`:std/ensemble/host/resolver`](../resolver.md). This module requires SQLite support.

## Exports

| Export | Owning reference |
| --- | --- |
| `Resolver`, `ResolverConfig`, `ResolutionResult`, `ResolverError` and generated bindings | [Interfaces and values](interface.md#reference) |
| `actor:/ensemble/resolver`, registration/result statuses, error codes, `raise-resolver-error` | [Constants and errors](interface.md#reference) |
| Protocol constants, wire/message types and generated bindings | [Protocol exports](proto.md#exports) |
| Wire conversion and request/result/error/envelope validation procedures | [Protocol helpers](proto.md#exports) |
| `normalize-resolver-config` | [Configuration normalization](util.md#normalize-resolver-config) |
| `new-resolver` | [Constructor](resolver.md#new-resolver) |

## Boundaries

All interface and protocol exports are retained, including generated interface dispatch
and class bindings. Implementation actor state, topology helpers, bootstrap admission
internals, test fixtures and `resolver-test-snapshot` are not exported. Address-book and
actor infrastructure remain separate imports.

## Reference

This module defines no new procedures or types. Its exports refer to the definitions
linked above. See the [resolver guide](../resolver.md) for lifecycle, lookup semantics,
bootstrap requirements and the Host security boundary.
