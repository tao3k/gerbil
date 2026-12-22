# Publishing a Host

A Host announces its addresses and aliases to registries so that other
Hosts can find it. Import [`:std/ensemble/host`](../host.md) to configure
publication. The Host owns the publisher actor and its refresh schedule.

[Publication settings and control messages](publisher/interface.md)
distinguish three changes a running Host can make. It can change what it
announces, which registries receive announcements, or the addresses it
uses to reach those registries. A change to a registry address leaves
the Host's own announcement intact.

The [publisher actor](publisher/publisher.md) serializes these changes
in its mailbox and delegates registration requests to child actors.
See that page for retry timing, refresh and shutdown.
