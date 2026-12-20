;;; -*- Gerbil -*-
;;; © Gerbil contributors
prelude: :std/ensemble/server/lang
(import :std/ensemble/svc/sys/exec/interface)

;; Only the pod launcher needs access to the operator's rootless Podman store.
;; Remote bundle composition evaluates these paths on the deployment machine.
(def pod-environment
  (filter-map (lambda (key)
                (alet (value (getenv key #f)) (string-append key "=" value)))
              '("HOME" "USER" "PATH" "XDG_RUNTIME_DIR" "XDG_DATA_HOME" "XDG_CONFIG_HOME")))

(def state (path-expand (getenv "JOURNAL_STATE" "~/greenhouse-journal")))
(def port (getenv "JOURNAL_DB_PORT" "55432"))

(defserver journal
  (listen (InetAddress inaddr-any4 18443))
  (announce (DNSAddress "spark.lan" 18443))
  (system "/sys/exec/v0"
    (ExecConfig executions:
      [(ExecutionSpec name: "journal-db" restart: 'permanent
         params: (ExecParams program: "/usr/bin/env" directory: "../.."
                  arguments: ["gxi" "svc/app/httpd/v0/deployment/run-db.ss" state port]
                  environment: pod-environment))]))
  (service "/app/httpd/v0"
    (factory :tutorial/httpd/application 'new-journal-params)
    (config [state port])
    (content "www/" "www/")
    (content "deployment/" "deployment/")))
