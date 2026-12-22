;;; -*- Gerbil -*-
;;; © vyzo and Gerbil contributors
(import :std/cli/getopt
        :std/error
        :std/misc/ports
        :std/serde/marshal
        :std/serde/unmarshal
        ./proto
        ./server)
(export main)

(def (main . args)
  (def db (option 'db "-d" "--db" default: "kvstore.db" help: "LMDB directory"))
  (def key (argument 'key help: "string key"))
  (def input (option 'input "-i" "--input" default: "-" help: "input file or - for stdin"))
  (def output (option 'output "-o" "--output" default: "-" help: "output file or - for stdout"))
  (call-with-getopt
    (lambda (command options)
      (try (run-command command options)
           (catch (e)
             (display (exception->string e) (current-error-port))
             (exit 1))))
    args
    program: "kvstorec"
    help: "Read and write a local key-value store"
    (command 'put help: "store bytes" db input key)
    (command 'get help: "retrieve bytes" db output key)
    (command 'put-object help: "read and store a datum" db input key)
    (command 'get-object help: "retrieve and print a datum" db output key)
    (command 'remove help: "delete a key" db key)))

(def (run-command command options)
  (def key (hash-ref options 'key))
  (call-with-store (hash-ref options 'db)
    (lambda (store)
      (case command
        ((put put-object)
         (kvstore-put! store key (read-value (hash-ref options 'input) command)))
        ((get get-object)
         (let (bytes (kvstore-get store key))
           (unless bytes (error "no such key" key))
           (write-value (hash-ref options 'output) command bytes)))
        ((remove) (kvstore-remove! store key))))))

(def (read-value path command)
  (def (load-value port)
    (if (eq? command 'put)
      (read-all-as-u8vector port)
      (marshal (read port))))
  (if (equal? path "-")
    (load-value (current-input-port))
    (call-with-input-file path load-value)))

(def (write-value path command (bytes : :u8vector))
  (def (save-value port)
    (if (eq? command 'get)
      (write-subu8vector bytes 0 (u8vector-length bytes) port)
      (let (env (unmarshal-environment intern-symbol: string->symbol
                                        intern-keyword: string->keyword
                                        allow-class: (lambda (_) #f)))
        (write (unmarshal bytes env) port)
        (newline port))))
  (if (equal? path "-")
    (save-value (current-output-port))
    (call-with-output-file path save-value)))
