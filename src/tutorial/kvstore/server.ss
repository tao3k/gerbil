;;; -*- Gerbil -*-
;;; © vyzo and Gerbil contributors
(import :std/actor
        :std/encoding/zlib
        :std/ensemble/svc/util
        :std/error
        :std/log
        :std/sync/completion
        :clan/db/lmdb
        ./proto)
(export run-store call-with-store)

(def (call-with-store (directory : :string) (proc : :procedure))
  (let* ((ready (make-completion))
         (thread (spawn/name 'kvstore run-store ready directory))
         (store (LocalActor thread)))
    (try
     (completion-wait! ready)
     (try (proc store)
          (finally (shutdown-actor store)))
     (finally (thread-join! thread)))))

(def (run-store (ready : Completion) (directory : :string))
  (with-service-error ready log.error "kvstore failed"
    (let (env (lmdb-open directory))
      (try
       (let (db (lmdb-open-db env "kvstore"))
         (completion-post! ready (void))
         (serve env db))
       (finally (lmdb-close env))))))

(def (serve env db)
  (defrule (reply expr)
    (with-service-reply @envelope
      (e (log.warn "kvstore request failed" exception: (exception->string e)))
      expr))
  (let/cc done
    (while #t
      (<- protocol: proto:/app/kvstore
          (message (reply (dispatch env db message)))
          protocol: proto:/actor/control
          ,(@ping)
          ,(@status (reply (pgetq entries: (transaction env (cut lmdb-db-stat <> db)))))
          ,(@shutdown (done (void)))
          ,@(@unexpected log.warn)))))

(def (transaction env operation)
  (let* ((txn (lmdb-txn-begin env))
         (result (try (operation txn)
                      (catch (e)
                        (lmdb-txn-abort txn)
                        (raise e)))))
    ;; Commit consumes the transaction, even if it fails.
    (lmdb-txn-commit txn)
    result))

(def (dispatch env db message)
  (match message
    (['get (? string? key)]
     (let (bytes (transaction env (cut lmdb-get <> db key)))
       (and bytes (uncompress bytes))))
    (['put (? string? key) (? u8vector? value)]
     (let (bytes (compress value))
       (transaction env (cut lmdb-put <> db key bytes))
       (u8vector-length value)))
    (['remove (? string? key)]
     (transaction env (cut lmdb-del <> db key))
     #t)
    (else (error "invalid kvstore request"))))
