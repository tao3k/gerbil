# A Key-Value Store Server

Suppose a program keeps a collection of documents under string keys. At
first, a command-line tool that reads and writes a local database will do.
Later, several programs on different machines need access to the collection.
What has to change?

We'll give one actor ownership of an LMDB database. A local command starts
the actor, makes a request and shuts it down. Then we'll let an Ensemble
server manage the actor and make requests from a separate process. The
database code and the client procedures stay the same.

## Build the example

Install the LMDB development files (`liblmdb-dev` on Debian or Ubuntu).
Use a Gerbil build with zlib for compression and, for the Ensemble part,
SQLite. Both are enabled by default.

From the root of a Gerbil checkout, run

```sh
cd src/tutorial/kvstore
gerbil deps -i
gerbil build
```

[gerbil.pkg](gerbil.pkg) names the
[Gerbil LMDB bindings](https://git.cons.io/mighty-gerbils/gerbil-lmdb)
as a dependency. The [build script](build.ss) compiles the modules and
links the local client with LMDB. You can complete the first two parts
without setting up an Ensemble.

## Part 1. Put the database behind an actor

Start a REPL with `gerbil env gxi` in the project directory. Put a value
in the store and read it back in the same session.

```scheme
(import :tutorial/kvstore/server :tutorial/kvstore/proto)

(call-with-store "kvstore.db"
  (lambda (store)
    (kvstore-put! store "crop" (string->utf8 "basil"))
    (utf8->string (kvstore-get store "crop"))))
;; => "basil"
```

The two calls use the same actor. Once the procedure returns, the actor
exits and the database closes. The value survives in the `kvstore.db`
directory. Exit the REPL with `,q` and we'll read it again from the shell.

### Define the protocol

A key is a string. A value is a byte vector, so an empty document is
distinct from a missing key. The client in [proto.ss](proto.ss) builds
three kinds of messages.

| Request | Successful reply |
| --- | --- |
| `['put key value]` | Size of the original value in bytes |
| `['get key]` | A byte vector, or `#f` if the key is absent |
| `['remove key]` | `#t` after deleting an existing key |

The receiver is a `Peer`. For now that's a `LocalActor` wrapping a thread.
The protocol name travels with each message so that the actor can handle
control requests independently of database operations.

```scheme
(def proto:/app/kvstore "/app/kvstore/v0")

(defcall-actor (request (store : Peer) message)
  (service-request store message proto:/app/kvstore)
  error: "kvstore request failed")

(def (kvstore-get (store : Peer) (key : :string))
  (request store ['get key]))

(def (kvstore-put! (store : Peer) (key : :string) (value : :u8vector))
  (request store ['put key value]))

(def (kvstore-remove! (store : Peer) (key : :string))
  (request store ['remove key]))
```

`service-request` waits for the reply. `defcall-actor` unwraps an `!OK`
reply and raises an `ActorError` on `!Error`. For example, fetching a
missing key returns `#f`, while deleting a missing key reports an LMDB
error. The actor can still handle the next request.

### Acquire the store and release it

In [server.ss](server.ss), a completion tells the caller when initialization
has finished. Starting a thread alone tells us nothing about whether LMDB
could open the database.

```scheme
(def (call-with-store (directory : :string) (proc : :procedure))
  (let* ((ready (make-completion))
         (thread (spawn/name 'kvstore run-store ready directory))
         (store (LocalActor thread)))
    (try
     (completion-wait! ready)
     (try (proc store)
          (finally (shutdown-actor store)))
     (finally (thread-join! thread)))))
```

The inner `finally` asks the actor to shut down even if the client raises.
The outer one waits for the actor to finish closing the database. That
distinction matters because the actor acknowledges shutdown before cleanup.

```scheme
(def (run-store (ready : Completion) (directory : :string))
  (with-service-error ready log.error "kvstore failed"
    (let (env (lmdb-open directory))
      (try
       (let (db (lmdb-open-db env "kvstore"))
         (completion-post! ready (void))
         (serve env db))
       (finally (lmdb-close env))))))
```

If either open fails, `with-service-error` delivers the exception to the
waiting caller. Once the actor posts readiness, it enters its receive loop.

### Dispatch one request at a time

```scheme
(def (serve env db)
  (defrule (reply expr)
    (with-service-reply @envelope
      (e (log.warn "kvstore request failed" exception: (exception->string e)))
      expr))
  (let/cc done
    (while #t
      (<- protocol: proto:/app/kvstore
          (message (reply (dispatch env db message)))
          protocol: proto:/actor/control
          ,(@ping)
          ,(@status (reply (pgetq entries: (transaction env (cut lmdb-db-stat <> db)))))
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))
```

`<-` binds `@envelope` to the current request, including the return
address. The local `reply` rule uses that envelope to send the result
or a description of the exception back to the caller. The standard
control reactions handle liveness, inspection and shutdown. We'll see
the entry count from `@status` when we inspect the deployed service.

The actor handles one request at a time. Each database operation gets a
transaction of its own. Here's the complete dispatch procedure.

```scheme
(def (dispatch env db message)
  (match message
    (['get (? string? key)]
     (let (bytes (transaction env (cut lmdb-get <> db key)))
       (and bytes (uncompress bytes))))
    (['put (? string? key) (? u8vector? value)]
     (let (bytes (compress value))
       (transaction env (cut lmdb-put <> db key bytes))
       (u8vector-length value)))
    (['remove (? string? key)]
     (transaction env (cut lmdb-del <> db key))
     #t)
    (else (error "invalid kvstore request"))))
```

`(cut lmdb-get <> db key)` builds a procedure with one argument, the
transaction. The helper starts it, aborts if the operation raises and
commits on success. A commit consumes the transaction even when the commit
itself fails, so the abort handler covers only the operation.

Compression happens before the transaction starts. On a read, the LMDB
binding copies the value into a byte vector, so decompression can wait
until the transaction has ended. We never keep a transaction open while
waiting for another message.

## Part 2. Use the local CLI

The [command-line client](kvstorec.ss) uses the same `call-with-store`.
Run these commands from the same directory as the REPL session.

```sh
.gerbil/bin/kvstorec get crop
# basil
printf 'greenhouse\n' | .gerbil/bin/kvstorec put site
.gerbil/bin/kvstorec get site
# greenhouse
.gerbil/bin/kvstorec remove site
```

Each command runs in a fresh process. The default database is
`kvstore.db` in the working directory. Supply `-d DIRECTORY` after the
command to select another store. The client preserves the bytes exactly,
including the presence or absence of a trailing newline.

```sh
.gerbil/bin/kvstorec put -i gerbil.pkg package
.gerbil/bin/kvstorec get -o package.copy package
cmp gerbil.pkg package.copy
```

For a Scheme datum, let the client encode and decode it.

```sh
printf '((beds . 4) (zone . 2))\n' | .gerbil/bin/kvstorec put-object plan
.gerbil/bin/kvstorec get-object plan
# ((beds . 4) (zone . 2))
```

`put-object` reads one datum and calls `marshal`. The client that runs
`get-object` can be a different process, so its decoder interns the symbols
and keywords it reads. It disallows class reconstruction. The actor handles
the same byte vectors as before. Use `get` on `plan` to retrieve the binary
encoding directly.

## Part 3. Run the actor as an Ensemble service

The [Ensemble tutorial](../ensemble/README.md) explains operator profiles,
servers and grants. For this example everything runs on one workstation.
Start the agent in a separate terminal if it isn't already running. On a
fresh installation, first create a profile with `gerbil ensemble identity new`.

```sh
gerbil ensemble agent
```

### Hand ownership to the supervisor

In the local CLI we supplied the thread, the completion and the shutdown
sequence. An Ensemble supervisor takes care of all three. The
[service factory](kvstore-svc.ss) gives it a name and a procedure to run
each time it starts the actor.

```scheme
(def (new-kvstore-params (config #f)
                         directory: (directory : :string := (service-directory proto:/app/kvstore)))
  => ActorParams
  (let (path (path-expand directory))
    (ActorParams name: proto:/app/kvstore
                 run: (lambda (ready) (run-store ready path)))))
```

We use the same string for the actor's registered name and its protocol.
They serve different purposes. The name locates an actor on a host. The
protocol determines how the actor interprets a request and which grant the
client needs. The service keeps its database under the server's service
directory, separate from the CLI's `kvstore.db`.

The [server declaration](store.ss) assigns the alias `store` and binds
the server to loopback on port 9443. This lets it run alongside the
development server in the Ensemble tutorial.

```scheme
prelude: :std/ensemble/server/lang

(defserver store
  (listen (InetAddress localhost4 9443))
  (announce (InetAddress localhost4 9443))
  (service "/app/kvstore/v0"
    (factory :tutorial/kvstore/kvstore-svc 'new-kvstore-params)))
```

### Deploy and inspect

In the project directory, create the server and inspect its services.
Watch the agent terminal for approval requests.

```sh
gerbil ensemble server create store.ss
gerbil ensemble client inspect store services
```

Find `/app/kvstore/v0` in the result. Its state should be `running`.
For a new database the status is `0`, the entry count we returned from
the control protocol.

### Call the service from a console

Open `gerbil ensemble console` in the project directory. The console
resolves the alias to a host identity. Pair it with the actor name to make
a `Handle`. This is the other kind of `Peer` our client accepts.

```scheme
(import :std/actor :tutorial/kvstore/proto)

(def store
  (Handle (console-peer (current-ensemble-client) "store") proto:/app/kvstore))

(kvstore-put! store "site" (string->utf8 "greenhouse")) ; 10
(utf8->string (kvstore-get store "site"))               ; "greenhouse"
(kvstore-remove! store "site")                          ; #t
(kvstore-get store "site")                              ; #f
```

Approve connection, actor transport and `/app/kvstore/v0` grants when
prompted. The grant for our protocol covers all three operations. If the
application needs read-only clients, put the queries and updates on separate
protocols so that the operator can grant them independently.

The service outlives the console. Exit with `,q` and stop the server when
you're finished.

```sh
gerbil ensemble server stop --server store
```
