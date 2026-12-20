#!/usr/bin/env gxi
;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import (only-in :gerbil/runtime/thread spawn-thread)
        :std/error
        :std/os/signal
        :std/os/signal-handler
        :std/shell
        :std/string/misc
        :std/sync/completion)
(export main)

;; Forward the database log and report an unexpected database exit to Exec.
(def (watch-db-thread id done)
  (try
   ($ setsid podman logs --follow ,id)
   (let (status ($ setsid podman wait ,id :> read-line))
     (unless (equal? status "0")
       (raise-io-error run-db "PostgreSQL exited unsuccessfully" status))
     (completion-try-post! done 'exited))
   (catch (e) (completion-try-error! done e))))

;; The probe mounts the same volumes read-only and exits before postgres starts.
(def (run-postgres! pod name data cluster done)
  (let* ((image "docker.io/library/postgres:17-alpine")
         (id ($ setsid podman create --pull=never --pod ,pod
                --name ,(string-append name "-postgres") --stop-signal=SIGINT
                --user postgres --volume ,(string-append data ":/db:Z")
                --entrypoint postgres ,image -D /db -c "listen_addresses=*" :> read-line))
         (actual ($ setsid podman run --rm --pull=never --pod ,pod --user postgres
                    --volumes-from ,(string-append id ":ro") --env LC_ALL=C
                    --entrypoint pg_controldata ,image /db
                    :: sed -n "s/^Database system identifier: *//p" :> read-line)))
    (unless (equal? actual cluster)
      (raise-io-error run-db "unexpected PostgreSQL cluster" cluster actual))
    (unless (completion-ready? done)
      ($ setsid podman start ,id)
      (let (watcher (spawn-thread (cut watch-db-thread id done)))
        (unwind-protect!
          (completion-wait! done)
          ($ setsid podman stop ,id)
          (thread-join! watcher))))))

(def (main state (port "55432"))
  (unless (let (n (string->number port))
            (and (exact-integer? n) (<= 1 n 65535) (equal? port (number->string n))))
    (raise-bad-argument run-db "decimal TCP port in 1..65535" port))
  (unless (string-prefix? "/" state)
    (raise-bad-argument run-db "absolute state directory" state))
  (let* ((data (path-expand "data" state))
         (cluster (string-trim (read-file-string (path-expand "cluster-id" state))))
         (name (string-append "journal-db-" port))
         (done (make-completion)))
    (unless (and (file-exists? data) (eq? (file-type data) 'directory))
      (raise-bad-argument run-db "absolute path to initialized database state" state))
    (unless (and (not (string-empty? cluster)) (string-every (lambda (c) (char<=? #\0 c #\9)) cluster))
      (raise-bad-argument run-db "expected a PostgreSQL cluster identifier" cluster))
    ;; Exec signals our process group. Each setsid lets Podman finish its operation.
    (let (stop (cut completion-try-post! done 'stop))
      (add-signal-handler! SIGINT stop)
      (add-signal-handler! SIGTERM stop)
      (unwind-protect!
        (let (pod ($ setsid podman pod create --name ,name --network=pasta
                      --publish ,(string-append "127.0.0.1:" port ":5432/tcp") :> read-line))
          (unwind-protect!
            (unless (completion-ready? done)
              (run-postgres! pod name data cluster done))
            ($ setsid podman pod rm --force ,pod)))
        (remove-signal-handler! SIGTERM)
        (remove-signal-handler! SIGINT)))))
