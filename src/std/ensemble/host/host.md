# Host lifetime

A Host owns local actor registration, routing and the components it starts.
Create one with `new-host` and use `call-with-host` to make it the current
Host for a computation.

Several computations can share the same Host. Leaving `call-with-host`
restores the caller's bindings. The owner still has to close the Host when the
service finishes.

```scheme
(import :std/ensemble/host/host)
```

## Exports

| Binding | Description |
| --- | --- |
| [`call-with-host`](#call-with-host) | Bind Host and actor facade around a procedure call. |
| [`new-host`](#new-host) | Construct a Host from its DID and capability context. |
| [`new-host/with-address-book`](#new-hostwith-address-book) | Create a host with an address book and a capability context. |

See also [Ensemble Host](../host.md).

## Reference

### Implemented interfaces

| Implementation | Interfaces |
| --- | --- |
| `actor-host-facade` | `ActorHost` |
| `host-keepalive` | [`Closer`](../../io/interface/base.md#closer) |
| `host-network-monitor` | `NetworkMonitor` |
| `local-host` | [`Closer`](../../io/interface/base.md#closer), `Host`, `SupervisionRegistry` |
| `network-control-facade` | `public/Network`, `public/NetworkControl` |

### Procedures

#### call-with-host

```scheme def
(def (call-with-host (host  : Host)
                     (thunk : :procedure))
  => :t)
```

See [`call-with-host`](../host.md#call-with-host) in the Ensemble Host reference.

#### new-host

```scheme def
(def (new-host (host-did : :string)
               (context  : CapabilityContext)
               contact-fallback: (fallback :? :string := #f)
               config: (config : HostConfig := (normalize-host-config (HostConfig)))
               supervisor-config: (supervisor-config : SupervisorConfig
                                    := (using (config config : HostConfig) config.supervisor-config))
               listen: (addresses : (List Address) := [])
               resolver-config: (resolver-config :? ResolverConfig
                                  := (using (config config : HostConfig) config.resolver-config))
               upstreams: (upstreams : (List Handle) := [])
               announced-addresses: (announced-addresses : (List Address) := [])
               aliases: (aliases : (List :string) := [])
               registries: (registries : (List Handle) := [])
               publisher-config: (publisher-config :? PublisherConfig
                                   := (and (pair? announced-addresses)
                                           (using (config config : HostConfig) config.publisher-config))))
  => Host)
```

See [`new-host`](../host.md#new-host) in the Ensemble Host reference.

#### new-host/with-address-book

```scheme def
(def (new-host/with-address-book (host-did     : :string)
               (context      : CapabilityContext)
               (address-book : AddressBook)
               config: (config : HostConfig := (normalize-host-config (HostConfig)))
               supervisor-config: (supervisor-config : SupervisorConfig
                                    := (using (config config : HostConfig) config.supervisor-config))
               listen: (addresses : (List Address) := [])
               resolver-config: (resolver-config :? ResolverConfig := (host-default-resolver-config address-book))
               upstreams: (upstreams : (List Handle) := [])
               announced-addresses: (announced-addresses : (List Address) := [])
               aliases: (aliases : (List :string) := [])
               registries: (registries : (List Handle) := [])
               publisher-config: (publisher-config :? PublisherConfig
                                   := (and (pair? announced-addresses)
                                           (using (config config : HostConfig) config.publisher-config))))
  => Host)
```

Create a host using the supplied address book for peer resolution and the
capability context for authorization.
