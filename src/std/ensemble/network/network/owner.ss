;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Network owner reservation and establishment election state machine
(import :std/error
        :std/io
        :std/sync/mutex-guard
        ../../ucan/did
        ../config)
(export #t)

;; Logical work survives physical failures and retry gaps. Its budget never moves.
;; A zero target denotes adaptive establishment, not an expired authorization.
(defclass NetworkOutgoing
  ((peer            : :string)
   (deadline        : :integer)
   (min-auth-expire : :integer)
   (started?        : :boolean := #f)
   (finished?       : :boolean := #f))
  final: #t)

;; Only the owner transitions these records, under its mutex. A reservation is
;; counted until its worker has completed cleanup, not just until cancellation.
(defclass NetworkReservation
  ((peer        :? :string := #f)
   (generation  :  :integer)
   (work        :? NetworkOutgoing := #f)
   (deadline    :  :integer)
   (expire      :  :integer := 0)
   (socket      :? StreamSocket := #f)
   (identified? :  :boolean := #f)
   (ready?      :  :boolean := #f)
   (retired?    :  :boolean := #f))
  final: #t)

(defclass NetworkPeer
  ((work          :? NetworkOutgoing := #f)
   (opening       :? NetworkReservation := #f)
   (commit-cutoff :? :integer := #f))
  final: #t)

;; This is not Network: no application callbacks, Connections, or worker joins.
(defclass NetworkOwner
  ((host       : :string)
   (limits     : NetworkLimits)
   (peers      : HashTable := (make-hash-table))
   (pending    : :list := [])
   (generation : :integer := 0)
   (commits    : :fixnum := 0)
   (closed?    : :boolean := #f)
   (mutex      : :mutex := (make-mutex 'network-owner)))
  final: #t)

(def (make-network-owner (host : :string)
                         (limits : NetworkLimits))
  => NetworkOwner
  (NetworkOwner host: (normalize-did host) limits: limits))

;; Called under the owner lock. Empty cohorts are removed only after all work
;; retires, so a committed election cannot be retargeted to a retained fallback.
(def (network-peer (self : NetworkOwner)
                   (peer : :string))
  => NetworkPeer
  (when (equal? self.host peer)
    (raise-io-error network-peer "Self connection" peer))
  (or (self.peers.ref peer #f)
      (let (entry (NetworkPeer))
        (self.peers.set! peer entry)
        entry)))

(def (network-prune! (self : NetworkOwner))
  => :void
  (unless (fxzero? (hash-length self.peers))
    (if (null? self.pending)
      ;; Zero-allocation fast path when no pending reservations exist.
      (let (empty [])
        (self.peers.for-each
         (lambda ((peer :- :string) (entry :- NetworkPeer))
           (unless entry.work
             (when entry.commit-cutoff
               (set! entry.commit-cutoff #f)
               (set! self.commits (fx- self.commits 1)))
             (set! empty (cons peer empty)))))
        (when (pair? empty)
          (for-each (lambda ((peer :- :string)) (self.peers.delete! peer)) empty)))
      ;; Single-pass index over pending reservations: O(|pending| + |peers|) instead of
      ;; O(|peers|*|pending|). Lazily allocate peer-min-gen only when an identified
      ;; pending reservation is present.
      (let ((min-unknown #f)
            (peer-min-gen #f)
            (empty []))
        (for-each
         (lambda ((candidate :- NetworkReservation))
           (let ((g candidate.generation)
                 (p candidate.peer))
             (if p
               (let* ((tab (or peer-min-gen
                               (let ((t (make-hash-table-string)))
                                 (set! peer-min-gen t)
                                 t)))
                      (prev (hash-get tab p)))
                 (when (or (not prev) (< g prev))
                   (hash-put! tab p g)))
               (when (or (not min-unknown) (< g min-unknown))
                 (set! min-unknown g)))))
         self.pending)
        (self.peers.for-each
         (lambda ((peer :- :string) (entry :- NetworkPeer))
           (let ((pmin (and peer-min-gen (hash-get peer-min-gen peer))))
             (when (and entry.commit-cutoff
                        (not entry.work)
                        (not (and min-unknown (<= min-unknown entry.commit-cutoff)))
                        (not (and pmin (<= pmin entry.commit-cutoff))))
               (set! entry.commit-cutoff #f)
               (set! self.commits (fx- self.commits 1)))
             (unless (or entry.work entry.commit-cutoff pmin)
               (set! empty (cons peer empty))))))
        (when (pair? empty)
          (for-each (lambda ((peer :- :string)) (self.peers.delete! peer)) empty))))))

;; Called under the owner lock at first local/observed commitment. Never extend
;; the cutoff on repeated calls. Bound history independently of physical capacity:
;; one stalled unknown reservation must not pin unlimited completed peer entries.
(def (network-record-commit! (self : NetworkOwner)
                             (entry : NetworkPeer))
  => :void
  (unless entry.commit-cutoff
    (when (fx>= self.commits self.limits.election-history)
      (raise-io-error network-record-commit! "Pending election history capacity exhausted"))
    (set! entry.commit-cutoff self.generation)
    (set! self.commits (fx+ self.commits 1))))

(def (network-owner-work? (self : NetworkOwner)
                          (peer : :string))
  => :boolean
  (do-with-lock self.mutex
    (using (entry (self.peers.ref peer #f) :? NetworkPeer)
      (and entry entry.work #t))))

;; Return the existing logical work unchanged to join it. Opening/committed work
;; cannot be displaced by a newly requested outgoing attempt; #f means join the
;; existing election instead. No physical capacity is consumed here.
(def (network-outgoing! (self            : NetworkOwner)
                        (peer            : :string)
                        (deadline        : :integer)
                        (min-auth-expire : :integer))
  => (Maybe NetworkOutgoing)
  (let (peer (normalize-did peer))
    (do-with-lock self.mutex
      (when self.closed?
        (raise-io-closed network-outgoing! "Owner closed"))
      (using (entry (network-peer self peer) :- NetworkPeer)
        (or entry.work
            (and (not entry.opening) (not entry.commit-cutoff)
                 (let (work (NetworkOutgoing peer: peer deadline: deadline
                                             min-auth-expire: min-auth-expire))
                   (set! entry.work work)
                   work)))))))

;; The connector worker calls this after its entire retry driver has finished.
(def (network-finish-outgoing! (self : NetworkOwner)
                               (work : NetworkOutgoing))
  => :void
  (do-with-lock self.mutex
    (unless work.finished?
      (set! work.finished? #t)
      (using (entry (self.peers.ref work.peer #f) :- NetworkPeer)
        (set! entry.work #f))
      (network-prune! self))))

;; #f work reserves an unidentified incoming transport. Outgoing reservations
;; are registered under the expected DID before dialing. Capacity failure returns
;; #f without consuming a slot or activating previously unstarted logical work.
(def (network-reserve! (self     :  NetworkOwner)
                       (work     :? NetworkOutgoing)
                       (deadline :  :integer))
  => (Maybe NetworkReservation)
  (do-with-lock self.mutex
    (when self.closed?
      (raise-io-closed network-reserve! "Owner closed"))
    (when (and work work.finished?)
      (raise-io-closed network-reserve! "Outgoing work finished"))
    (and (fx< (length self.pending) self.limits.pending-connections)
         (let (candidate
               (NetworkReservation generation: (+ self.generation 1)
                                   work: work peer: (and work work.peer)
                                   deadline: (if work work.deadline deadline)))
           (set! self.generation (+ self.generation 1))
           (when work (set! work.started? #t))
           (set! self.pending (cons candidate self.pending))
           candidate))))

;; Called only after transport/Unix proof. Identity registration is not UCAN
;; authorization. The expected outgoing identity may not be replaced.
(def (network-identify! (self : NetworkOwner)
                        (candidate : NetworkReservation)
                        (peer : :string))
  => :void
  (let (peer (normalize-did peer))
    (do-with-lock self.mutex
      (when (or self.closed? candidate.retired?)
        (raise-io-closed network-identify! "Owner or reservation closed"))
      (when (and candidate.peer (not (equal? candidate.peer peer)))
        (raise-io-error network-identify! "Unexpected peer identity" peer))
      (network-peer self peer)
      (set! candidate.peer peer)
      (set! candidate.identified? #t)
      ;; Resolving to another peer can release old tombstones immediately.
      (network-prune! self))))

;; Atomically replace the raw view with its upgraded view, or reject shutdown.
;; Setup still owns cleanup until handoff. Rejection closes outside the mutex;
;; a shutdown snapshot holding the old raw view is safe at the SSL boundary.
(def (network-attach! (self : NetworkOwner)
                      (candidate : NetworkReservation)
                      (socket : StreamSocket))
  => :void
  (unless (do-with-lock self.mutex
            (and (not self.closed?) (not candidate.retired?)
                 (begin (set! candidate.socket socket) #t)))
    (socket.close)
    (raise-io-closed network-attach! "Owner or reservation closed")))

;; Readiness is never exclusive, particularly at the larger DID. The driver
;; reports this only after authorization/advisory admission and peer readiness.
(def (network-ready! (self : NetworkOwner)
                     (candidate : NetworkReservation)
                     (expire : :integer))
  => :void
  (do-with-lock self.mutex
    (when (or self.closed? candidate.retired?)
      (raise-io-closed network-ready! "Owner or reservation closed"))
    (unless candidate.identified?
      (raise-context-error network-ready! "Identity not proven"))
    (set! candidate.expire expire)
    (set! candidate.ready? #t)))

;; Nonblocking transition: 'wait retains a viable fallback; 'duplicate cannot
;; open in this cohort; 'opening grants exclusive ownership. The larger endpoint
;; calls only AFTER receiving the smaller endpoint's committing ACCEPT, never as
;; a prerequisite for sending readiness or preparing the opposite attempt.
(def (network-claim-opening! (self      : NetworkOwner)
                             (candidate : NetworkReservation)
                             (now       : :integer))
  => :symbol
  (do-with-lock self.mutex
    (when (or self.closed? candidate.retired?)
      (raise-io-closed network-claim-opening! "Owner or reservation closed"))
    (when (>= now candidate.deadline)
      (raise-timeout network-claim-opening! "Establishment deadline expired"))
    (unless candidate.ready?
      (raise-context-error network-claim-opening! "Candidate not ready"))
    (when (>= now candidate.expire)
      (raise-io-closed network-claim-opening! "Candidate authorization expired"))
    (using (entry (self.peers.ref candidate.peer #f) :- NetworkPeer)
      (cond
       ((eq? entry.opening candidate) 'opening)
       (entry.commit-cutoff
        (if (<= candidate.generation entry.commit-cutoff) 'duplicate 'wait))
       (entry.opening 'wait)
       ((and (string<? self.host candidate.peer)
             entry.work entry.work.started? (not entry.work.finished?)
             (< now entry.work.deadline)
             (or (zero? entry.work.min-auth-expire) (< now entry.work.min-auth-expire))
             (not (eq? candidate.work entry.work)))
        'wait)
       (else
        ;; The larger endpoint has already observed the remote commit.
        (unless (string<? self.host candidate.peer)
          (network-record-commit! self entry))
        (set! entry.opening candidate)
        'opening)))))

;; The caller holds the public mutex. A blocked preferred credential worker need
;; not produce another notification when its original viability budget expires.
(def (network-opening-deadline (self      : NetworkOwner)
                               (candidate : NetworkReservation))
  => :integer
  (do-with-lock self.mutex
    (using (entry (self.peers.ref candidate.peer #f) :- NetworkPeer)
      (let (deadline (min candidate.deadline candidate.expire))
        (if (and (not entry.opening) (not entry.commit-cutoff)
                 (string<? self.host candidate.peer)
                 entry.work entry.work.started? (not entry.work.finished?)
                 (not (eq? candidate.work entry.work)))
          ;; Even if expiry passed while acquiring this lock, wake immediately
          ;; and let claim-opening! re-evaluate instead of sleeping past it.
          (let (deadline (min deadline entry.work.deadline))
            (if (zero? entry.work.min-auth-expire) deadline
                (min deadline entry.work.min-auth-expire)))
          deadline)))))

;; The smaller endpoint calls immediately BEFORE committing ACCEPT to output.
;; This marker survives selected-candidate retirement until the whole cohort ends.
(def (network-commit! (self : NetworkOwner)
                      (candidate : NetworkReservation)
                      (now : :integer))
  => :void
  (do-with-lock self.mutex
    (when (or self.closed? candidate.retired?)
      (raise-io-closed network-commit! "Owner or reservation closed"))
    (when (>= now candidate.deadline)
      (raise-timeout network-commit! "Establishment deadline expired"))
    (when (>= now candidate.expire)
      (raise-io-closed network-commit! "Candidate authorization expired"))
    (using (entry (self.peers.ref candidate.peer #f) :- NetworkPeer)
      (unless (eq? entry.opening candidate)
        (raise-context-error network-commit! "Candidate does not own opening"))
      (network-record-commit! self entry))))

;; Worker cleanup must finish before calling. No I/O or callbacks under this lock.
;; Retiring a physical failure does not retire the connector's logical work.
(def (network-retire! (self      : NetworkOwner)
                      (candidate : NetworkReservation))
  => :void
  (do-with-lock self.mutex
    (network-retire-locked! self candidate)))

;; Shared by completed cleanup and checked publication, with the owner mutex held.
(def (network-retire-locked! (self      : NetworkOwner)
                             (candidate : NetworkReservation))
  => :void
  (unless candidate.retired?
    (set! candidate.retired? #t)
    (set! candidate.socket #f)
    (set! self.pending (remq1 candidate self.pending))
    (when candidate.peer
      (using (entry (self.peers.ref candidate.peer #f) :- NetworkPeer)
        (when (eq? entry.opening candidate) (set! entry.opening #f))))
    (network-prune! self)))

;; Begin shutdown, interrupting every attached transport before any future joins.
;; Continue cleanup on close errors and rethrow the first; do not hide failures.
;; Reservations remain counted until workers retire. This is NOT Network.close.
(def (network-shutdown! (self : NetworkOwner))
  => :void
  (let ((sockets
         (do-with-lock self.mutex
           (if self.closed? []
               (begin
                 (set! self.closed? #t)
                 (filter-map (lambda ((candidate :- NetworkReservation)) candidate.socket)
                             self.pending)))))
        (errors []))
    (for-each
      (lambda ((socket :- StreamSocket))
        (try (socket.close) (catch (e) (set! errors (cons e errors)))))
      sockets)
    (unless (null? errors)
      (raise (last errors)))))
