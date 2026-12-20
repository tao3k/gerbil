#!/usr/bin/env gxi
;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/crypto/random
        :std/encoding/hex
        :std/error
        :std/shell
        :std/string/misc
        :std/text/template)
(export main)

(def blog-schema #<<SQL
CREATE ROLE blog LOGIN PASSWORD '${password}';
CREATE TABLE posts (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    body text NOT NULL CHECK (octet_length(body) BETWEEN 1 AND 4096)
);
GRANT SELECT, INSERT ON posts TO blog;
GRANT USAGE ON SEQUENCE posts_id_seq TO blog;
SQL
)

;; The bootstrap server accepts connections only on its private Unix socket.
(def (initialize-cluster! id password)
  ($ podman exec ,id initdb -D /db --auth-local=trust --auth-host=scram-sha-256)
  ($ podman exec -i ,id tee -a /db/pg_hba.conf
     :< (lambda (out) (display "host blog blog all scram-sha-256\n" out)))
  ($ podman exec ,id pg_ctl -D /db -o "-c listen_addresses='' -k /tmp"
     -l /tmp/init.log -w start)
  (unwind-protect!
    (begin
      ($ podman exec ,id createdb -h /tmp blog)
      ($ podman exec -i ,id psql -X -h /tmp -d blog -v ON_ERROR_STOP=1
         :< (lambda (out)
              (write-template out blog-schema password: password)))
      ($ podman exec ,id psql -XAt -h /tmp -d blog -c
         "SELECT system_identifier FROM pg_control_system()" :> read-line))
    ($ podman exec ,id pg_ctl -D /db -m fast -w stop)))

(def (main state)
  (unless (string-prefix? "/" state)
    (raise-bad-argument init-db "absolute state directory" state))
  (let ((data (path-expand "data" state))
        (password (hex-encode (random-bytes 32))))
    (create-directory* (path-directory state) #o700)
    ;; Exclusive creation keeps a second initialization away from existing data.
    (create-directory [path: state permissions: #o700])
    (create-directory [path: data permissions: #o700])
    (call-with-output-file [path: (path-expand "blog.password" state) permissions: #o600]
      (lambda (out) (display password out) (newline out)))
    (let (id ($ podman run --detach --pull=never --network=none --init --stop-signal=SIGTERM
                --user postgres --volume ,(string-append data ":/db:Z,U")
                --entrypoint sleep docker.io/library/postgres:17-alpine infinity :> read-line))
      (unwind-protect!
        (let (cluster (initialize-cluster! id password))
          (write-file-string (path-expand "cluster-id" state) (string-append cluster "\n")))
        ($ podman rm --force ,id)))))
