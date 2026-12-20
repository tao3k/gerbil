;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Resolver actor core, local registry, and runtime upstream control
(import :std/error
        (only-in :std/log deflogger log-errors)
        :std/interface
        (only-in :std/io/interface Closer)
        (only-in :std/list/alist arem aset)
        (only-in :std/list/list delete-duplicates/hash)
        :std/time/time
        :std/time/precise
        :std/sync/completion
        ../util
        :std/sync/threads
        :std/actor
        :std/ensemble/host/addrbook/interface
        :std/ensemble/host/addrbook/codec
        (only-in :std/ensemble/host/addrbook/db RegistrationConflict?)
        ../thread
        ./interface
        ./util
        ./proto)
(export new-resolver
        resolver-quiesce!
        resolver-resolve-host/deadline
        resolver-test-snapshot)

(deflogger log name: "/ensemble/host/resolver")

(defrule (resolver-log-errors expr ...)
  (log-errors log.debug expr ...))

(def (resolver-log-exception (error : :t))
  => :void
  (log.debug "resolver worker failed" exception: (exception->string error)))

(defclass resolver-actor
  ((book           :  AddressBook)
   (config         :  ResolverConfig)
   (owner          :  :thread)
   (peer           :  LocalActor)
   (handle         :  Handle)
   (mutex          :  :mutex)
   (topology-mutex :  :mutex)
   (closing?       :  :boolean)
   (closed?        :  :boolean)
   ;; Bounded by response capacity, including finishing actors. Admission reaps
   ;; dead handles; Host can join the remainder after the owner has stopped.
   (workers        :  :list)
   (upstreams      :  :list)
   (epochs         :  :list)
   (peer-cursor    :  :fixnum)
   (next-epoch     :  :integer)
   (revision       :  :integer)
   (this           :? Resolver))
  final: #t)

(def (sorted-handles (handles : :list))
  => :list
  (list-sort resolver-handle<? handles))

(def (initial-epochs (handles : :list))
  => :list
  (let loop ((rest handles) (epoch 1) (result []))
    (if (null? rest)
      (reverse! result)
      (loop (cdr rest) (1+ epoch) (cons (cons (car rest) epoch) result)))))

(def (prepare-new-seeds (book      : AddressBook)
                        (self      : Handle)
                        (config    : ResolverConfig)
                        (upstreams :~ (list-of? Handle?) :- :list))
  => :list
  (delete-duplicates/hash
   (map (lambda ((raw :- Handle))
          (admit-resolver-upstream book (normalize-resolver-handle raw config) self))
        upstreams)
   from-end?: #t))

(def (usable-reply-route? (envelope : Envelope))
  => :boolean
  (and envelope.continue
       (not (envelope-expired? envelope))))

(def (closing-now? (self : resolver-actor))
  => :boolean
  (do-with-lock self.mutex self.closing?))

;; Reserve one bounded starting position only when a query will actually forward.
;; Caller supplies the already filtered immutable snapshot.
(def (reserve-candidate-order (self       : resolver-actor)
                              (candidates : :list)
                              (deadline   : :real))
  => (Maybe :list)
  (do-with-lock self.topology-mutex
    (when (closing-now? self)
      (raise-io-closed Resolver "resolver is closed"))
    (and (time-seconds-before? deadline)
         (let* ((count (length candidates))
                (offset (fxmodulo self.peer-cursor count)))
           (set! self.peer-cursor (fxmodulo (fx+ offset 1) count))
           (let split ((rest candidates) (remaining offset) (prefix []))
             (if (fxzero? remaining)
               (append rest (reverse! prefix))
               (split (cdr rest) (fx- remaining 1) (cons (car rest) prefix))))))))

;; Caller holds topology-mutex. Delegation never replaces the selected membership.
(def (resolver-attempt-live? (self     : resolver-actor)
                             (upstream : Handle)
                             (epoch    : :integer)
                             (deadline : :real))
  => :boolean
  (when (closing-now? self)
    (raise-io-closed Resolver "resolver is closed"))
  (and (time-seconds-before? deadline)
       (= (aget upstream self.epochs 0) epoch)))

;; Wire decoders raise Error as well as ContractViolation/IOError. Only validation
;; runs here, never storage or transport; runtime exceptions and raised non-errors
;; still propagate. Validation is repeated after acquiring the acceptance lock.
(def (validate-learned-answer (self    : resolver-actor)
                              (reply   : !ResolveResult)
                              (request : :t))
  => (Maybe ResolutionResult)
  (with-catch
   (lambda (e) (if (Error? e) #f (raise e)))
   (lambda ()
     (validate-resolve-result reply request (current-time-seconds) self.config))))

;; Acceptance and removal serialize on topology-mutex. Each book transaction is
;; independent: failures/deadlines preserve prior commits but cannot return late found.
(def (accept-learned-answer (self     : resolver-actor)
                            (upstream : Handle)
                            (epoch    : :integer)
                            (request  : :t)
                            (reply    : !ResolveResult)
                            (deadline : :real))
  => (:- !Result)
  (do-with-lock self.topology-mutex
    (let/cc return
      (let ((exhausted (!OK (!ResolveResult query-id: reply.query-id
                                            status: resolver-result-exhausted
                                            registrations: [])))
            (live []))
        (def (check-live!)
          (unless (resolver-attempt-live? self upstream epoch deadline)
            (return exhausted)))
        (check-live!)
        ;; A whole answer can expire while waiting for the lock. Reject it before
        ;; the first write, separately from any failure in book IO below.
        (using (validated (validate-learned-answer self reply request) :? ResolutionResult)
          (check-live!)
          (unless validated (return exhausted))
          (unless (fx= validated.status resolver-result-found)
            (return (if (fx= validated.status resolver-result-not-found)
                      (!OK reply) exhausted)))
          (for-each
            (lambda ((record :- HostRegistration))
              (check-live!)
              (unless
                  (with-catch
                   (lambda (e)
                     (if (or (RegistrationConflict? e) (ContractViolation? e))
                       #f
                       (raise e)))
                   (lambda ()
                     (self.book.update-host-registration! record)
                     #t))
                (check-live!)
                (return exhausted))
              (check-live!)
              ;; Only DIDs in the validated answer may contribute. A newer record
              ;; can have removed the alias; unrelated local alias hits cannot rescue it.
              (for-each
                (lambda ((retained :- HostRegistration))
                  (when (and retained.issued-at
                             (if (!ResolveHost? request)
                               (using (request :- !ResolveHost)
                                 (string=? retained.host request.host))
                               (using (request :- !ResolveName)
                                 (member request.alias retained.aliases))))
                    (set! live (cons retained live))))
                (self.book.host-addresses record.host))
              (check-live!))
            validated.registrations))
        ;; Earlier reads may have expired while later records were written/read.
        (let* ((now (current-time-seconds))
               (records (filter (lambda ((record :- HostRegistration))
                                  (and record.expire (> record.expire now)))
                                (reverse! live)))
               (result (if (pair? records)
                         (resolver-local-hit records reply.query-id self.config)
                         exhausted)))
          (check-live!)
          result)))))

;; Host ingress owns delegated reply authority. This actor correlates and validates
;; answers, consuming junk without resetting its deadline or replying to it.
(def (downstream-attempt (self             : resolver-actor)
                         (candidate        : Handle)
                         (epoch            : :integer)
                         (request          : :t)
                         (wire-expire      : :integer)
                         (attempt-deadline : :real))
  => (:- (Maybe !ResolveResult))
  (let* ((reply-protocol (actor-next-interaction-protocol!))
         (source (actor-local-peer))
         (query-envelope
          (Envelope source: source dest: candidate message: request
                    protocol: proto:/ensemble/resolver
                    continue: (Continue protocol: reply-protocol)
                    expire: wire-expire)))
    (let/cc return
      (def (check-live!)
        (unless (do-with-lock self.topology-mutex
                  (resolver-attempt-live? self candidate epoch attempt-deadline))
          (log.debug "resolver upstream attempt retired"
                     worker: (actor-local-name) upstream: candidate epoch: epoch
                     protocol: reply-protocol
                     reason: (if (time-seconds-before? attempt-deadline)
                               'membership-changed 'deadline))
          (return #f)))
      (let (sent?
            (do-with-lock self.topology-mutex
              (and (resolver-attempt-live? self candidate epoch attempt-deadline)
                   (with-catch
                    (lambda (e)
                      (if (or (IOError? e) (Timeout? e))
                        (begin
                          (log.debug "resolver upstream send refused"
                                     worker: (actor-local-name) upstream: candidate
                                     protocol: reply-protocol
                                     reason: (if (Timeout? e) 'timeout 'transport))
                          #f)
                        (raise e)))
                    (lambda () (send-message! query-envelope) #t)))))
        (when (closing-now? self)
          (raise-io-closed Resolver "resolver is closed"))
        (unless sent?
          (log.debug "resolver upstream attempt not sent"
                     worker: (actor-local-name) upstream: candidate epoch: epoch
                     protocol: reply-protocol)
          (return #f)))
      (let loop ()
        (check-live!)
        (let (envelope
              (with-catch
               (lambda (e) (if (Timeout? e) #f (raise e)))
               (lambda ()
                 (<- protocol: _
                     timeout: (seconds->time attempt-deadline)
                     (_ @envelope)))))
          (def (discard reason)
            (log.debug "resolver discarded reply"
                       worker: (actor-local-name)
                       reason: reason upstream: candidate epoch: epoch
                       expected-protocol: reply-protocol
                       source: (Envelope-source envelope)
                       protocol: (Envelope-protocol envelope))
            (loop))
          (unless envelope
            (log.debug "resolver upstream receive timeout"
                       worker: (actor-local-name) upstream: candidate
                       protocol: reply-protocol deadline: attempt-deadline)
            (return #f))
          (check-live!)
          (match envelope
            ((Envelope protocol: (equal? reply-protocol)
                       message: (!OK (? !ResolveResult? reply)))
             (if (validate-learned-answer self reply request)
               reply
               (discard 'invalid-result)))
            ((Envelope protocol: (equal? reply-protocol) message: (!Error _))
             (log.debug "resolver upstream error"
                        worker: (actor-local-name) upstream: candidate
                        protocol: reply-protocol)
             #f)
            ((Envelope protocol: protocol)
             (discard (if (equal? protocol reply-protocol)
                        'unexpected-message
                        'unrelated-protocol)))
            (else (loop))))))))

;; Local selection belongs to each caller. A false result means downstream work
;; is required; an exhausted value means the caller expired during local IO.
(def (resolver-local-query (self     : resolver-actor)
                           (request  : :t)
                           (deadline : :real))
  => (Maybe !Result)
  (match request
    ((or (!ResolveHost query-id: query-id host: key limit: limit refresh?: refresh?)
         (!ResolveName query-id: query-id alias: key limit: limit refresh?: refresh?))
     (let (exhausted (!OK (!ResolveResult query-id: query-id
                                          status: resolver-result-exhausted
                                          registrations: [])))
       (cond
        ((not (time-seconds-before? deadline)) exhausted)
        (refresh? #f)
        (else
         (let* ((records
                 (if (!ResolveHost? request)
                   (self.book.host-addresses key)
                   (self.book.name-hosts key limit: limit effective: #t)))
                (now (current-time-seconds))
                (live (filter (lambda ((record :- HostRegistration))
                                (or (not record.expire) (> record.expire now)))
                              records)))
           (cond
            ((not (time-seconds-before? deadline)) exhausted)
            ((pair? live)
             (resolver-local-hit (if (!ResolveHost? request) [(car live)] live)
                                 query-id self.config))
            (else #f)))))))))

;; Every request owns its fixed snapshot, deadline and downstream budget.
(def (handle-downstream-query (self        : resolver-actor)
                              (request     : :t)
                              (snapshot    : :list)
                              (deadline    : :real)
                              (wire-expire : :integer))
  => (:- !Result)
  (match request
    ((or (!ResolveHost query-id: query-id host: key trace: trace hops: hops
                       budget: budget limit: limit refresh?: refresh?)
         (!ResolveName query-id: query-id alias: key trace: trace hops: hops
                       budget: budget limit: limit refresh?: refresh?))
     (let/cc return
       (let (exhausted (!OK (!ResolveResult query-id: query-id
                                            status: resolver-result-exhausted
                                            registrations: [])))
         (def (check-deadline!)
           (unless (time-seconds-before? deadline)
             (log.debug "resolver query deadline reached"
                        worker: (actor-local-name) query-id: query-id deadline: deadline)
             (return exhausted)))
         (check-deadline!)
         (when (member self.handle trace) (return exhausted))
         (when (null? snapshot)
           (return (if refresh?
                     exhausted
                     (!OK (!ResolveResult query-id: query-id
                                          status: resolver-result-not-found
                                          registrations: [])))))
         (let (candidates
               (filter (lambda (entry)
                         (and (not (equal? (car entry) self.handle))
                              (not (member (car entry) trace))))
                       snapshot))
           (when (or (null? candidates) (fxzero? hops) (fxzero? budget)
                     (fx>= (length trace) self.config.maximum-hops))
             (log.debug "resolver query forwarding curtailed"
                        worker: (actor-local-name) query-id: query-id
                        candidates: (length candidates) hops: hops budget: budget
                        trace-length: (length trace))
             (return exhausted))
           (let (ordered (reserve-candidate-order self candidates deadline))
             (unless ordered (return exhausted))
             (let search ((remaining ordered)
                          (remaining-budget budget)
                          (incomplete? (fx< (length candidates) (length snapshot))))
               (check-deadline!)
               (when (closing-now? self)
                 (raise-io-closed Resolver "resolver is closed"))
               (cond
                ((null? remaining)
                 (return (if incomplete?
                           exhausted
                           (!OK (!ResolveResult query-id: query-id
                                                status: resolver-result-not-found
                                                registrations: [])))))
                ((fxzero? remaining-budget)
                 (log.debug "resolver query budget exhausted"
                            worker: (actor-local-name) query-id: query-id
                            remaining-peers: (length remaining))
                 (return exhausted))
                (else
                 (let* ((entry (car remaining))
                        (rest (cdr remaining))
                        (share (fxmax 1 (fxquotient remaining-budget
                                                    (length remaining))))
                        (next-budget (fx- remaining-budget share)))
                   (using (upstream (car entry) :- Handle)
                     (let ((epoch (cdr entry))
                           (bootstrap (self.book.host-addresses upstream.host)))
                       (check-deadline!)
                       (let (now (current-time-seconds))
                         (if (not (ormap (lambda ((record :- HostRegistration))
                                           (and (pair? record.addresses)
                                                (or (not record.expire)
                                                    (> record.expire now))))
                                         bootstrap))
                           (begin
                             (log.debug "resolver upstream skipped"
                                        worker: (actor-local-name) query-id: query-id
                                        upstream: upstream reason: 'missing-bootstrap
                                        spent: share remaining-budget: next-budget)
                             (search rest next-budget #t))
                           (let* ((forward-trace (append trace [self.handle]))
                                  (forwarded
                                   (if (!ResolveHost? request)
                                     (!ResolveHost query-id: query-id host: key
                                                   trace: forward-trace hops: (fx- hops 1)
                                                   budget: (fx- share 1) limit: limit
                                                   refresh?: #f)
                                     (!ResolveName query-id: query-id alias: key
                                                   trace: forward-trace hops: (fx- hops 1)
                                                   budget: (fx- share 1) limit: limit
                                                   refresh?: #f)))
                                  (attempt-deadline
                                   (min deadline (+ (##current-time-point)
                                                    self.config.rpc-timeout)))
                                  (attempt-expire
                                   (min wire-expire (exact (ceiling attempt-deadline))))
                                  (reply
                                   (begin
                                     (log.debug "resolver upstream attempt"
                                                worker: (actor-local-name) query-id: query-id
                                                upstream: upstream epoch: epoch
                                                hops: (fx- hops 1) budget: (fx- share 1)
                                                remaining-budget: next-budget
                                                deadline: attempt-deadline
                                                wire-expire: attempt-expire)
                                     (downstream-attempt self upstream epoch forwarded
                                                         attempt-expire attempt-deadline))))
                             (if (not reply)
                               (search rest next-budget #t)
                               (match (accept-learned-answer self upstream epoch forwarded reply
                                                             attempt-deadline)
                                 ((!OK result)
                                  (using (result :- !ResolveResult)
                                    (log.debug "resolver upstream acceptance"
                                               worker: (actor-local-name) query-id: query-id
                                               upstream: upstream status: result.status
                                               records: (length result.registrations))
                                    (cond
                                     ((fx= result.status resolver-result-found)
                                      (return (!OK result)))
                                     ((fx= result.status resolver-result-not-found)
                                      (search rest next-budget incomplete?))
                                     (else
                                      (search rest next-budget #t)))))
                                 ((? !Error? error)
                                  (return error))
                                 (unexpected
                                  (BUG handle-downstream-query "unexpected learned-answer result"
                                    unexpected))))))))))))))))))))

(def (resolver-candidate-snapshot (self : resolver-actor))
  => :list
  (do-with-lock self.topology-mutex
    (when (closing-now? self)
      (raise-io-closed Resolver "resolver is closed"))
    (map (lambda ((handle :- Handle))
           (cons handle (aget handle self.epochs 0)))
         self.upstreams)))

(def (handle-resolve-query (self     : resolver-actor)
                           (request  : :t)
                           (envelope : Envelope)
                           (started  : :real))
  => !Result
  (match request
    ((or (!ResolveHost query-id: query-id host: key trace: trace hops: hops
                       budget: budget limit: limit refresh?: refresh?)
         (!ResolveName query-id: query-id alias: key trace: trace hops: hops
                       budget: budget limit: limit refresh?: refresh?))
     (let* ((deadline
             (min envelope.expire (+ started self.config.maximum-query-duration)))
            (exhausted (!OK (!ResolveResult query-id: query-id
                                            status: resolver-result-exhausted
                                            registrations: []))))
       (log.debug "resolver query started"
                  resolver: self.handle worker: (actor-local-name) query-id: query-id
                  source: envelope.source kind: (if (!ResolveHost? request) 'host 'name)
                  host: (and (!ResolveHost? request) key)
                  name: (and (!ResolveName? request) key)
                  refresh: refresh? hops: hops budget: budget limit: limit
                  trace-length: (length trace) deadline: deadline)
       (with-catch
        (lambda (e)
          (log.debug "resolver query failed"
                     worker: (actor-local-name) query-id: query-id
                     host: (and (!ResolveHost? request) key)
                     name: (and (!ResolveName? request) key)
                     reason: (cond ((Closed? e) 'closed) ((Timeout? e) 'timeout)
                                   (else 'local-failure))
                     elapsed: (- (##current-time-point) started))
          (raise e))
        (lambda ()
          (let* ((result
                  (if (or (member self.handle trace)
                          (not (time-seconds-before? deadline)))
                    exhausted
                    (let* ((snapshot (resolver-candidate-snapshot self))
                           (local (resolver-local-query self request deadline)))
                      (log.debug "resolver query lookup"
                                 worker: (actor-local-name) query-id: query-id
                                 host: (and (!ResolveHost? request) key)
                                 name: (and (!ResolveName? request) key)
                                 path: (cond (local 'local) (refresh? 'refresh)
                                             (else 'miss))
                                 upstreams: (length snapshot))
                      (or local
                          (handle-downstream-query self request snapshot deadline
                                                   envelope.expire)))))
                 (result (if (time-seconds-before? deadline) result exhausted)))
            (match result
              ((!OK (!ResolveResult status: status registrations: registrations))
               (log.debug "resolver query completed"
                          worker: (actor-local-name) query-id: query-id status: status
                          host: (and (!ResolveHost? request) key)
                          name: (and (!ResolveName? request) key)
                          records: (length registrations)
                          elapsed: (- (##current-time-point) started)))
              ((!Error _)
               (log.debug "resolver query completed"
                          worker: (actor-local-name) query-id: query-id status: 'local-error
                          host: (and (!ResolveHost? request) key)
                          name: (and (!ResolveName? request) key)
                          elapsed: (- (##current-time-point) started))))
            result)))))))

(defrule (with-resolver-topology actor-expr envelope body ...)
  (using (self actor-expr :- resolver-actor)
    (do-with-lock self.topology-mutex
      (cond
       ((envelope-expired? envelope) #f)
       ((closing-now? self) (!Error "closed" resolver-error-closed proto:/ensemble/resolver))
       (else body ...)))))

;; Static configuration is a template for a finite answer, never a book mutation.
;; Dynamic records, including learned static-derived answers, keep their timestamps.
(def (resolver-local-hit (records : :list)
                         (query-id : :string)
                         (config   : ResolverConfig))
  => !Result
  ;; Adding timestamps can exceed the wire bound of an otherwise valid static
  ;; entry. Report encoding/admission failure without truncating or changing it.
  (with-catch
   (lambda (e)
     (if (ContractViolation? e)
       (!Error "registration cannot be advertised" resolver-error-unadvertisable proto:/ensemble/resolver)
       (raise e)))
   (lambda ()
     (let (now (current-time-seconds))
       (!OK
        (!ResolveResult query-id: query-id status: resolver-result-found
                        registrations:
                        (map (lambda ((record :- HostRegistration))
                               (host-registration->wire
                                (if record.issued-at
                                  record
                                  (HostRegistration host: record.host addresses: record.addresses
                                                    aliases: record.aliases issued-at: now
                                                    expire: (+ now config.static-answer-lifetime)))
                                config))
                             records)))))))

(def (registration-source-host (self     : resolver-actor)
                               (source   : Peer))
  => (Maybe :string)
  (cond
   ((Handle? source)
    (using (source :- Handle) source.host))
   ((LocalActor? source) self.handle.host)
   (else #f)))

(def (handle-register-host (self     : resolver-actor)
                           (record   : HostRegistration)
                           (envelope : Envelope))
  => !Result
  (cond
   ((registration-source-host self envelope.source)
    => (lambda ((host :- :string))
         (if (string=? host record.host)
           (with-catch
            (lambda (e)
              (cond
               ((RegistrationConflict? e)
                (!Error "conflict" resolver-error-conflict proto:/ensemble/resolver))
               (else
                (!Error "storage failure" resolver-error-storage proto:/ensemble/resolver))))
            (lambda ()
              (using (retained (self.book.update-host-registration! record)
                               :- HostRegistration)
                (!OK
                 (!RegisterResult
                  status: (if (normalized-host-registration-semantic=?
                               record retained self.config.address-book-limits)
                            resolver-registration-accepted
                            resolver-registration-stale)
                  registration: (normalized-host-registration->wire retained self.config))))))
           (!Error "denied" resolver-error-denied proto:/ensemble/resolver))))
   (else
    (!Error "denied" resolver-error-denied proto:/ensemble/resolver))))

(def (publish-add! (self     : resolver-actor)
                   (upstream : Handle))
  => :void
  (set! self.upstreams (sorted-handles (cons upstream self.upstreams)))
  (set! self.epochs (aset self.epochs upstream self.next-epoch))
  (set! self.next-epoch (1+ self.next-epoch))
  (set! self.revision (1+ self.revision)))

(def (publish-remove! (self     : resolver-actor)
                      (upstream : Handle))
  => :void
  (set! self.upstreams (remove1 upstream self.upstreams))
  (set! self.epochs (arem upstream self.epochs))
  (set! self.revision (1+ self.revision)))

(def (handle-add-upstream (self     : resolver-actor)
                          (request  : !AddUpstream))
  => !Result
  (using (upstream request.upstream :- Handle)
    (cond
     ((member upstream self.upstreams)
      (!OK (!UpstreamResult changed?: #f upstreams: self.upstreams)))
     (else
      (let (admitted
            (with-catch
             (lambda (e)
               (if (ContractViolation? e)
                 (!Error "invalid request" resolver-error-invalid-request proto:/ensemble/resolver)
                 (raise e)))
             (lambda () (admit-resolver-upstream self.book upstream self.handle))))
        (if (!Error? admitted)
          admitted
          (begin
            (publish-add! self upstream)
            (!OK (!UpstreamResult changed?: #t upstreams: self.upstreams)))))))))

(def (handle-remove-upstream (self     : resolver-actor)
                             (request  : !RemoveUpstream))
  => !Result
  (using (upstream request.upstream :- Handle)
    (if (not (member upstream self.upstreams))
      (!OK (!UpstreamResult changed?: #f upstreams: self.upstreams))
      (begin
        (publish-remove! self upstream)
        (!OK (!UpstreamResult changed?: #t upstreams: self.upstreams))))))

(def (handle-list-upstreams (self     : resolver-actor)
                            (request  : !ListUpstreams))
  => !Result
  (!OK (!UpstreamResult changed?: #f upstreams: self.upstreams)))

;; Only the mailbox owner admits and spawns responses. Retain capacity until
;; the worker has returned, including its finishing/logging path.
(def (resolver-acquire-response! (self : resolver-actor))
  => :boolean
  (do-with-lock self.mutex
    (set! self.workers
      (filter (lambda ((worker :- :thread))
                (if (thread-dead? worker)
                  (begin (thread-join!/error worker) #f)
                  #t))
              self.workers))
    (fx< (length self.workers) self.config.maximum-response-workers)))

;; Only the owner spawns responses. Quiescence first joins that owner, so even a
;; handler finishing before its handle is stored cannot escape the final join.
(def (resolver-spawn-response! (self : resolver-actor)
                               (thunk : :procedure))
  => :void
  (do-with-lock self.mutex
    (set! self.workers
      (cons (spawn/name 'resolver-response
              (lambda ()
                (thread-local-set! host-thread-key 'resolver)
                (thunk)))
            self.workers))))

;; Host-only borrowed-resource barrier, deliberately separate from Resolver.close.
;; The owner must have been joined before calling this, even if its join raised.
;; Every retained handler is joined before reporting the first failure.
(def (resolver-quiesce! (resolver : Resolver))
  => :void
  (when (eq? (thread-local-get host-thread-key) 'resolver)
    (raise-contract-violation resolver-quiesce! "quiescence from a resolver worker"))
  (using (self (interface-instance-object resolver) :- resolver-actor)
    (unless (thread-dead? self.owner)
      (raise-contract-violation resolver-quiesce! "resolver owner must be stopped"))
    (with-first-error (attempt failed? failure)
      (for-each
       (lambda ((worker :- :thread))
         (attempt (lambda () (thread-join!/error worker))))
       (do-with-lock self.mutex self.workers))
      (do-with-lock self.mutex (set! self.workers []))
      (when failed? (raise failure)))))

;; The owner only admits work. Validation, stateful work and reply construction all
;; run in a fresh actor, in the lexical reaction context. Busy/closed admission
;; replies use the Host's nonblocking send contract without allocating another actor.
(defrule (resolver-react actor-expr validation (request started operation ...))
  (using (self actor-expr :- resolver-actor)
    (when (usable-reply-route? @envelope)
      (cond
       ((closing-now? self)
        (log.debug "resolver request rejected" source: (Envelope-source @envelope)
                   protocol: (Envelope-protocol @envelope) reason: 'closed)
        (resolver-log-errors (--> (!Error "closed" resolver-error-closed proto:/ensemble/resolver))))
       ((not (resolver-acquire-response! self))
        (log.debug "resolver request rejected" source: (Envelope-source @envelope)
                   protocol: (Envelope-protocol @envelope) reason: 'busy)
        (resolver-log-errors (--> (!Error "busy" resolver-error-busy proto:/ensemble/resolver))))
       (else
        (resolver-spawn-response! self
         (lambda ()
          (let (started (##current-time-point))
           (with-catch
            resolver-log-exception
            (lambda ()
              (when (usable-reply-route? @envelope)
                (let (request
                      (cond
                       ((closing-now? self) (!Error "closed" resolver-error-closed proto:/ensemble/resolver))
                       ((not (and (Envelope-expire @envelope)
                                  (<= (Envelope-expire @envelope)
                                      (ceiling (+ started
                                                  self.config.maximum-query-duration)))))
                        (!Error "invalid request" resolver-error-invalid-request proto:/ensemble/resolver))
                       (else
                        (with-catch (lambda (e) (!Error "invalid request" resolver-error-invalid-request proto:/ensemble/resolver))
                                    (lambda () validation)))))
                  (let (result
                        (cond
                         ((envelope-expired? @envelope) #f)
                         ((!Error? request) request)
                         ((closing-now? self) (!Error "closed" resolver-error-closed proto:/ensemble/resolver))
                         (else
                          (with-catch
                           (lambda (e)
                             (cond
                              ((Closed? e) (!Error "closed" resolver-error-closed proto:/ensemble/resolver))
                              ((Timeout? e) (!Error "request timeout" resolver-error-timeout proto:/ensemble/resolver))
                              (else
                               (log.debug "resolver request failed"
                                          exception: (exception->string e))
                               (!Error "storage failure" resolver-error-storage proto:/ensemble/resolver))))
                           (lambda () operation ...)))))
                    (when result
                      (if (envelope-expired? @envelope)
                        (log.debug "resolver reply suppressed"
                                   worker: (actor-local-name) reason: 'expired)
                        (resolver-log-errors (--> result)))))))))))))))))

(def (resolver-loop (self : resolver-actor))
  => :void
  (let/cc return
    (while #t
      (<- protocol: proto:/ensemble/resolver
          ((or (? !ResolveHost?) (? !ResolveName?))
           (resolver-react self (validate-resolver-request @message self.config)
                           (request started
                                    (handle-resolve-query self request @envelope started))))

          protocol: proto:/ensemble/resolver/register
          ((? !RegisterHost?)
           (resolver-react self (wire->host-registration (!RegisterHost-registration @message) self.config)
                           (request started (handle-register-host self request @envelope))))

          protocol: proto:/ensemble/resolver/control
          ((? !AddUpstream?)
           (resolver-react self (validate-resolver-request @message self.config)
                           (request started (with-resolver-topology self @envelope
                                                                    (handle-add-upstream self request)))))
          ((? !RemoveUpstream?)
           (resolver-react self (validate-resolver-request @message self.config)
                           (request started (with-resolver-topology self @envelope
                                                                    (handle-remove-upstream self request)))))
          ((? !ListUpstreams?)
           (resolver-react self (validate-resolver-request @message self.config)
                           (request started (with-resolver-topology self @envelope
                                                                    (handle-list-upstreams self request)))))
          protocol: proto:/actor/control
          ((? (lambda (message)
                (and (or (!Ping? message) (!Shutdown? message))
                     (not (usable-reply-route? @envelope)))))
           (void))
          ,(@ping)
          ,(@shutdown (mark-closing! self) (return (void)))
          protocol: _
          (_
           (log.warn "unexpected message" source: @source message: @message protocol: @protocol)
           (-->? (!Error "unexpected message" resolver-error-invalid-request proto:/ensemble/resolver)))))))

(def (mark-closing! (self : resolver-actor))
  => :void
  (do-with-lock self.mutex
    (set! self.closing? #t)))

(def (mark-closed! (self : resolver-actor))
  => :void
  (do-with-lock self.mutex
    (set! self.closing? #t)
    (set! self.closed? #t)))

;; Stop admission and serialize closure with topology operations. Queued callers
;; rely on their deadlines if the owner exits before dispatching their requests.
;; Detached handlers using the borrowed AddressBook/Host are not joined.
(def (resolver-cleanup! (self : resolver-actor))
  => :void
  (mark-closing! self)
  (do-with-lock self.topology-mutex
    (mark-closed! self)))

(def (resolver-owner-thread (startup     : Completion)
                            (book        : AddressBook)
                            (config*     : ResolverConfig)
                            (upstreams   : :list))
  => :void
  (thread-local-set! host-thread-key 'resolver)
  (let ((self #f) (started? #f) (failed? #f) (failure #f))
    (with-catch
     (lambda (e)
       (set! failed? #t)
       (set! failure e))
     (lambda ()
       (using (config (normalize-resolver-config config*) :- ResolverConfig)
         (unless (equal? config.address-book-limits (AddressBook-limits book))
           (raise-bad-argument new-resolver
                               "resolver config address-book limits match book limits"))
         (using (host (actor-local-host) :- ActorHost)
           (let* ((local-host (normalize-host-did (ActorHost-name host)
                                                  config.address-book-limits))
                  (peer (actor-local-peer))
                  (service (Handle local-host config.actor-name))
                  (initial-upstreams
                   (sorted-handles (prepare-new-seeds book service config upstreams))))
             ;; Registration returns canonical identity; the resolver advertises
             ;; its configured service alias, constructed independently above.
             (register-actor! config.actor-name)
             (set! self
               (resolver-actor
                book: book config: config owner: (current-thread)
                peer: peer handle: service mutex: (make-mutex 'resolver-actor)
                topology-mutex: (make-mutex 'resolver-topology)
                closing?: #f closed?: #f
                workers: []
                upstreams: initial-upstreams
                epochs: (initial-epochs initial-upstreams) peer-cursor: 0
                next-epoch: (1+ (length initial-upstreams))
                revision: 0 this: #f))
             (using (self :- resolver-actor)
               (set! self.this (Resolver self))
               (set! started? #t)
               (completion-post! startup self.this)
               (resolver-loop self)))))))
    ;; Cleanup runs once, outside the work handler. Preserve a primary failure,
    ;; including raised #f, but propagate a close failure after otherwise clean work.
    (with-catch
     (lambda (e)
       (if failed?
         (log.debug "resolver cleanup failed" exception: (exception->string e))
         (begin (set! failed? #t) (set! failure e))))
     (lambda ()
       (when self (resolver-cleanup! self))))
    (when failed?
      (resolver-log-exception failure)
      (if started?
        (raise failure)
        (completion-error! startup failure)))
    (void)))

(def (new-resolver (book        : AddressBook)
                   (config      : ResolverConfig := (ResolverConfig))
                   upstreams:   (upstreams :~ (list-of? Handle?) :- :list := []))
  => Resolver
  (let* ((startup (make-completion 'resolver-startup))
         (owner (parameterize ((dump-stack-trace? #f))
                  (spawn/name 'ensemble/resolver
                    resolver-owner-thread startup book config upstreams))))
    (with-catch
     (lambda (error)
       (ignore-errors (thread-join!/error owner))
       (raise error))
     (lambda () (: (completion-wait! startup) Resolver)))))

(def (effective-rpc-deadline (self    : resolver-actor)
                             (timeout :? :real)
                             (expire  :? :integer)
                             (selected :? :real := #f))
  => :real
  (let* ((now (##current-time-point))
         (deadline (or selected (if expire expire (+ now (or timeout self.config.rpc-timeout))))))
    (unless (and (real? deadline) (< now deadline)
                 (<= (- deadline now) self.config.maximum-query-duration))
      (raise-timeout Resolver "resolver RPC deadline expired or exceeds configuration"
                     deadline))
    deadline))

(defcall-actor (resolver-call (self     : resolver-actor)
                              (message  : :t)
                              (protocol : :string)
                              timeout:  (timeout :? :real := #f)
                              expire:   (expire  :? :integer := #f)
                              deadline: (selected :? :real := #f))
  (let* ((deadline (effective-rpc-deadline self timeout expire selected))
         (wire-expire (exact (ceiling deadline)))
         (reply-protocol (actor-next-interaction-protocol!))
         (source (actor-local-peer))
         (envelope
          (Envelope source: source dest: self.peer message: message protocol: protocol
                    continue: (Continue protocol: reply-protocol)
                    expire: wire-expire)))
    (do-with-lock self.mutex
      (when self.closing?
        (raise-io-closed Resolver "resolver is closed"))
      (send-message! envelope))
    (<- protocol: reply-protocol
        timeout: (seconds->time deadline)
        (_ @message))))

(def (resolver-peer (self : resolver-actor))
  => LocalActor
  self.peer)

(def (resolver-handle (self : resolver-actor))
  => Handle
  self.handle)

(def (resolver-resolve-host (self     : resolver-actor)
                            (host     : :string)
                            timeout: (timeout :? :real := #f)
                            expire:  (expire  :? :integer := #f)
                            refresh: (refresh? : :boolean := #f)
                            deadline: (deadline :? :real := #f))
  => ResolutionResult
  (let* ((host (normalize-host-did host self.config.address-book-limits))
         (request (!ResolveHost query-id: (actor-next-interaction-protocol!)
                                host: host trace: [] hops: self.config.maximum-hops
                                budget: self.config.maximum-budget limit: 1
                                refresh?: refresh?))
         (reply (resolver-call self request proto:/ensemble/resolver
                               timeout: timeout expire: expire deadline: deadline)))
    (validate-resolve-result reply request (current-time-seconds) self.config)))

;; Internal Host entry: preserve a previously selected precise deadline instead
;; of rebasing a relative timeout while constructing the local RPC envelope.
(def (resolver-resolve-host/deadline (resolver : Resolver)
                                     (host : :string)
                                     (deadline : :real))
  => ResolutionResult
  (using (self (interface-instance-object resolver) :- resolver-actor)
    (resolver-resolve-host self host deadline: deadline)))

(def (resolver-resolve-name (self     : resolver-actor)
                            (alias    : :string)
                            limit:   (limit   :? :fixnum := #f)
                            timeout: (timeout :? :real := #f)
                            expire:  (expire  :? :integer := #f)
                            refresh: (refresh? : :boolean := #f))
  => ResolutionResult
  (let* ((limit (or limit self.config.address-book-limits.default-name-limit))
         (request (!ResolveName query-id: (actor-next-interaction-protocol!)
                                alias: alias trace: [] hops: self.config.maximum-hops
                                budget: self.config.maximum-budget limit: limit
                                refresh?: refresh?))
         (request (validate-resolver-request request self.config))
         (reply (resolver-call self request proto:/ensemble/resolver
                               timeout: timeout expire: expire)))
    (validate-resolve-result reply request (current-time-seconds) self.config)))

(def (resolver-control-call (self    : resolver-actor)
                            (request : !ResolverControlMessage))
  => !UpstreamResult
  (let (reply (resolver-call self request proto:/ensemble/resolver/control
                             timeout: self.config.rpc-timeout))
    (validate-upstream-result reply self.config)))

(def (resolver-add-upstream! (self     : resolver-actor)
                             (upstream : Handle))
  => :boolean
  (using (result (resolver-control-call
                  self (!AddUpstream upstream: (normalize-resolver-handle upstream self.config)))
                 :- !UpstreamResult)
    result.changed?))

(def (resolver-remove-upstream! (self     : resolver-actor)
                                (upstream : Handle))
  => :boolean
  (using (result (resolver-control-call
                  self (!RemoveUpstream upstream: (normalize-resolver-handle upstream self.config)))
                 :- !UpstreamResult)
    result.changed?))

(def (resolver-upstreams (self : resolver-actor))
  => :list
  (using (result (resolver-control-call self (!ListUpstreams)) :- !UpstreamResult)
    result.upstreams))

(def (resolver-close (self : resolver-actor))
  => :void
  (let (reply-protocol #f)
    (do-with-lock self.mutex
      (unless self.closing?
        (set! self.closing? #t)
        (set! reply-protocol (actor-next-interaction-protocol!))
        (send-message!
         (Envelope source: (actor-local-peer) dest: self.peer
                   message: (!Shutdown) protocol: proto:/actor/control
                   continue: (Continue protocol: reply-protocol)))))
    (unless (eq? (current-thread) self.owner)
      (unwind-protect!
        (thread-join!/error self.owner)
        ;; The acknowledgement is intentionally earlier than cleanup. Joining
        ;; is the local completion boundary; do not leave its reply in our mailbox.
        (when reply-protocol
          (<- protocol: reply-protocol (_ (void)) (else (void))))))
    #!void))

(implement
 (Closer
  (resolver-actor
   (close __resolver-close)))
 (Resolver
  (resolver-actor
   (peer __resolver-peer)
   (handle __resolver-handle)
   (resolve-host __resolver-resolve-host)
   (resolve-name __resolver-resolve-name)
   (add-upstream! __resolver-add-upstream!)
   (remove-upstream! __resolver-remove-upstream!)
   (upstreams __resolver-upstreams))))

;; Internal test snapshot; not intended for future public facades.
(def (resolver-test-snapshot (resolver : Resolver))
  => :list
  (using (self (interface-instance-object resolver) :- resolver-actor)
    (do-with-lock self.topology-mutex
      (do-with-lock self.mutex
        [self.handle self.peer self.upstreams self.epochs self.revision
                     self.closing? self.closed?]))))
