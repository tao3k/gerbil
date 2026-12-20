;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Mailbox-owned announcement scheduling, receipts, and registry route control
(import :std/error
        :std/interface
        (only-in :std/log deflogger)
        (only-in :std/io/interface Closer)
        :std/actor
        :std/time/time
        :std/sync/completion
        ../util
        :std/sync/threads
        (only-in :std/list/list duplicates)
        :std/net/address/types
        :std/ensemble/host/addrbook/interface
        :std/ensemble/host/addrbook/codec
        (only-in :std/ensemble/host/addrbook/db RegistrationConflict?)
        ../resolver/interface
        ../resolver/proto
        (only-in ../resolver/util normalize-resolver-handle admit-resolver-upstream)
        (only-in ../base spawn-host-thread host-thread-key host-clock host-capped-double host-retry-delay)
        ./interface)
(export new-publisher)

(deflogger log name: "/ensemble/host/publisher")

;; Membership identity and snapshot identity fence obsolete worker results.
;; Removed memberships remain in the active list until their workers are joined.
(defclass publisher-target
  ((registry :  Handle)
   (worker   :? :thread := #f)
   (due      :  :real := 0)
   (retry    :  :real)
   (sent     :? HostRegistration := #f))
  final: #t)

(defclass publisher-actor
  ((book             :  AddressBook)
   (config           :  PublisherConfig)
   (wire-config      :  ResolverConfig)
   (owner            :  :thread)
   (peer             :  LocalActor)
   (handle           :  Handle)
   (template         :  HostRegistration)
   (targets          :  :list := [])
   (active           :  :list := [])
   (snapshot         :? HostRegistration := #f)
   (request          :? !RegisterHost := #f)
   (last-issued      :  :integer := -1)
   (next-refresh     :  :real := 0)
   (refresh-retry    :  :real)
   (mutex            :  :mutex)
   (close-requested? :  :boolean := #f)
   (failure          :  :t := #f)
   (this             :? Publisher := #f))
  final: #t)

(def proto:publication-attempt "/ensemble/publisher/attempt/local")

;; These messages are local only: no wire deserializer exposes worker identities.
(defclass !PublicationResult
  ((target  :  publisher-target)
   (reply   :? Envelope := #f)
   (failure :  :t := #f))
  final: #t)

;; Delivery failure must not kill the owner or prevent shutdown. Operation errors
;; are handled separately; this boundary covers only the best-effort reply.
(def (publisher-reply! (envelope : Envelope)
                       (result : :t))
  => :void
  (when envelope.continue
    (with-catch
     (lambda (error)
       (log.debug "Publisher reply refused" exception: (exception->string error)))
     (lambda () (send-reply! result envelope)))))

(def (publisher-encode-addresses (self      : publisher-actor)
                                 (addresses : :list))
  => :list
  (map (lambda ((address :- Address))
         (encode-host-address address self.wire-config.address-book-limits))
       addresses))

(def (publisher-decode-addresses (self  : publisher-actor)
                                 (bytes : :list))
  => :list
  (when (> (length bytes) self.wire-config.address-book-limits.maximum-addresses)
    (raise-bad-argument publisher-decode-addresses "bounded address count"))
  (map (lambda ((blob : :u8vector))
         (decode-host-address blob self.wire-config.address-book-limits))
       bytes))

(def (publisher-state (self : publisher-actor))
  => !PublicationState
  (!PublicationState
   addresses: (publisher-encode-addresses self self.template.addresses)
   aliases: self.template.aliases
   registries: (map (lambda ((target :- publisher-target)) target.registry) self.targets)))

(def (publisher-validate-template! (self     : publisher-actor)
                                  (template : HostRegistration))
  => :void
  ;; Static configuration must also fit the finite registration representation;
  ;; otherwise an accepted template could fail every scheduled publication.
  (when (pair? template.addresses)
    (let (issued (exact (floor (host-clock))))
      (normalize-host-registration/normalized-limits
       (HostRegistration host: template.host addresses: template.addresses
                         aliases: template.aliases issued-at: issued
                         expire: (+ issued self.config.registration-ttl))
       self.wire-config.address-book-limits)))
  (void))

(def (publisher-set-registries! (self       : publisher-actor)
                                (registries : :list))
  => :void
  (when (> (length registries) self.config.maximum-registries)
    (raise-bad-argument publisher-set-registries! "bounded registry count"))
  ;; Validate the entire replacement before changing membership. Existing entries
  ;; retain their worker and backoff; removed entries cannot be revived.
  (let (next
        (map (lambda ((registry : Handle))
               (using (registry (normalize-resolver-handle registry self.wire-config) :- Handle)
                 (admit-resolver-upstream self.book registry self.handle)
                 (or (find (lambda ((target :- publisher-target))
                             (equal? target.registry registry))
                           self.targets)
                     (publisher-target registry: registry due: (host-clock)
                                       retry: self.config.retry-delay-initial))))
             registries))
    (when (pair? (duplicates registries))
      (raise-bad-argument publisher-set-registries! "unique registry Handles"))
    (set! self.targets next)
    (log.debug "Publisher registries updated" host: self.handle.host
               registries: (map (lambda ((target :- publisher-target)) target.registry) next))))

(def (publisher-registry-addresses (self     : publisher-actor)
                                   (registry : Handle))
  => !RegistryAddressesResult
  (using (registry (normalize-resolver-handle registry self.wire-config) :- Handle)
    (let (record
          (find (lambda ((record :- HostRegistration)) (not record.issued-at))
                (self.book.host-addresses registry.host)))
      (!RegistryAddressesResult
       registry: registry
       addresses: (if record
                    (publisher-encode-addresses self (HostRegistration-addresses record))
                    [])))))

(def (publisher-set-announcement! (self : publisher-actor)
                                  (message : !SetAnnouncement))
  => !PublicationState
  (let (template
        (normalize-host-registration/normalized-limits
         (HostRegistration host: self.handle.host
                           addresses: (publisher-decode-addresses self message.addresses)
                           aliases: message.aliases)
         self.wire-config.address-book-limits))
    (publisher-validate-template! self template)
    (unless (normalized-host-registration-semantic=?
             self.template template self.wire-config.address-book-limits)
      (set! self.template template)
      (set! self.snapshot #f)
      (set! self.request #f)
      (set! self.next-refresh (host-clock))
      (log.debug "Publisher announcement updated" host: self.handle.host
                 addresses: (length self.template.addresses) aliases: (length self.template.aliases))))
  (publisher-state self))

(def (publisher-set-registry-addresses! (self : publisher-actor)
                                        (message : !SetRegistryAddresses))
  => !RegistryAddressesResult
  (using (registry (normalize-resolver-handle message.registry self.wire-config) :- Handle)
    (let* ((addresses (publisher-decode-addresses self message.addresses))
           (prior (find (lambda ((record :- HostRegistration)) (not record.issued-at))
                        (self.book.host-addresses registry.host))))
      (self.book.set-static-host-registration!
       registry.host
       (HostRegistration host: registry.host addresses: addresses
                         aliases: (if (and (pair? addresses) prior)
                                    (HostRegistration-aliases prior) []))))
    ;; Routes are shared by DID. Active attempts finish with their original
    ;; deadline; subsequent attempts use the new route through the Host.
    (for-each
     (lambda ((target :- publisher-target))
       (when (and (string=? target.registry.host registry.host) (not target.worker))
         (set! target.due (host-clock))))
     self.targets)
    (log.debug "Publisher registry addresses updated" registry: registry
               addresses: (length message.addresses))
    (publisher-registry-addresses self registry)))

(def (publisher-refresh-delay (config : PublisherConfig))
  => :real
  (using (delay
          (* (exact config.publication-interval)
             (+ 1 (* (exact config.publication-jitter)
                     (- (* 2 (exact (random-real))) 1))))
          :- :real)
    delay))

(def (publisher-retry! (self   : publisher-actor)
                       (target : publisher-target))
  => :void
  (set! target.due (+ (host-clock) (host-retry-delay target.retry)))
  (set! target.retry (host-capped-double target.retry self.config.retry-delay-maximum))
  (log.debug "Publisher retry scheduled" registry: target.registry due: target.due))

(def (publisher-refresh! (self : publisher-actor)
                         (now  : :real))
  => :void
  (let (issued (exact (floor now)))
    (if (<= issued self.last-issued)
      (set! self.next-refresh (+ self.last-issued 1))
      (using (record
              (normalize-host-registration/normalized-limits
               (HostRegistration host: self.handle.host addresses: self.template.addresses
                                 aliases: self.template.aliases issued-at: issued
                                 expire: (+ issued self.config.registration-ttl))
               self.wire-config.address-book-limits)
              :- HostRegistration)
        ;; Only a known ordering conflict or timeout is recoverable here. In
        ;; particular a retired book, SQL failure or programming error is fatal.
        (let (retained
              (with-catch
               (lambda (error)
                 (cond
                  ((RegistrationConflict? error)
                   (set! self.last-issued issued)
                   (set! self.next-refresh (+ issued 1))
                   (log.debug "Publisher local registration conflict" host: self.handle.host
                              issued-at: issued due: self.next-refresh))
                  ((Timeout? error)
                   (set! self.next-refresh (+ (host-clock) (host-retry-delay self.refresh-retry)))
                   (set! self.refresh-retry
                     (host-capped-double self.refresh-retry self.config.retry-delay-maximum))
                   (log.debug "Publisher local registration timeout" host: self.handle.host
                              due: self.next-refresh exception: (exception->string error)))
                  (else (raise error)))
                 #f)
               (lambda () (self.book.update-host-registration! record))))
          (when retained
            (using (retained :- HostRegistration)
              (set! self.last-issued retained.issued-at)
              (if (not (normalized-host-registration-semantic=?
                        record retained self.wire-config.address-book-limits))
                (begin (set! self.snapshot #f)
                       (set! self.next-refresh (+ retained.issued-at 1))
                       (log.debug "Publisher local registration superseded" host: self.handle.host
                                  issued-at: retained.issued-at due: self.next-refresh))
                (begin
                  (set! self.snapshot record)
                  (set! self.request (!RegisterHost registration: (normalized-host-registration->wire record self.wire-config)))
                  (set! self.refresh-retry self.config.retry-delay-initial)
                  (let (now (host-clock))
                    (set! self.next-refresh (+ now (publisher-refresh-delay self.config)))
                    (log.debug "Publisher snapshot refreshed" host: self.handle.host
                               issued-at: record.issued-at expire: record.expire
                               due: self.next-refresh)
                    (for-each (lambda ((target :- publisher-target)) (set! target.due now))
                              self.targets)))))))))))

;; Each worker performs one ordinary actor RPC. It waits for the owner's start
;; message so ownership is published before it touches Host state. The owner is
;; the only writer of target state; the worker reports an envelope or exception.
(def (publisher-attempt-thread (owner : LocalActor)
                               (target : publisher-target)
                               (record : HostRegistration)
                               (request : !RegisterHost)
                               (timeout : :real))
  => !PublicationResult
  (thread-local-set! host-thread-key 'publisher)
  (<- protocol: proto:publication-attempt ((!OK 'start) (void)))
  (let (result
        (with-catch
         (lambda (error) (!PublicationResult target: target failure: error))
         (lambda ()
           ;; ->>> owns correlation and the receive deadline. Integer envelope
           ;; expiry rounds up by less than a second and never exceeds the lease.
           (let (expire (min record.expire (exact (ceiling (+ (host-clock) timeout)))))
             (!PublicationResult target: target
                                 reply: (->>> target.registry request proto:/ensemble/resolver/register
                                              expire: expire))))))
    (-> owner result proto:publication-attempt)
    result))

(def (publisher-send! (self : publisher-actor)
                      (target : publisher-target))
  => :void
  (using ((record self.snapshot :- HostRegistration)
          (request self.request :- !RegisterHost))
    (log.debug "Publisher announcement sending" registry: target.registry
               issued-at: record.issued-at expire: record.expire)
    (set! target.sent record)
    (set! target.worker
      (spawn-host-thread 'ensemble/publication
        (cut publisher-attempt-thread self.peer target record request self.config.rpc-timeout)))
    (set! self.active (cons target self.active))
    (-> (LocalActor target.worker) (!OK 'start) proto:publication-attempt)))

(def (publisher-ready? (self : publisher-actor)
                       (target : publisher-target))
  => :boolean
  ;; Also bound retired workers during rapid membership replacement. Completion
  ;; wakes the owner, so blocked targets need no separate timer.
  (and (< (length self.active) self.config.maximum-registries)
       (not (find (lambda ((active :- publisher-target))
                    (equal? active.registry target.registry)) self.active))))

(def (publisher-tick! (self : publisher-actor))
  => :void
  (let (now (host-clock))
    (when (pair? self.template.addresses)
      (when (and self.snapshot (<= self.snapshot.expire now))
        (set! self.snapshot #f)
        (set! self.next-refresh now))
      (when (<= self.next-refresh now) (publisher-refresh! self now))))
  ;; Storage may have blocked past this snapshot's expiry. Never send it then.
  (when (and self.snapshot (> self.snapshot.expire (host-clock)))
    (for-each
     (lambda ((target :- publisher-target))
       (when (and (<= target.due (host-clock))
                  (publisher-ready? self target))
         (publisher-send! self target)))
     self.targets)))

(def (publisher-next-deadline (self : publisher-actor))
  => (Maybe :real)
  (let (deadline (and (pair? self.template.addresses) self.next-refresh))
    (for-each
     (lambda ((target :- publisher-target))
       (when (and self.snapshot
                  (publisher-ready? self target))
         (set! deadline (if deadline (min deadline target.due) target.due))))
     self.targets)
    ;; A storage stall may have consumed the lease before the next refresh.
    (if self.snapshot
      (if deadline (min deadline self.snapshot.expire) self.snapshot.expire)
      deadline)))

(def (publisher-result! (self : publisher-actor)
                        (result : !PublicationResult)
                        (source : Peer))
  => :void
  (using (target result.target :- publisher-target)
    (when (and (memq target self.active) (LocalActor? source)
               (eq? (LocalActor-thread source) target.worker))
      (thread-join!/error target.worker)
      (set! target.worker #f)
      (set! self.active (filter (lambda (active) (not (eq? active target))) self.active))
      ;; Programming/dependency failures remain visible even if membership changed.
      (when result.failure
        (log.debug "Publisher announcement failed" registry: target.registry
                   exception: (exception->string result.failure))
        (let (error result.failure)
          (unless (or (IOError? error) (Timeout? error)) (raise error))))
      (when (memq target self.targets)
        (cond
         ((not (eq? target.sent self.snapshot))
          (log.debug "Publisher obsolete announcement completed" registry: target.registry)
          (set! target.due (host-clock)))
         (result.failure (publisher-retry! self target))
         (else
          (using (reply result.reply :- Envelope)
            (let (retained
                  ;; Only untrusted receipt validation is translated to a retry.
                  (with-catch
                   (lambda (error)
                     (log.debug "Invalid announcement receipt" registry: target.registry
                                exception: (exception->string error))
                     #f)
                   (lambda ()
                     (and (not (envelope-expired? reply))
                          (cond ((Handle? reply.source)
                                 (string=? (Handle-host reply.source) target.registry.host))
                                ((LocalActor? reply.source)
                                 (string=? self.handle.host target.registry.host))
                                (else #f))
                          (match reply.message
                            ((!OK (? !RegisterResult? value))
                             (validate-register-result value target.sent
                                                       (exact (floor (host-clock))) self.wire-config))
                            (else #f))))))
              (if (not retained)
                (begin
                  (log.debug "Publisher announcement receipt rejected" registry: target.registry)
                  (publisher-retry! self target))
                (if (= (!RegisterResult-status (!OK-value reply.message)) resolver-registration-accepted)
                  (begin (log.debug "Publisher announcement accepted" registry: target.registry
                                    issued-at: self.snapshot.issued-at expire: self.snapshot.expire)
                         (set! target.retry self.config.retry-delay-initial)
                         (set! target.due self.snapshot.expire))
                  (begin
                    (log.debug "Publisher announcement superseded" registry: target.registry)
                    ;; Ordering hint only; do not cache or fabricate future issuance.
                    (set! self.last-issued (max self.last-issued (HostRegistration-issued-at retained)))
                    (set! self.snapshot #f)
                    (set! self.next-refresh (+ self.last-issued 1))))))))))
      (set! target.sent #f))))

(defrule (publisher-control operation ...)
  (let (result
        (with-catch
         (lambda (error)
           (when (Closed? error) (raise error))
           (log.debug "Publisher control failed" exception: (exception->string error))
           (!Error "publisher control failed"))
         (lambda () (!OK (begin operation ...)))))
    (publisher-reply! @envelope result)))

(def (publisher-loop (self : publisher-actor))
  => :void
  (let/cc return
    (while #t
      (publisher-tick! self)
      (let* ((deadline (publisher-next-deadline self))
             (react
              (with-catch
               (lambda (error) (if (Timeout? error) #f (raise error)))
               (lambda ()
                 (<- timeout: (and deadline (seconds->time deadline))
                     protocol: proto:/actor/control
                     ,(defer-reaction (!Ping) (publisher-reply! @envelope (!OK 'OK)))
                     ,(defer-reaction (!Shutdown)
                        (log.debug "Publisher shutting down" host: self.handle.host
                                   active: (length self.active))
                        (publisher-reply! @envelope (!OK 'shutdown))
                        (return (void)))
                     protocol: proto:/ensemble/publisher/control
                     ,(defer-reaction (? !SetAnnouncement?)
                        (publisher-control (publisher-set-announcement! self @message)))
                     ,(defer-reaction (? !SetRegistries?)
                        (publisher-control
                          (publisher-set-registries! self (!SetRegistries-registries @message))
                          (publisher-state self)))
                     ,(defer-reaction (? !SetRegistryAddresses?)
                        (publisher-control (publisher-set-registry-addresses! self @message)))
                     ,(defer-reaction (? !GetRegistryAddresses?)
                        (publisher-control (publisher-registry-addresses self (!GetRegistryAddresses-registry @message))))
                     ,(defer-reaction (!GetPublication)
                        (publisher-control (publisher-state self)))
                     protocol: proto:publication-attempt
                     ,(defer-reaction (? !PublicationResult?)
                        (publisher-result! self @message @source))
                     protocol: _
                     ,(defer-reaction _ (publisher-reply! @envelope (!Error "unexpected message"))))))))
        (when react (react))))))

;; Called on every owner exit, including failure. All workers are joined before
;; borrowed dependencies can be released; preserve the first failure.
(def (publisher-join-attempts! (self : publisher-actor))
  => :void
  (with-first-error (attempt failed? failure)
    (for-each
     (lambda ((target :- publisher-target))
       (attempt
        (lambda ()
          (using (result (thread-join!/error target.worker) :- !PublicationResult)
            (when result.failure
              (let (error result.failure)
                (unless (or (IOError? error) (Timeout? error)) (raise error))))))))
     self.active)
    (set! self.active [])
    (when (and failed? (not self.failure)) (set! self.failure failure))))

(def (publisher-owner-thread (startup   : Completion)
                             (book      : AddressBook)
                             (config    : PublisherConfig)
                             (addresses : :list)
                             (aliases   : :list)
                             (registries : :list))
  => :void
  (thread-local-set! host-thread-key 'publisher)
  (let ((self #f) (started? #f))
    (with-catch
     (lambda (error)
       (log.error "Publisher owner failed" exception: (exception->string error))
       (if started?
         (using (self :- publisher-actor) (set! self.failure error))
         (completion-error! startup error)))
     (lambda ()
       (using ((host (actor-local-host) :- ActorHost)
               (limits (book.limits) :- AddressBookLimits))
         (let* ((config (normalize-publisher-config config limits))
                (handle (Handle (host.name) actor:/ensemble/publisher))
                (template
                 (normalize-host-registration/normalized-limits
                  (HostRegistration host: (Handle-host handle) addresses: addresses aliases: aliases) limits)))
           (set! self
             (publisher-actor book: book config: config
                              wire-config: (ResolverConfig address-book-limits: limits)
                              owner: (current-thread) peer: (actor-local-peer) handle: handle
                              template: template refresh-retry: (PublisherConfig-retry-delay-initial config)
                              mutex: (make-mutex 'ensemble-publisher)))
           (using (self :- publisher-actor)
             (publisher-validate-template! self self.template)
             (publisher-set-registries! self registries)
             (register-actor! actor:/ensemble/publisher)
             (set! self.this (Publisher self))
             (log.debug "Publisher started" host: self.handle.host
                        registries: (length self.targets)
                        interval: self.config.publication-interval ttl: self.config.registration-ttl)
             (set! started? #t)
             (completion-post! startup self.this)
             (publisher-loop self))))))
    (when self
      (using (self :- publisher-actor)
        (publisher-join-attempts! self)
        (when self.failure
          (log.error "Publisher stopped with failure" host: self.handle.host
                     exception: (exception->string self.failure)))
        (log.debug "Publisher stopped" host: self.handle.host)))))

(def (new-publisher (book       : AddressBook)
                    (config     : PublisherConfig)
                    (addresses  : :list)
                    (aliases    : :list)
                    (registries : :list))
  => Publisher
  (let* ((startup (make-completion 'publisher-startup))
         (owner (spawn-host-thread 'ensemble/publisher
                  (cut publisher-owner-thread startup book config addresses aliases registries))))
    (with-catch
     (lambda (error)
       (ignore-errors (thread-join!/error owner))
       (raise error))
     (lambda () (: (completion-wait! startup) Publisher)))))

(def (publisher-close (self : publisher-actor))
  => :void
  (when (eq? (current-thread) self.owner)
    (raise-contract-violation publisher-close "publisher close from its owner"))
  (do-with-lock self.mutex
    (unless (or self.close-requested? (thread-dead? self.owner))
      (-> self.peer (!Shutdown) proto:/actor/control)
      (set! self.close-requested? #t)))
  ;; The join, not the acknowledgement, is the resource-release boundary.
  (thread-join!/error self.owner)
  (when self.failure (raise self.failure)))

(def (publisher-peer (self : publisher-actor))
  => LocalActor
  self.peer)

(def (publisher-handle (self : publisher-actor))
  => Handle
  self.handle)

(implement
 (Closer
  (publisher-actor
   (close __publisher-close)))
 (Publisher
  (publisher-actor
   (peer __publisher-peer)
   (handle __publisher-handle))))
