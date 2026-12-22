# Running an Ensemble agent

The server accepts requests for the local agent. It delegates access to the
profile stores so a client can work with an attached profile through the
agent interface.

A running agent serves several requests over time. The server handles the
conversation with each client, while [the store manager](stores.md) keeps
track of which profiles are available.

```scheme
(import :std/ensemble/agent/server)
```

## Exports

| Binding | Description |
| --- | --- |
| [`run-agent`](#run-agent) | Serve local requests for the selected operator profile. |

See also [Operator profiles and the local agent](../agent.md).

## Reference

### Procedures

#### run-agent

```scheme def
(def (run-agent (profile : :string)
                (path    : :string)
                (keys    : Keystore)
                (approve : :procedure)
                (prompt  : :procedure)
                (confirm-create : :procedure)
                confirm-trust: (confirm-trust : :procedure := (lambda (_) #f))
                confirm-server: (confirm-server : :procedure := (lambda _ #f))
                confirm-create-store: (confirm-create-store : :procedure := (lambda _ #f))
                store-password: (store-password : :procedure := (lambda _ #f))
                console-directory: (resolve : :procedure := profile-console-directory))
  => :void)
```

See [`run-agent`](../agent.md#run-agent) in the Operator profiles and the local agent reference.
