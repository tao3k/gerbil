;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Shared network orchestration records, wait-lock helpers, and liveness checks
(import :std/error
        :std/sync/mutex-guard
        :std/time/time
        ../../ucan/interface
        ../config
        ../connection
        ../connector
        ../interface
        ../listener
        ../log
        ../thread
        ./owner)
(export #t)

;; The public mutex precedes the election mutex and any parent mutex. Socket IO,
;; application callbacks and joins never run under it. A session is shared by
;; callers, not owned by the caller that happened to initiate establishment.
(defclass NetworkSession
  ((peer         :  :string)
   (deadline     :  :integer)
   (state        :  :symbol := 'pending)
   (active       :  :fixnum := 0)
   (connection   :? NetworkConnection := #f)
   (renewable?   :  :boolean := #f)
   (seed         :? Token := #f)
   (policy-owner :? NetworkConnection := #f)
   (work         :? NetworkOutgoing := #f)
   (credentials  :? ConnectorCredentials := #f)
   (failed?      :  :boolean := #f)
   (error        :  :t := #f))
  final: #t)

;; A job owns either listener setup/lifetime or candidate setup/connection lifetime.
;; done? means cleanup finished; only the supervisor removes a handle after joining.
(defclass NetworkJob
  ((worker     :? :thread := #f)
   (done?      : :boolean := #f)
   (listener   :? Listener := #f)
   (connection :? NetworkConnection := #f)
   (status     : :symbol := 'pending)
   (error      : :t := #f))
  final: #t)

(defclass EnsembleNetwork
  ((this      : Network)
   (acceptor  : ListenerMonitor)
   (context   : CapabilityContext)
   (monitor   : NetworkMonitor)
   (owner     : NetworkOwner)
   (config    : NetworkConfig)
   (tls       : :foreign)
   (mutex     : :mutex)
   (cv        : :condvar)
   (sessions  : HashTable)
   (jobs      : :list)
   (closed?   : :boolean)
   (worker    :? :thread))
  final: #t
  constructor: :init!)

(defmethod {:init! EnsembleNetwork}
  (lambda (self
           (context : CapabilityContext)
           (monitor : NetworkMonitor)
           (owner   : NetworkOwner)
           (config  : NetworkConfig)
           (tls     : :foreign))
    (set! self.context context)
    (set! self.monitor monitor)
    (set! self.owner owner)
    (set! self.config config)
    (set! self.tls tls)
    (set! self.mutex (make-mutex 'network))
    (set! self.cv (make-condition-variable 'network))
    (set! self.sessions (make-hash-table))
    (set! self.jobs [])
    (set! self.this (Network self))
    (set! self.acceptor (ListenerMonitor self))))

;; One adapter per driver; outgoing retries replace only the physical reservation.
;; opened? records normal callback return, independently of connection liveness.
(defclass NetworkSetup
  ((network     : EnsembleNetwork)
   (job         : NetworkJob)
   (session     :? NetworkSession := #f)
   (reservation :? NetworkReservation := #f)
   (opened?     : :boolean := #f)
   (published?  : :boolean := #f)
   (terminal?   : :boolean := #f))
  final: #t)

;; Owned-mutex guard with dynamic unwinding (`with-unwind-protect`), safe under
;; async cancellation and CV wait release/relock.
(defrule (with-network-wait-lock value body ...)
  (using (network value :- EnsembleNetwork)
    (with-owned-mutex-wait network.mutex body ...)))

(def (network-wait! (self     : EnsembleNetwork)
                    (deadline : :t := #f))
  => :void
  (%cv-wait-relock! self.mutex self.cv deadline)
  (void))

;; Called under the public mutex; the worker cannot enter user code until its
;; handle and ownership are published. A failed spawn leaves no retained job.
(def (network-start-job! (self : EnsembleNetwork)
                         (job  : NetworkJob)
                         (proc : :procedure))
  => :void
  (set! job.worker
    (spawn-network-thread 'network-job
     (lambda ()
       (do-with-lock self.mutex (void))
       (unwind-protect
         (proc)
         (do-with-lock self.mutex
           (set! job.done? #t)
           (%cv-broadcast! self.cv))))))
  (set! self.jobs (cons job self.jobs)))

(def (network-check-open! (self : EnsembleNetwork))
  => :void
  (when self.closed?
    (raise-io-closed network "Network closed")))

;; Called with the public mutex, then the parent mutex. Metadata is retained by
;; the concrete connection; a closed parent is not a reusable registry entry.
(def (network-connection-live? (conn : NetworkConnection))
  => :boolean
  (do-with-lock conn.parent.mx
    (and conn.ready? (not conn.parent.closed?)
         (> conn.parent.expire (current-time-seconds)))))

(def (network-allow-connection? (self      : EnsembleNetwork)
                                (peer      : :string)
                                (direction : :fixnum))
  => :boolean
  (do-with-lock self.mutex (network-check-open! self))
  (try
    (self.monitor.allow-connection? peer direction)
    (catch (e)
      (unless (Closed? e)
        (log.error "Connection admission callback failed"
                   peer: peer exception: (exception->string e)))
      (raise e))))
