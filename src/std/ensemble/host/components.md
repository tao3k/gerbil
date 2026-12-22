# Host Component Facades

`:std/ensemble/host/components` is an internal implementation module. Its concrete
facades expose the public Host component contracts without component ownership.

For example, an actor can use the Host's resolver while it runs. The Host
remains responsible for stopping the resolver when the surrounding service
shuts down.

```scheme
(import :std/ensemble/host/components)
```

Host constructs each facade once and caches its interface instance. The concrete
classes hold full backend interfaces privately and implement only their public
role. They are separate objects, so casting them cannot acquire the backend's
close authority or additional backend operations. This is an API ownership boundary, not a
barrier against reflection. These constructors are not re-exported by the Host API.

Calls reuse backend validation, synchronization and exceptions; lookup results are
projected to ordinary address or DID lists. No additional threads,
locks, queues or lifecycle protocol are introduced. The Resolver already handles
ordinary callers through `defcall-actor`; its local RPCs do not require an ambient
Host. Host owns backend shutdown; retained facades follow backend closed-state
behavior. Returned records, keys and snapshots are borrowed and immutable by convention.

## Exports

| Binding | Purpose |
| --- | --- |
| [`new-capability-context-facade`](#new-capability-context-facade) | Inspection and Host-bound grant facade. |
| [`new-resolver-facade`](#new-resolver-facade) | Combined address/name lookup and configuration facade. |

## Reference

### Procedures

#### new-capability-context-facade

```scheme def
(def (new-capability-context-facade (backend : CapabilityContext)
                                    (issuer  : :string))
  => public/CapabilityContext)
```

Wrap an owning UCAN context with public inspection, verification and `grant!`.
`issuer` is the canonical Host DID validated during construction. Grants delegate
to the existing UCAN extension with this fixed issuer, returning a signed root
token without saving it or modifying anchors. Other principals in the backend
cannot be selected as issuers through this facade.

#### new-resolver-facade

```scheme def
(def (new-resolver-facade (book    :  AddressBook)
                          (backend :? Resolver))
  => public/Resolver)
```

`book` is the internal owning AddressBook and `backend` is an owning Resolver or
`#f`. Local queries run first; only a miss invokes discovery. The facade projects
registrations to deduplicated addresses or DID strings. Static mutation constructs
the internal registration on the caller's behalf. Upstream changes use the existing
actor RPCs, with static bootstrap admission before every add, including duplicate adds.

Host always creates this facade. Without a discovery actor, local queries and static
configuration still work; upstream inspection is empty, removal is false, and addition
raises `ContractViolation`. Disabled-actor operations still check the book's closed
state. No close, internal registration/result types, or actor identity are exposed.
