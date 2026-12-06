;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Shared connection record definitions and late-bound hook table
(import (only-in :gerbil/runtime/util __cow-cell-load __cow-cell-store!)
        :std/error
        :std/io/interface
        :std/net/address
        :std/struct/queue
        :std/time/time
        :std/time/timeout
        ../../ucan/interface
        ../interface
        ../auth
        ../handshake
        ../config
        ../wire
        ../renewal
        ../stream)
(export #t)

(deftype @NetworkConnection NetworkConnection)
(deftype @ConnectionOpening ConnectionOpening)
(deftype @ConnectionParent ConnectionParent)

;; These records are private implementation contracts, not a Connection facade.
;; One caller serializes ALL transitions, including fill, close and release.
;; error defaults to raw closed state; parent-owned fatal paths replace it before
;; publishing closed?. Raw API closed checks keep their contextual Closed errors.
(defclass ConnectionScheduler
  ((limits         :  ConnectionLimits)
   (quantum        :  :fixnum)
   (control-limit  :  :integer)
   (controls       :  Queue := (make-Queue))
   (streams        :  Queue := (make-Queue))
   (stream-map     :  HashTable := (make-hash-table-eqv))
   (stream-io-map  :  HashTable := (make-hash-table-eq))
   (control-frames :  :fixnum := 0)
   (control-bytes  :  :fixnum := 0)
   (control-run    :  :fixnum := 0)
   (protected?     :  :boolean := #f)
   (renewal-frames :  :fixnum := 0)
   (renewal-bytes  :  :fixnum := 0)
   (in-flight      :  :t := #f)
   (closed?        :  :boolean := #f)
   (error          :  :t := (Closed "Scheduler closed" where: 'connection-scheduler-close!))
   (parent-owned?  :  :boolean := #f)
   (parent         :? @ConnectionParent := #f))
  final: #t)

;; Reserved controls and unselected managed FIN/credit have no serialized storage.
;; DATA borrows a ring slice; callers must not retain any buffers after release.
(defclass ConnectionWork
  ((owner      :  ConnectionScheduler)
   (type       :  :fixnum)
   (id         :  :integer)
   (size       :  :fixnum)
   (state      :  :symbol := 'reserved)
   (stream     :? StreamIO := #f)
   (opening    :? @ConnectionOpening := #f)
   (renewal    :? RenewalRound := #f)
   (request    :? RenewalRequest := #f)
   (protected? :  :boolean := #f)
   (header     :  :u8vector := #u8())
   (bytes      :  :u8vector := #u8())
   (start      :  :fixnum := 0)
   (end        :  :fixnum := 0))
  final: #t)

;; Bounded by the live registry, never lifetime IDs. Credit may reference the next
;; pending update while self.in-flight owns the previous one. Retain reset? through
;; completion to suppress duplicates until the parent actually removes this entry.
(defclass ConnectionStream
  ((id     :  :integer)
   (io     :  StreamIO)
   (credit :? ConnectionWork := #f)
   (fin    :? ConnectionWork := #f)
   (reset  :? ConnectionWork := #f)
   (reset? :  :boolean := #f))
  final: #t)

;; ALL scheduler transitions go through mx. The scheduler field is internal
;; observation only: never mix raw transitions with a running parent. One service
;; thread continues while the writer/output consumer borrows its ONE work item.
(defclass ConnectionParent
  ((scheduler     :  ConnectionScheduler)
   (mx            :  :mutex := (make-mutex 'connection-parent))
   (wake          :  StreamWake := (StreamWake))
   (worker        :? :thread := #f)
   (reader-worker :? :thread := #f)
   (writer-worker :? :thread := #f)
   (started?      :  :boolean := #f)
   (initiator?    :  :boolean := #f)
   (local-open-id :  :integer := 0)
   (peer-open-id  :  :integer := 0)
   (connection    :? @NetworkConnection := #f)
   (socket        :? StreamSocket := #f)
   (expire        :? :integer := #f)
   (closed?       :  :boolean := #f)
   (error         :  :t := #f))
  final: #t)

;; The Network owns connection notifications and invokes activate only after
;; CONFIRM/setup handoff. Stream admission/notifications belong to this connection.
(defclass NetworkConnection
  ((this           : Connection)
   (network        : Network)
   (monitor        : NetworkMonitor)
   (candidate      : Handshake)
   (config         : NetworkConfig)
   (parent         : ConnectionParent)
   (address        : Address)
   (peer-address   : Address)
   (ready?         : :boolean)
   (openings       : :list)
   (renewal        : RenewalScope)
   (renewal-cv     : :condvar)
   (timeout-mx     : :mutex)
   (input-timeout  : IOTimeout)
   (output-timeout : IOTimeout))
  final: #t
  constructor: :init!)

;; One reservation per stream, retained through its worker/notifications, protocol
;; controls and actual IO retirement. No detached admission queue or task backlog.
(defclass ConnectionOpening
  ((owner         :  NetworkConnection)
   (direction     :  :fixnum)
   (deadline      :  :integer)
   (protocol      :  :string := "")
   (required      :  :integer := 0)
   (expire        :  :integer := 0)
   (peer-window   :  :integer := 0)
   (id            :  :integer := 0)
   (auth          :? Token := #f)
   (linked?       :  :boolean := #f)
   (renewal       :? RenewalScope := #f)
   (blobs         :  :list := [])
   (tokens        :  :vector := #())
   (phase         :  :symbol := 'preparing)
   (pending?      :  :boolean := #t)
   (accepted?     :  :boolean := #f)
   (success?      :  :boolean := #f)
   (cancelled?    :  :boolean := #f)
   (cancel-send?  :  :boolean := #f)
   (cancel-reason :  :fixnum := reason-cancelled)
   (staging?      :  :boolean := #f)
   (error         :  :t := #f)
   (io            :? StreamIO := #f)
   (stream        :? Stream := #f)
   (registered?   :  :boolean := #f)
   (notified?     :  :boolean := #f)
   (control       :? ConnectionWork := #f)
   (terminal      :? ConnectionWork := #f)
   (worker        :? :thread := #f)
   (done?         :  :boolean := #f)
   (cv            :  :condvar := (make-condition-variable 'stream-admission)))
  final: #t)

;; Immutable late-bound dispatch table breaking cross-layer call cycles.
;; Populated once when `std/ensemble/network/connection` loads; calls before
;; initialization fail closed with a context error.
(defstruct %ConnectionOps
  ((opening-select! :- :procedure)
   (opening-released! :- :procedure)
   (opening-cancel! :- :procedure)
   (reap-openings! :- :procedure)
   (service-openings! :- :procedure)
   (dispatch-opening! :- :procedure)
   (protect-renewal! :- :procedure)
   (protect-renewal-locked! :- :procedure)
   (renewal-scopes :- :procedure)
   (renewal-workers :- :procedure)
   (renewal-request-select! :- :procedure)
   (renewal-select! :- :procedure)
   (renewal-released! :- :procedure)
   (renewal-dispatch! :- :procedure)
   (renewal-thread :- :procedure)
   (renewal-settle! :- :procedure)
   (renewal-service! :- :procedure)
   (renewal-reap! :- :procedure)
   (renewal-close! :- :procedure))
  final: #t)

(def __connection-ops-cell (vector #f))

(def (%connection-ops-init! (ops : %ConnectionOps))
  (__cow-cell-store! __connection-ops-cell ops)
  (void))

(def (%connection-ops) => %ConnectionOps
  (let ((ops (__cow-cell-load __connection-ops-cell)))
    (unless ops
      (raise-context-error %connection-ops "connection module hooks not initialized"))
    (:- ops %ConnectionOps)))

(defrule (%call-conn-op acc arg ...)
  ((acc (%connection-ops)) arg ...))
