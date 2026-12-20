;;; -*- Gerbil -*-
;;; © vyzo
;;; ensemble host interface
(import :std/io/interface
        :std/actor/host
        :std/actor/message
        :std/actor/serde
        :std/serde/interface
        :std/serde/deserialize
        :std/crypto/pkey
        :std/net/address/types
        :std/time/timeout
        ../network/snapshot
        (only-in ./supervisor/interface Supervisor)
        (prefix-in ../ucan/interface ucan/))
(export #t
        (import: ../network/snapshot))

;; Host provides actor, resolver and capability-context facades.
;; Application streams are owned by callers and registered incoming handlers.
;; See interface.md for ownership, callback concurrency and shutdown.

(deftype @Network Network)

;; Registered identity and aliases, without a live LocalActor/thread reference.
(defclass ActorInfo
  ((handle  :  Handle)
   (aliases :~ (list-of? string?) :- :list))
  final: #t)

(defobject-untaint ActorInfo)

;; Borrowed connection metadata only; no close, timeouts or stream admission.
;; Returned metadata is immutable by convention; expire is a current observation.
(interface Connection
  ;; Read-only network facade, never the owning Network or its control facade.
  (network)
  => @Network

  ;; Local endpoint address.
  (address)
  => Address

  ;; Remote host DID and endpoint address.
  (peer)
  => :string

  (peer-address)
  => Address

  ;; DIRECTION-IN or DIRECTION-OUT, as in Connection.
  (direction)
  => :fixnum

  ;; Last installed negotiated expiration in absolute Unix seconds.
  (expire)
  => :integer)

;; Independent read-only network surface, not a subtype of the owning Network.
;; Registry results are immutable-by-convention snapshots, not liveness promises.
(interface Network
  ;; Local host DID, available even after network close.
  (host)
  => :string

  ;; Snapshot of current peer DIDs.
  (peers)
  => :list

  ;; Snapshot of borrowed Connection facades, never full Connections.
  (connections)
  => :list

  ;; Readable StreamInfo snapshots of active streams; no stream IO or authority.
  (streams)
  => :list

  ;; Snapshot of bound listening Address objects.
  (listening)
  => :list)

;; Application-owned stream authority; closing it does not close its connection.
;; Only this view has stream IO and timeout setters; metadata cannot widen access.
(interface (Stream NetworkTimeout Closer)
  ;; Borrowed connection metadata facade, never the owning Connection.
  (connection)
  => Connection

  ;; Logical identifier within the connection.
  (id)
  => :integer

  ;; DIRECTION-IN or DIRECTION-OUT, as in Stream.
  (direction)
  => :fixnum

  ;; Protocol identifier, borrowed and immutable by convention.
  (protocol)
  => :string

  ;; Last installed stream credential expiration in absolute Unix seconds.
  (expire)
  => :integer

  ;; Stream IO handles only; closing reader aborts, closing writer drains then FIN.
  (reader)
  => Reader

  (writer)
  => Writer)

;; interface for handlers of protocol streams
(interface StreamHandler
  ;; Runs in a fresh Host-owned actor thread. Normal return transfers cleanup
  ;; responsibility to the application; an exception closes the stream.
  (handle-stream! (stream : Stream))
  => :void

  ;; invoked when a stream handler is automatically removed because it expired.
  (on-expire)
  => :void

  ;; Invoked on explicit removal or Host shutdown, once per unconsumed registration.
  ;; Successful one-shot admission transfers ownership to handle-stream! instead.
  (on-remove)
  => :void
  )

;; Host-mediated application streams; opening a stream acquires no peer keepalive.
(interface (NetworkControl Network)
  ;; Establish/reuse a renewable connection and retain peer-level recovery
  ;; interest until this independently owned handle is closed. Does not open a
  ;; stream. Concurrent callers share the existing bounded recovery cycle.
  (ensure-connection! (peer : :string))
  => Closer

  ;; Resolve/reuse the peer, renew its finite connection lease and open a stream
  ;; linked to that lease. auth is an optional stream DELEGATE parent; connection
  ;; authorization uses the Host context. The actor transport protocol is reserved.
  ;; An explicit expire selects a finite stream deadline instead of lease linkage.
  (open-stream! (peer     :  :string)
                (protocol :  :string)
                (auth     :? ucan/Token := #f)
                expire: (expire :? :integer := #f))
  => Stream

  ;; Register an exact protocol, rejecting a live duplicate or the actor protocol.
  ;; expire is an absolute Unix deadline; #f keeps the registration until removal.
  ;; one-shot atomically removes the registration on the first admitted stream,
  ;; without invoking on-remove. Failed authorization/capacity checks do not consume it.
  (add-stream-handler! (protocol : :string)
                       (handler  : StreamHandler)
                       expire: (expire :? :integer := #f)
                       one-shot: (one-shot? : :boolean := #f))
  => :void

  ;; Stop new admissions without closing already accepted streams. Returns #t
  ;; only when a live registration was removed. Notifications are asynchronous.
  (remove-stream-handler! (protocol : :string))
  => :boolean)

;; Borrowed service-facing resolver: local storage, discovery and configuration.
;; Return ordinary address values and DIDs; registration/result records stay internal.
(interface Resolver
  ;; Local addresses first; discover on a miss when the resolver actor is enabled.
  (lookup-addresses (host : :string))
  => :list

  ;; Effective local aliases first, then discovery. Results are distinct host DIDs.
  (lookup-hosts (alias : :string)
                limit: (limit :? :fixnum := #f))
  => :list

  ;; Install a complete static entry; an empty address list clears it.
  (add-host! (host      :  :string)
             (addresses :~ (list-of? Address?) :- :list)
             aliases: (aliases :~ (list-of? string?) :- :list := []))
  => :void

  ;; Require an existing nonempty static bootstrap route, including on duplicate add.
  (add-upstream! (upstream : Handle))
  => :boolean

  ;; Remove membership without deleting the host's static routes.
  (remove-upstream! (upstream : Handle))
  => :boolean

  ;; Snapshot of upstream Handles; empty when discovery is disabled.
  (upstreams)
  => :list)

;; Borrowed inspection/verification and Host-bound grant issuance.
;; No private keys, arbitrary signing, saved tokens or anchor mutation.
(interface CapabilityContext
  ;; Strictly normalize an Ed25519 DID; return a borrowed read-only string.
  (normalize-did (did : :string))
  => :string

  ;; Immutable-by-convention snapshot of principal DIDs, never private keys.
  (principals)
  => :list

  ;; Borrow the public key for a DID; callers must not mutate or destroy it.
  (public-key (did : :string))
  => PubKey

  ;; Verify signatures, lifetime, narrowing and trust without signing/mutation.
  (verify (token : ucan/Token))
  => ucan/VerificationResult

  ;; Issue a root grant as this Host only; do not save it or install trust.
  (grant! (type     :~ (one-of ,ucan/DELEGATE ,ucan/INVOKE ,ucan/BROADCAST) :- :fixnum)
          (audience :  :string)
          (subject  :  :string)
          (protocol :  :string)
          (expire   :  :integer)
          (group    :? :string := #f))
  => ucan/Token

  ;; Immutable-by-convention snapshot of root DIDs, not input/output anchors.
  (roots (implicit? : :boolean := #t))
  => :list)

;; Owning aggregate. Each accessor returns a cached, borrowed concrete facade
;; implementing only its role (and declared bases), not a recast owning object.
;; Full references remain private by convention, not a process-inspection barrier.
(interface (Host Closer)
  ;; Narrow actor interaction facade; Host itself is not an ActorHost.
  (actor-host)
  => ActorHost

  ;; One ActorInfo per registered live actor, including unsupervised actors.
  (actors)
  => :list

  ;; Cached local supervision facade, lazily owned by this Host.
  (supervisor)
  => Supervisor

  ;; Cached control facade; borrowed metadata never exposes backend ownership.
  (network-control)
  => NetworkControl

  ;; Always available; resolver-config: #f disables discovery only.
  (resolver)
  => Resolver

  (capability-context)
  => CapabilityContext)

;; Ambient Host for the current dynamic extent, or #f when no Host is installed.
;; Host startup also binds current-actor-host to its actor-host facade.
(def current-host
  (make-parameter #f))
