# Logs in the client REPL

Inspect or follow a remote log from the client. A search can outlive a
single batch of results. Close the search when the session no longer needs
it.

For an incident that has already happened, start with `repl-search-logs!` and
request more matches with `repl-search-next!`. Use `repl-follow-log` to watch
new entries while reproducing a problem.

```scheme
(import :std/ensemble/client/repl/logs)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`ReplLogs`](#repllogs) | Tracks the REPL's logger connection, output port, active transfer and search cursor. |
| [`repl-cat-log`](#repl-cat-log) | Copy the named log from the selected sink to the REPL output. |
| [`repl-close-search!`](#repl-close-search) | Release the current remote search cursor and clear it from the session. |
| [`repl-follow-log`](#repl-follow-log) | Print recent lines and continue copying new log output in the calling thread. |
| [`repl-follow-log!`](#repl-follow-log-mutator) | Stop the previous transfer and follow the named log in a background worker. |
| [`repl-search-logs!`](#repl-search-logs) | Search the selected sink and retain the page cursor for `repl-search-next!`. |
| [`repl-search-next!`](#repl-search-next) | Fetch the next page and update the cursor. |
| [`repl-stop-logs!`](#repl-stop-logs) | Stop the active log transfer and release its reader and worker. |
| [`repl-stream-logs!`](#repl-stream-logs) | Start a live log stream with the requested level and per-source settings. |
| [`repl-tail-log`](#repl-tail-log) | Keep only the last N lines of the finite snapshot, including compressed logs. |

See also [Ensemble debug console frontend](../repl.md).

## Reference

### Types and templates

#### ReplLogs

```scheme def
(defclass ReplLogs
  ((logger :  Logger)
   (host   :  Host)
   (output :  :port)
   (reader :? Reader := #f)
   (worker :? :thread := #f)
   (cursor :? LogSearchCursor := #f))
  final: #t)
```

Tracks the REPL's logger connection, output port, active transfer and search
cursor.

### Procedures

#### repl-cat-log

```scheme def
(def (repl-cat-log (self : ReplLogs)
                   (name : :string)
                   (sink : :string))
  => :void)
```

Copy the named log from the selected sink to the REPL output.

#### repl-close-search!

```scheme def
(def (repl-close-search! (self : ReplLogs))
  => :void)
```

Release the current remote search cursor and clear it from the session.

#### repl-follow-log

```scheme def
(def (repl-follow-log (self : ReplLogs) (name : :string) (lines : :fixnum) (sink : :string))
  => :void)
```

Print recent lines and continue copying new log output in the calling thread.

#### repl-follow-log! {#repl-follow-log-mutator}

```scheme def
(def (repl-follow-log! (self : ReplLogs) (name : :string) (lines : :fixnum) (sink : :string))
  => :void)
```

Stop the previous transfer and follow the named log in a background worker.

#### repl-search-logs!

```scheme def
(def (repl-search-logs! (self : ReplLogs)
                       (pattern : :string)
                       (sink : :string))
  => LogSearchPage)
```

Search the selected sink and retain the page cursor for `repl-search-next!`.

#### repl-search-next!

```scheme def
(def (repl-search-next! (self : ReplLogs))
  => LogSearchPage)
```

Fetch the next page and update the cursor. Calling this with no active cursor
raises a context error.

#### repl-stop-logs!

```scheme def
(def (repl-stop-logs! (self : ReplLogs))
  => :void)
```

Stop the active log transfer and release its reader and worker.

#### repl-stream-logs!

```scheme def
(def (repl-stream-logs! (self : ReplLogs)
                        (name : :string)
                        (level : :fixnum)
                        (sources : List))
  => :void)
```

Start a live log stream with the requested level and per-source settings.

#### repl-tail-log

```scheme def
(def (repl-tail-log (self : ReplLogs)
                    (name : :string)
                    (count :~ search-limit? :- :fixnum)
                    (sink : :string))
  => :void)
```

Print the last requested number of lines from the named log.
