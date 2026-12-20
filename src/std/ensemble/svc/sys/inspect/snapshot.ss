;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Collect value snapshots through the owning component interfaces
(import :std/actor/host
        :std/error
        :std/iter
        :std/sync/wg
        :std/ensemble/host/interface
        :std/ensemble/host/supervisor/interface
        :std/ensemble/server/interface
        ./interface)
(export inspect-info
        inspect-actors
        inspect-services
        inspect-service-status
        inspect-supervision
        inspect-connections
        inspect-streams)

(def (inspect-info (server : Server))
  => ServerInfo
  (using ((host (server.host) : Host)
          (network (host.network-control) : NetworkControl)
          (actors (host.actor-host) : ActorHost))
    (ServerInfo name: (server.name) aliases: (server.aliases) host: (network.host)
                version: (gerbil-version-string) state: (server.state)
                listening: (network.listening) actors: (length (actors.actors))
                connections: (length (network.connections)))))

(def (inspect-actors (server : Server))
  => :list
  (using (host (server.host) : Host)
    (host.actors)))

(def (inspect-child (child : ChildStatus))
  => ChildInfo
  (ChildInfo name: child.name kind: child.kind state: child.state
             waiting-for: child.waiting-for restarts: child.restarts
             failure: (and child.failure (exception->string child.failure))))

(def (inspect-service-status (server : Server)
                             (config : InspectConfig)
                             (own    : InspectStatus)
                             (name   : :string))
  => :t
  (if (string=? name actor:/sys/inspect)
    own
    (server.status name timeout: config.status-timeout)))

(def (inspect-service (server     : Server)
                      (supervisor : Supervisor)
                      (config     : InspectConfig)
                      (own        : InspectStatus)
                      (name       : :string))
  => ServiceInfo
  (using (result (ServiceInfo name: name) : ServiceInfo)
    (try
     (using (child (supervisor.lookup name) :? ChildStatus)
       (when child
         (set! result.child (inspect-child child))))
     (set! result.status (inspect-service-status server config own name))
     (catch (e)
       (set! result.error (exception->string e))))
    result))

;; Each task owns one vector slot. The existing transient workgroup bounds
;; parallel status RPCs and is joined before publishing the completed inventory.
(def (inspect-services (server : Server)
                       (config : InspectConfig)
                       (own    : InspectStatus))
  => :list
  (using ((host (server.host) : Host)
          (supervisor (host.supervisor) : Supervisor))
    (let* ((names (list->vector (server.services)))
           (count (vector-length names))
           (results (make-vector count))
           (wg (make-wg (min count config.status-workers))))
      (unwind-protect!
        (for (i (in-range count))
          (wg-add! wg
            (lambda ()
              (vector-set! results i
                (inspect-service server supervisor config own (vector-ref names i))))))
        (wg-wait! wg))
      (vector->list results))))

;; A path is a list of exact supervisor names; individual names can contain '/'.
;; Missing or inaccessible subtrees raise rather than masquerading as empty ones.
(def (inspect-supervision (server : Server)
                          (path   : :list))
  => :list
  (using (host (server.host) : Host)
    (let loop ((supervisor (host.supervisor)) (path path))
      (using (supervisor :- Supervisor)
        (if (null? path)
          (map inspect-child (supervisor.children))
          (let (child (supervisor.supervisor (car path)))
            (unless child
              (raise-io-closed Inspect.supervision "supervisor is unavailable" (car path)))
            (loop child (cdr path))))))))

(def (inspect-connections (server : Server))
  => :list
  (using ((host (server.host) : Host)
          (network (host.network-control) : NetworkControl))
    (map
     (lambda ((connection :- Connection))
       (ConnectionInfo peer: (connection.peer) address: (connection.address)
                       peer-address: (connection.peer-address)
                       direction: (connection.direction) expire: (connection.expire)))
     (network.connections))))

(def (inspect-streams (server : Server))
  => :list
  (using ((host (server.host) : Host)
          (network (host.network-control) : NetworkControl))
    (network.streams)))
