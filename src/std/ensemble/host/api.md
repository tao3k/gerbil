# Host API

The public `:std/ensemble/host` import combines the Host constructor,
interfaces, configuration and control messages. Start with `new-host` to
create the Host that will own local actor registration. Use its resolver and
network when those actors need to reach a peer.

```scheme
(import :std/ensemble/host/api)
```

## Exports

| Module | Re-exported bindings |
| --- | --- |
| [`:std/ensemble/host/config`](config.md) | [`HostConfig`](config.md#hostconfig), [`normalize-host-config`](config.md#normalize-host-config) |
| [`:std/ensemble/host/host`](host.md) | [`call-with-host`](host.md#call-with-host), [`new-host`](host.md#new-host) |
| [`:std/ensemble/host/interface`](interface.md) | [`ActorInfo`](interface.md#actorinfo), [`CapabilityContext`](interface.md#capabilitycontext), [`Connection`](interface.md#connection), [`current-host`](interface.md#current-host), [`Host`](interface.md#host), [`Network`](interface.md#network), [`NetworkControl`](interface.md#networkcontrol), [`Resolver`](interface.md#resolver), [`Stream`](interface.md#stream) |
| [`:std/ensemble/host/interface`](interface.md) | [`StreamHandler`](interface.md#streamhandler) |
| [`:std/ensemble/host/proto`](proto.md) | [`!TransportAuthorizationError`](proto.md#transportauthorizationerror), [`actor:/ensemble/host/root`](proto.md#actorensemblehostroot), [`host-error-remote-unavailable`](proto.md#host-error-remote-unavailable), [`host-error-unknown-actor`](proto.md#host-error-unknown-actor), [`host-error-unsupported-group`](proto.md#host-error-unsupported-group), [`proto:/ensemble/actor`](proto.md#protoensembleactor), [`proto:/ensemble/host`](proto.md#protoensemblehost) |
| [`:std/ensemble/host/publisher/interface`](publisher/interface.md) | [`!GetPublication`](publisher/interface.md#getpublication), [`!GetRegistryAddresses`](publisher/interface.md#getregistryaddresses), [`!PublicationState`](publisher/interface.md#publicationstate), [`!RegistryAddressesResult`](publisher/interface.md#registryaddressesresult), [`!SetAnnouncement`](publisher/interface.md#setannouncement), [`!SetRegistries`](publisher/interface.md#setregistries), [`!SetRegistryAddresses`](publisher/interface.md#setregistryaddresses), [`actor:/ensemble/publisher`](publisher/interface.md#actorensemblepublisher), [`normalize-publisher-config`](publisher/interface.md#normalize-publisher-config) |
| [`:std/ensemble/host/publisher/interface`](publisher/interface.md) | [`proto:/ensemble/publisher/control`](publisher/interface.md#protoensemblepublishercontrol), [`PublisherConfig`](publisher/interface.md#publisherconfig) |
| [`:std/ensemble/host/supervisor/interface`](supervisor/interface.md) | [`ActorParams`](supervisor/interface.md#actorparams), [`ChildStatus`](supervisor/interface.md#childstatus), [`Supervisor`](supervisor/interface.md#supervisor), [`SupervisorConfig`](supervisor/interface.md#supervisorconfig), [`SupervisorParams`](supervisor/interface.md#supervisorparams) |
| [`:std/ensemble/network/snapshot`](../network/snapshot.md) | [`StreamInfo`](../network/snapshot.md#streaminfo) |

See also [Ensemble Host](../host.md).
