;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Managed scheduling, accepted-stream dispatch, framed workers, and renewal facade
(import ./connection/types
        ./connection/scheduler
        ./connection/parent
        ./connection/transport
        ./connection/lease
        ./connection/renewal-state
        ./connection/renewal-protocol)
(export (struct-out ConnectionScheduler
                    ConnectionWork
                    ConnectionStream)
        make-connection-scheduler
        connection-control-reserve!
        connection-control-available
        connection-control-fill!
        connection-control-cancel!
        connection-scheduler-register!
        connection-scheduler-credit!
        connection-scheduler-fin!
        connection-scheduler-reset!
        connection-scheduler-remove!
        connection-queue-remove
        connection-scheduler-next!
        connection-work-release!
        connection-scheduler-close!
        (struct-out ConnectionParent)
        make-connection-parent
        connection-parent-attach!
        connection-parent-start!
        connection-parent-register!
        connection-parent-next!
        connection-parent-release!
        connection-parent-reset!
        connection-parent-remove!
        connection-parent-close!
        connection-parent-join!
        (struct-out NetworkConnection
                    ConnectionOpening)
        connection-opening-cancel!
        connection-dispatch-opening!
        make-network-connection
        connection-activate!
        connection-shutdown!
        connection-expiration
        connection-enable-renewable!
        connection-protect-renewal!
        connection-request-renewal!
        connection-renewal-close!
        connection-renewal-dispatch!)

(%connection-ops-init!
  (%ConnectionOps
    connection-opening-select!
    connection-opening-released!
    connection-opening-cancel!
    connection-reap-openings!
    connection-service-openings!
    connection-dispatch-opening!
    connection-protect-renewal!
    connection-protect-renewal-locked!
    connection-renewal-scopes
    connection-renewal-workers
    connection-renewal-request-select!
    connection-renewal-select!
    connection-renewal-released!
    connection-renewal-dispatch!
    connection-renewal-thread
    connection-renewal-settle!
    connection-renewal-service!
    connection-renewal-reap!
    connection-renewal-close!))
