# Logger service actor

The service manages access to application logs and responds to
administrative requests. The process producing a log continues to write its
own records.

Application code writes records through its ordinary logger. The service makes
the resulting output available to operators and manages the resources needed
to search or deliver it.

```scheme
(import :std/ensemble/svc/sys/logger/service)
```

## Exports

| Binding | Description |
| --- | --- |
| [`call-with-application-log-files`](#call-with-application-log-files) | The application owns sink startup, writes, failure policy and shutdown. |
| [`logger-exit-on-error`](#logger-exit-on-error) | Fatal reporting bypasses the system logger and its failed sink. |
| [`new-logger-params`](#new-logger-params) | Configure the supervised logger service. |

| Module | Re-exported bindings |
| --- | --- |
| [`:std/ensemble/svc/sys/logger/files`](files.md) | [`new-logger-file-sink`](files.md#new-logger-file-sink) |

See also [Logger service](../logger.md).

## Reference

### Procedures

#### call-with-application-log-files

```scheme def
(def (call-with-application-log-files (name : :string) (sink : LogFiles) (proc : :procedure)))
```

Register the application's log files with the running logger for the duration of
`proc`. Remove the registration on exit, including when `proc` raises.

#### logger-exit-on-error

```scheme def
(def (logger-exit-on-error (exception : :t))
  => :void)
```

See [`logger-exit-on-error`](../logger.md#logger-exit-on-error) in the Logger service reference.

#### new-logger-params

```scheme def
(def (new-logger-params (config : LoggerConfig := (LoggerConfig))
                        directory: (directory : :string := (service-directory actor:/sys/logger))
                        factories: (factories : List := [])
                        on-error: (on-error : :procedure := logger-exit-on-error))
  => ActorParams)
```

See [`new-logger-params`](../logger.md#new-logger-params) in the Logger service reference.
