# Ensemble network logging

These logging forms share the network subsystem's logger. Use the formatted
variants for a format string and the ordinary variants for separate message
values.

For a connection that carries several conversations, include enough context to
identify the individual stream. The network source can then be filtered
independently of the services using it.

```scheme
(import :std/ensemble/network/log)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`log`](#log) | The logger for `/ensemble/network`. |
| [Network log operations](#network-log-operations) | Write network events at the selected severity. |

See also [Ensemble Networks](../network.md).

## Reference

### Constants

#### log

```scheme def
log
```

The logger for `/ensemble/network`.

### Macros

#### Network log operations

`log.critical`, `log.criticalf`, `log.debug`, `log.debugf`, `log.error`,
`log.errorf`, `log.info`, `log.infof`, `log.level`, `log.log`,
`log.verbose`, `log.verbosef`, `log.warn`, `log.warnf`.
