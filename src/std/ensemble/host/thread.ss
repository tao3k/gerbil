;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Shared non-inherited marker for Host-owned workers
(export host-thread-key)

;; Worker entry sets its role here. Keep the key independent of Host state so
;; resolver/publisher workers and source-instrumented Hosts share its identity.
(def host-thread-key (gensym 'host-thread))
