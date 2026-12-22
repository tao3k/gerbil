# Subserver bootstrap

This internal Exec module handles the private startup connection between the
execution owner and the subserver process.

Process creation alone does not establish that the child is ready. This
startup exchange gives the owner a separate point at which to observe the
child's progress.

```scheme
(import :std/ensemble/svc/sys/exec/bootstrap)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`SubserverBootstrap`](#bootstrap-values), [`rendezvous`](#bootstrap-values) | Child configuration and parent-owned endpoint. |
| [`container-slot`](#container-slot), [`container-rendezvous`](#container-slot) | Mount points for the child slot and bootstrap directory inside a container. |
| [`call-with-bootstrap`](#child), [`bootstrap-send`](#child) | Read startup inputs and send the result. |
| [`call-with-rendezvous`](#parent), [`await-subserver`](#parent) | Manage the socket and accept readiness. |

## Reference

### Types and templates

#### Bootstrap values

```scheme def
(defclass SubserverBootstrap
  ((program    :  ExecSubserver)
   (directory  :  :string)
   (roots      :  List)
   (anchors    :  List)
   (cgroup     :? :string)
   (announce   :? (List Address) := #f))
  final: #t)
(defstruct rendezvous
  ((path     : :string)
   (listener : ServerSocket)
   (home     : :string)
   (secret   : :u8vector))
  final: #t transparent: #f)
```

`SubserverBootstrap` carries the launch descriptor, home, inherited roots, input
anchors, optional cgroup root, and the resolved announcements for a container
listener. `rendezvous` holds the listener and a
temporary copy of the unlock credential inside the parent process.

### Constants

#### container-slot

```scheme def
(def container-slot "/execution/subserver")
(def container-rendezvous "/execution/bootstrap")
```

Inside the container, the child sees its home at `container-slot` and
the bootstrap socket directory at `container-rendezvous`.

### Procedures

#### Child

```scheme def
(def (bootstrap-send (socket : StreamSocket) (value : :t))
  => :void)
(def (call-with-bootstrap (socket : StreamSocket) (proc : :procedure))
  => :t)
```

`call-with-bootstrap` reads the length-prefixed credential and configuration,
invokes its callback and cleanses the credential buffer on return or error.
`bootstrap-send` writes and flushes the startup result on the same socket.

#### Parent

```scheme def
(def (await-subserver (endpoint : rendezvous)
                      (program : ExecSubserver)
                      (root :? :string)
                      (first? : :boolean)
                      (announce :? (List Address) := #f))
  => SubserverInfo)
(def (call-with-rendezvous (program : ExecSubserver)
                           (base : :string)
                           (proc : :procedure))
  => :t)
```

`call-with-rendezvous` obtains the credential from the parent's encrypted
keystore and creates a private socket directory for one execution.
`await-subserver` sends the credential and configuration over the accepted
connection and waits for readiness. Each replacement receives a fresh trust
snapshot. The execution owner closes the listener when the payload exits.
