;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Deterministic address book storage and lifecycle tests
(import :std/build-config)
(cond-expand
 (config-have-sqlite
  (import :std/test
          :std/error
          :std/db/interface
          :std/db/db
          :std/db/cache
          :std/db/sqlite
          :std/io/tempfile
          :std/interface
          :std/list/walist
          :std/log
          (only-in :std/log/system system-log-lovel)
          :std/sync/channel
          :std/time/time
          :std/net/address/types
          :std/ensemble/address
          ./interface
          ./codec
          (except-in ./db new-address-book)
          (only-in :std/ensemble/host/addrbook new-address-book new-client-address-book))
  (export addrbook-db-test)

  (def did (normalize-host-did "did:key:u7QG0we2qQbcUezEnguPAkDNCNxlPEH-cLRXWVCYdokueLA"))
  (def other-did (normalize-host-did "did:key:z6MkhaXgBZDvotDkL5257faiztiGiC2QtKLGpbnnEGta2doK"))
  (def limits (AddressBookLimits maximum-lifetime: 100 default-name-limit: 1 maximum-name-limit: 4))

  (def (record (issued :? :integer := 100)
               (expire :? :integer := 190)
               (aliases : List := ["old" "shared"])
               (host : :string := did)) => HostRegistration
    (HostRegistration host: host addresses: [(DNSAddress "host.example" 1234)]
                      aliases: aliases issued-at: issued expire: expire))

  (def (snapshot (records : List)) => List
    (map (lambda ((r : HostRegistration))
           [r.host r.issued-at r.expire r.aliases
            (map encode-host-address r.addresses)]) records))

  (def (at (db : address-book-db) (now : :integer := 110)) => List
    (snapshot (address-book-db-host-at db did now)))

  (def (fault (stage : :symbol) (value : :t)) => :procedure
    (lambda (actual) (when (eq? actual stage) (raise value))))

  ;; Tagged results distinguish raised #f from successful #f/void.
  (def (capture (thunk : :procedure)) => List
    (with-catch (lambda (e) ['error e]) (lambda () ['ok (thunk)])))

  (defclass (addrbook-log-sink BasicLogger) ((records :- Channel)) final: #t)
  (defmethod {log addrbook-log-sink}
    (lambda ((self : addrbook-log-sink) (entry : Record))
      (when (string=? entry.source "/ensemble/addrbook")
        (channel-try-put self.records entry))
      (void))
    interface: Logger)
  (defmethod {start! addrbook-log-sink} void interface: LogSink)
  (defmethod {stop! addrbook-log-sink} void interface: LogSink)
  (@implement Logger addrbook-log-sink)
  (@implement LogSink addrbook-log-sink)

  ;; Sinks cannot be removed: reuse one bounded capture and silence it between runs.
  (def log-capture
    (addrbook-log-sink name: "/ensemble/addrbook/db-test"
                      level: (fx1- CRITICAL) records: (make-channel 1)))

  (def addrbook-db-test
    (test-suite "durable address book"
      (test-case "replacement, stale, identical, conflict and independent snapshots"
        (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
          (unwind-protect
            (using (original (record) :- HostRegistration)
              (address-book-db-update-at! db original 110)
              (let (saved (at db))
                (set! original.addresses [(UnixAddress "/changed")])
                (check (at db) => saved)
                (check (snapshot [(address-book-db-update-at! db (record) 110)]) => saved)
                (check (snapshot [(address-book-db-update-at! db (record 99 190) 110)]) => saved)
                (check-exception (address-book-db-update-at! db (record 100 180) 110)
                                 (lambda (e)
                                   (and (RegistrationConflict? e)
                                        (string? (Error-where e))
                                        (eq? (car (Error-irritants e))
                                             'address-book-db-update-at!))))
                (check (at db) => saved))
              (using (replacement (record 111 150 ["new" "shared"]) :- HostRegistration)
                (set! replacement.addresses [(UnixAddress "/new-endpoint")
                                            (DNSAddress "backup.example" 4321)])
                (address-book-db-update-at! db replacement 111)
                (check (snapshot (address-book-db-host-at db did 111)) => (snapshot [replacement])))
              (check (address-book-db-name-at db "old" #f #f 111) => [])
              (check (length (address-book-db-name-at db "new" #f #f 111)) => 1)
              (using (result (car (address-book-db-host-at db did 111)) :- HostRegistration)
                (set! result.aliases ["mutated"]))
              (check (length (address-book-db-name-at db "new" #f #f 111)) => 1))
            (address-book-db-close db))))

      (test-case "static separation, shared aliases, category filtering before limit"
        (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
          (unwind-protect
            (begin
              (address-book-db-static! db did (record #f #f))
              (address-book-db-static! db other-did (record #f #f ["shared"] other-did))
              (address-book-db-update-at! db (record 100 190 ["shared"] other-did) 110)
              (check (length (address-book-db-name-at db "shared" #f #f 110)) => 1)
              (check (map HostRegistration-host (address-book-db-name-at db "shared" 1 #t 110)) => [other-did])
              (check (length (address-book-db-name-at db "shared" 4 #f 110)) => 3)
              (address-book-db-update-at! db (record) 110)
              (check (map HostRegistration-issued-at (address-book-db-host-at db did 110)) => [100 #f])
              (address-book-db-static! db did #f)
              (check (map HostRegistration-issued-at (address-book-db-host-at db did 110)) => [100])
              (check-exception (address-book-db-static! db did (record)) ContractViolation?)
              (check-exception (address-book-db-static! db did (record #f #f [] other-did)) ContractViolation?)
              (check-exception (address-book-db-static! db did
                                (HostRegistration host: did addresses: [] aliases: ["bad"])) ContractViolation?)
              (address-book-db-static! db did (record #f #f))
              (address-book-db-static! db did (HostRegistration host: did addresses: []))
              (check (length (address-book-db-host-at db did 110)) => 1)
              (for-each (lambda (n) (check-exception (address-book-db-name-at db "shared" n #f 110) ContractViolation?)) [0 -1 5])
              (check-exception (address-book-db-name-at db "" 1 #f 110) ContractViolation?))
            (address-book-db-close db))))

      (test-case "effective names select dynamic before matching and limiting without mutating static"
        (let* ((hosts (list-sort string<? [did other-did]))
               (first (car hosts)) (second (cadr hosts))
               (first-static (record #f #f ["shared" "static-only"] first))
               (second-static (record #f #f ["shared"] second))
               (dynamic (record 100 120 ["shared"] first)))
          (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
            (unwind-protect
              (begin
                (address-book-db-static! db first first-static)
                (address-book-db-static! db second second-static)
                (address-book-db-update-at! db dynamic 110)
                (check (snapshot (address-book-db-name-at db "shared" 2 #f 110 effective: #t))
                       => (snapshot [dynamic second-static]))
                (check (snapshot (address-book-db-name-at db "shared" 4 #f 110))
                       => (snapshot [dynamic first-static second-static]))
                (check (snapshot (address-book-db-name-at db "shared" 2 #t 110 effective: #t))
                       => (snapshot [dynamic]))
                ;; The dynamic record shadows even aliases that it does not contain.
                (check (address-book-db-name-at db "static-only" 1 #f 110 effective: #t) => [])
                (check (snapshot (address-book-db-name-at db "static-only" 1 #f 110))
                       => (snapshot [first-static]))
                (address-book-db-update-at! db (record 111 120 ["new"] first) 111)
                ;; An early shadowed static match must not consume the result limit.
                (check (snapshot (address-book-db-name-at db "shared" 1 #f 111 effective: #t))
                       => (snapshot [second-static]))
                (check (snapshot (filter (lambda (r) (not (HostRegistration-issued-at r)))
                                         (address-book-db-host-at db first 111)))
                       => (snapshot [first-static]))
                ;; Exact expiry and the persisted floor restore the original static rows.
                (check (snapshot (address-book-db-name-at db "shared" 2 #f 120 effective: #t))
                       => (snapshot [first-static second-static]))
                (address-book-db-cleanup-at! db 120)
                (check (snapshot (address-book-db-name-at db "shared" 2 #f 110 effective: #t))
                       => (snapshot [first-static second-static]))
                (check (address-book-db-name-at db "shared" 2 #t 120 effective: #t) => [])
                (address-book-db-cleanup-at! db 211)
                (check (snapshot (address-book-db-host-at db first 211))
                       => (snapshot [first-static])))
              (address-book-db-close db)))))

      (test-case "effective name mode is available through the public interface"
        (using (book (new-address-book ":memory:" limits) :- AddressBook)
          (unwind-protect
            (let* ((now (current-time-seconds))
                   (static (record #f #f ["shared"]))
                   (dynamic (record now (+ now 60) ["new"])))
              (book.set-static-host-registration! did static)
              (book.update-host-registration! dynamic)
              (check (snapshot (book.name-hosts "shared")) => (snapshot [static]))
              (check (book.name-hosts "shared" effective: #t) => [])
              (check (snapshot (book.name-hosts "new" effective: #t)) => (snapshot [dynamic]))
              (check (snapshot (book.host-addresses did)) => (snapshot [dynamic static])))
            (book.close))))

      (test-case "exact alias DID/category order and shared membership preservation"
        (let* ((hosts (list-sort string<? [did other-did]))
               (first (car hosts)) (second (cadr hosts))
               (first-dynamic (record 100 190 ["shared"] first))
               (first-static (record #f #f ["shared"] first))
               (second-dynamic (record 100 190 ["shared"] second))
               (second-static (record #f #f ["shared"] second)))
          (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
            (unwind-protect
              (begin
                ;; Insert in reverse DID order so insertion order cannot pass.
                (address-book-db-static! db second second-static)
                (address-book-db-update-at! db second-dynamic 110)
                (address-book-db-static! db first first-static)
                (check (snapshot (address-book-db-name-at db "shared" 1 #t 110))
                       => (snapshot [second-dynamic]))
                (address-book-db-update-at! db first-dynamic 110)
                (check (snapshot (address-book-db-name-at db "shared" 4 #f 110))
                       => (snapshot [first-dynamic first-static second-dynamic second-static]))
                (check (snapshot (address-book-db-name-at db "shared" 4 #t 110))
                       => (snapshot [first-dynamic second-dynamic]))
                (address-book-db-update-at! db (record 111 190 ["replacement"] first) 111)
                (check (snapshot (address-book-db-name-at db "shared" 4 #f 111))
                       => (snapshot [first-static second-dynamic second-static]))
                (address-book-db-static! db first #f)
                (check (snapshot (address-book-db-name-at db "shared" 4 #f 111))
                       => (snapshot [second-dynamic second-static])))
              (address-book-db-close db)))))

      (test-case "file reopen, pragmas, short newer lease and exact retention boundary"
        (call-with-temporary-directory "addrbook-"
          (lambda (dir)
            (let* ((path (path-expand "book.db" dir)) (db (open-address-book-db path limits)))
              (unwind-protect
                (begin
                  (using (db :- address-book-db)
                    (check (db.connection.query "PRAGMA foreign_keys" []) => [1])
                    (check (db.connection.query "PRAGMA journal_mode" []) => ["wal"])
                    (check (db.connection.query "PRAGMA synchronous" []) => [2]))
                  (address-book-db-static! db did (record #f #f ["static"]))
                  (address-book-db-update-at! db (record) 110)
                  (address-book-db-update-at! db (record 111 120 ["new"]) 111)
                  (address-book-db-close db)
                  (set! db (open-address-book-db path limits))
                  (check (map HostRegistration-issued-at (address-book-db-host-at db did 119)) => [111 #f])
                  (check (length (address-book-db-name-at db "new" 1 #t 119)) => 1)
                  (check (map HostRegistration-issued-at (address-book-db-host-at db did 120)) => [#f])
                  (check (address-book-db-name-at db "new" 1 #t 120) => [])
                  (check (HostRegistration-issued-at (address-book-db-update-at! db (record) 121)) => 111)
                  (address-book-db-cleanup-at! db 210)
                  (using (db :- address-book-db)
                    (check (db.connection.query "SELECT issued_at FROM registrations WHERE kind = 0" []) => [111]))
                  (address-book-db-cleanup-at! db 211)
                  (using (db :- address-book-db)
                    (check (db.connection.query "SELECT issued_at FROM registrations WHERE kind = 0" []) => [])
                    (check (db.connection.query "SELECT reclamation_floor FROM book_policy" []) => [211]))
                  (check-exception (address-book-db-update-at! db (record) 110) ContractViolation?)
                  (address-book-db-close db)
                  (set! db (open-address-book-db path limits))
                  (check-exception (address-book-db-update-at! db (record) 110) ContractViolation?)
                  (check (map HostRegistration-issued-at (address-book-db-host-at db did 110)) => [#f])
                  (address-book-db-close db)
                  (check-exception (open-address-book-db path (AddressBookLimits maximum-lifetime: 101)) CorruptAddressBook?))
                (address-book-db-close db))))))

      (test-case "a read-only book reads an existing file and changes nothing"
        (call-with-temporary-directory "addrbook-ro-"
          (lambda (dir)
            (let* ((path (path-expand "book.db" dir))
                   (missing (path-expand "missing.db" dir))
                   (db (open-address-book-db path limits)))
              (address-book-db-static! db did (record #f #f ["static"]))
              (address-book-db-update-at! db (record) 110)
              (address-book-db-close db)
              (let* ((before (file-info path))
                     (ro (open-address-book-db path limits read-only: #t)))
                (unwind-protect
                  (using (ro :- address-book-db)
                    (check ro.cleanup => #f)
                    (check (ro.connection.query "PRAGMA journal_mode" []) => ["wal"])
                    (check (map HostRegistration-issued-at (address-book-db-host-at ro did 110)) => [100 #f])
                    (check (length (address-book-db-name-at ro "static" 1 #f 110)) => 1)
                    (check-exception (address-book-db-update-at! ro (record 111 120 ["new"]) 111) true))
                  (address-book-db-close ro))
                (let (after (file-info path))
                  (check (file-info-size after) => (file-info-size before))
                  (check (time->seconds (file-info-last-modification-time after))
                         => (time->seconds (file-info-last-modification-time before)))))
              (check-exception (open-address-book-db missing limits read-only: #t) true)
              (check (file-exists? missing) => #f)
              ;; a client reads the profile and writes only its personal book
              (let (before (file-info path))
                (using (book (new-client-address-book (path-expand "personal.db" dir) path limits 60)
                             :- AddressBook)
                  (unwind-protect
                    (begin
                      (check (length (book.host-addresses did)) => 1)
                      (book.set-static-host-registration! other-did (record #f #f ["mine"] other-did))
                      (check (length (book.host-addresses other-did)) => 1))
                    (book.close)))
                (check (time->seconds (file-info-last-modification-time (file-info path)))
                       => (time->seconds (file-info-last-modification-time before))))))))

      (test-case "static and dynamic routes retain their scopes and order across reopen"
        (call-with-temporary-directory "addrbook-scopes-"
          (lambda (dir)
            (let* ((path (path-expand "book.db" dir))
                   (vpn (ScopedAddress "vyzo.internal" (DNSAddress "web" 443)))
                   (local (ScopedAddress "oak.vyzo.internal" (UnixAddress "/run/web")))
                   (public (DNSAddress "web.example" 443))
                   (db (open-address-book-db path limits)))
              (unwind-protect
                (begin
                  (address-book-db-static! db did (HostRegistration host: did addresses: [local public]))
                  (address-book-db-update-at! db
                    (HostRegistration host: did addresses: [public vpn] issued-at: 100 expire: 190)
                    110)
                  (address-book-db-close db)
                  (set! db (open-address-book-db path limits))
                  (check (map HostRegistration-addresses (address-book-db-host-at db did 110))
                         => [[public vpn] [local public]]))
                (address-book-db-close db))))))

      (test-case "retained expired row stays hidden after floor rollback and file reopen"
        (call-with-temporary-directory "addrbook-floor-"
          (lambda (dir)
            (let* ((path (path-expand "book.db" dir))
                   (db (open-address-book-db path limits cleanup-interval: 3600)))
              (unwind-protect
                (begin
                  (address-book-db-update-at! db (record 160 200 ["retained"]) 160)
                  (check (parameterize ((current-address-book-fault (fault 'before-commit #f)))
                           (capture (lambda () (address-book-db-cleanup-at! db 200))))
                         => ['error #f])
                  (address-book-db-close db)
                  (set! db (open-address-book-db path limits cleanup-interval: 3600))
                  (using (db :- address-book-db)
                    (check (db.connection.query "SELECT reclamation_floor FROM book_policy" []) => [0]))
                  (check (at db 160) => (snapshot [(record 160 200 ["retained"])]))
                  (address-book-db-cleanup-at! db 200)
                  (address-book-db-cleanup-at! db 160)
                  (check (at db 160) => [])
                  (check (address-book-db-name-at db "retained" 4 #f 160) => [])
                  (address-book-db-close db)
                  (set! db (open-address-book-db path limits cleanup-interval: 3600))
                  (using (db :- address-book-db)
                    (check (db.connection.query "SELECT reclamation_floor FROM book_policy" []) => [200])
                    (check (db.connection.query "SELECT issued_at, expire, retain_until FROM registrations" [])
                           => [#(160 200 260)])
                    (check (db.connection.query "SELECT alias FROM registration_aliases" []) => ["retained"]))
                  (check (at db 160) => [])
                  (check (address-book-db-name-at db "retained" 4 #f 160) => [])
                  (check (address-book-db-name-at db "retained" 4 #t 160) => [])
                  (check-exception (address-book-db-update-at! db (record 160 200 ["retained"]) 160)
                                   ContractViolation?))
                (address-book-db-close db))))))

      (test-case "rollback at every replacement stage preserves rows and statement reuse"
        (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
          (unwind-protect
            (begin
              (address-book-db-update-at! db (record) 110)
              (let (saved (at db))
                (for-each
                 (lambda (stage)
                   (check (parameterize ((current-address-book-fault (fault stage #f)))
                            (capture (lambda () (address-book-db-update-at! db (record 111 150 ["new"]) 111))))
                          => ['error #f])
                   (check (at db) => saved)
                   (check (address-book-db-name-at db "new" 1 #f 111) => [])
                   (check (length (address-book-db-name-at db "old" 1 #f 111)) => 1))
                 '(before-begin parent address-delete alias-delete address-insert alias-insert before-commit)))
              (db.connection.exec! "PRAGMA query_only = ON" [])
              (check-exception (address-book-db-update-at! db (record 111 150) 111) SQLError?)
              (db.connection.exec! "PRAGMA query_only = OFF" [])
              (address-book-db-update-at! db (record 111 150 ["new"]) 111)
              (check (HostRegistration-issued-at (car (address-book-db-host-at db did 111))) => 111))
            (address-book-db-close db))))

      (test-case "cleanup floor and deletion roll back together"
        (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
          (unwind-protect
            (begin
              (address-book-db-update-at! db (record) 110)
              (for-each
               (lambda (stage)
                 (check (parameterize ((current-address-book-fault (fault stage 'cleanup-failed)))
                          (capture (lambda () (address-book-db-cleanup-at! db 200))))
                        => ['error 'cleanup-failed])
                 (check (db.connection.query "SELECT reclamation_floor FROM book_policy" []) => [0])
                 (check (db.connection.query "SELECT COUNT(*) FROM registrations" []) => [1]))
               '(floor reclaim before-commit))
              (address-book-db-cleanup-at! db 200)
              (address-book-db-cleanup-at! db 100)
              (check (db.connection.query "SELECT reclamation_floor FROM book_policy" []) => [200])
              (check (db.connection.query "SELECT COUNT(*) FROM registrations" []) => [0]))
            (address-book-db-close db))))

      (test-case "secondary rollback failure reaches the system logger preserving primary #f"
        (using (sink log-capture :- addrbook-log-sink)
          (let ((system-level (system-log-lovel))
                (source-level (Logger-level (get-logger "/ensemble/addrbook" ERROR))))
            (add-system-sink! (LogSink sink))
            (try
             (begin
               (channel-try-get sink.records)
               (set-system-log-level! ERROR)
               (set-source-log-level! "/ensemble/addrbook" ERROR)
               (set-sink-log-level! sink.name ERROR)
               (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
                 (unwind-protect
                   (begin
                     (check
                      (parameterize
                          ((current-address-book-fault
                            (lambda (stage)
                              (case stage
                                ((parent) (raise #f))
                                ((rollback) (raise 'logged-rollback-failed))))))
                        (capture (lambda () (address-book-db-update-at! db (record) 110))))
                      => ['error #f])
                     (check db.closed? => #t)
                     (using (entry
                             (let (deadline (+ (##current-time-point) 5))
                               (let loop ()
                                 (or (channel-try-get sink.records)
                                     (begin
                                       (when (>= (##current-time-point) deadline)
                                         (error "rollback log deadline exceeded"))
                                       (thread-sleep! .01)
                                       (loop)))))
                             : Record)
                       (check entry.source => "/ensemble/addrbook")
                       (check entry.level => ERROR)
                       (check entry.msg => "unhandled exception")
                       (check (walist->list entry.data)
                              => (list (cons exception: (exception->string 'logged-rollback-failed))))))
                   (address-book-db-close db))))
             (finally
              (set-sink-log-level! sink.name (fx1- CRITICAL))
              (set-source-log-level! "/ensemble/addrbook" source-level)
              (set-system-log-level! system-level)
              (channel-try-get sink.records))))))

      (test-case "uncertain commit and failed rollback retire owner preserving primary #f"
        (for-each
         (lambda (mode)
           (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
             (unwind-protect
               (begin
                 (check (parameterize
                            ((current-address-book-fault
                              (lambda (stage)
                                (when (eq? stage (if (eq? mode 'commit) 'commit 'parent)) (raise #f))
                                (when (and (eq? mode 'rollback) (eq? stage 'rollback)) (raise 'rollback-failed)))))
                          (capture (lambda () (address-book-db-update-at! db (record) 110))))
                        => ['error #f])
                 (check db.closed? => #t)
                 (check-exception (at db) Closed?))
               (address-book-db-close db))))
         '(commit rollback)))

      (test-case "post-commit failure preserves committed state without replay"
        (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
          (unwind-protect
            (begin
              (check (parameterize ((current-address-book-fault (fault 'after-commit #f)))
                       (capture (lambda () (address-book-db-update-at! db (record) 110))))
                     => ['error #f])
              (check db.closed? => #f)
              (check (length (at db)) => 1)
              (check (HostRegistration-issued-at (address-book-db-update-at! db (record) 110)) => 100))
            (address-book-db-close db))))

      (test-case "broken error port cannot replace primary #f or prevent retirement"
        (call-with-temporary-directory "addrbook-stderr-"
          (lambda (dir)
            ;; The callback returns the port, which is closed before use below.
            (let (port (call-with-output-file (path-expand "closed-stderr" dir) values))
              (for-each
               (lambda (fail-notify?)
                 (using (db (open-address-book-db ":memory:" limits cleanup-interval: 0.01) :- address-book-db)
                   (unwind-protect
                     (begin
                       (check
                        (parameterize
                            ((current-error-port port)
                             (current-address-book-fault
                              (lambda (stage)
                                (case stage
                                  ((parent) (raise #f))
                                  ((rollback) (raise 'rollback-failed))
                                  ((close-notify) (when fail-notify? (raise 'notify-failed)))))))
                          (capture
                           (lambda ()
                             (let (now (current-time-seconds))
                               (address-book-db-update-at! db (record now (+ now 100)) now)))))
                        => ['error #f])
                       (check db.closed? => #t)
                       (check-exception (at db) Closed?)
                       (check-exception (db.connection.query "SELECT 1" []) ContractViolation?)
                       (using (cache db.statements :- StatementCache)
                         (check (hash-length cache.table) => 0))
                       (check (thread-join! db.cleanup 5 'timeout) => #!void))
                     (address-book-db-close db))))
               [#f #t])))))

      (test-case "notification failure still closes resources and joins cleanup"
        (using (db (open-address-book-db ":memory:" limits cleanup-interval: 0.01) :- address-book-db)
          (unwind-protect
            (let (closer
                  (spawn-thread
                   (lambda ()
                     (parameterize ((current-address-book-fault (fault 'close-notify 'notify-failed)))
                       (capture (lambda () (address-book-db-close db)))))))
              (check (thread-join! closer 5 'timeout) => ['error 'notify-failed])
              (check db.closed? => #t)
              (check-exception (db.connection.query "SELECT 1" []) ContractViolation?)
              (using (cache db.statements :- StatementCache)
                (check (hash-length cache.table) => 0))
              (check (thread-join! db.cleanup 0 'waiting) => #!void))
            (address-book-db-close db))))

      (test-case "opening preserves primary #f when cleanup and diagnostics fail"
        (call-with-temporary-directory "addrbook-open-stderr-"
          (lambda (dir)
            (let ((port (call-with-output-file (path-expand "closed-stderr" dir) values))
                  (path (path-expand "book.db" dir)))
              (check
               (parameterize
                   ((current-error-port port)
                    (current-address-book-fault
                     (lambda (stage)
                       (case stage
                         ((before-commit) (raise #f))
                         ((close-notify) (raise 'notify-failed))))))
                 (capture (lambda () (open-address-book-db path limits))))
               => ['error #f])
              (using (raw (new-db (sqlite-open path)) :- DB)
                (unwind-protect
                  (begin
                    (check (raw.query "PRAGMA user_version" []) => [0])
                    (raw.exec! "BEGIN EXCLUSIVE" [])
                    (raw.abort!))
                  (raw.close)))))))

      (test-case "commit outcome uncertainty retires and reopen recovers committed state"
        (call-with-temporary-directory "addrbook-commit-"
          (lambda (dir)
            (let* ((path (path-expand "book.db" dir)) (db (open-address-book-db path limits)))
              (unwind-protect
                (begin
                  (check (parameterize ((current-address-book-fault (fault 'commit-done #f)))
                           (capture (lambda () (address-book-db-update-at! db (record) 110))))
                         => ['error #f])
                  (check-exception (at db) Closed?)
                  (address-book-db-close db)
                  (set! db (open-address-book-db path limits))
                  (check (snapshot (address-book-db-host-at db did 110)) => (snapshot [(record)])))
                (address-book-db-close db))))))

      (test-case "admission uses floor for expiration but wall time for future skew"
        (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
          (unwind-protect
            (begin
              (address-book-db-cleanup-at! db 180)
              (check-exception (address-book-db-update-at! db (record 100 180) 100) ContractViolation?)
              (check-exception (address-book-db-update-at! db (record 161 200) 100) ContractViolation?)
              (address-book-db-update-at! db (record 160 200) 100)
              (check (length (at db 100)) => 1)
              (check-exception (address-book-db-update-at! db (record 160 261) 160) ContractViolation?)
              (check-exception (address-book-db-update-at! db (record #f #f) 160) ContractViolation?)
              (address-book-db-cleanup-at! db 200)
              (check (at db 100) => [])
              (check-exception (address-book-db-update-at! db (record 160 200) 160) ContractViolation?))
            (address-book-db-close db))))

      (test-case "longer retained horizon and SQL dynamic non-NULL constraints"
        (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
          (unwind-protect
            (begin
              (address-book-db-update-at! db (record) 110)
              (db.connection.exec! "UPDATE registrations SET retain_until = ?" [300])
              (address-book-db-update-at! db (record 111 120) 111)
              (check (db.connection.query "SELECT retain_until FROM registrations" []) => [300])
              (check-exception (db.connection.exec! "UPDATE registrations SET issued_at = NULL" []) SQLError?)
              (check-exception (db.connection.exec! "UPDATE registrations SET expire = NULL" []) SQLError?)
              (check-exception (db.connection.exec! "UPDATE registrations SET retain_until = NULL" []) SQLError?)
              (address-book-db-cleanup-at! db 299)
              (check (db.connection.query "SELECT COUNT(*) FROM registrations" []) => [1])
              (address-book-db-cleanup-at! db 300)
              (check (db.connection.query "SELECT COUNT(*) FROM registration_addresses" []) => [0])
              (check (db.connection.query "SELECT COUNT(*) FROM registration_aliases" []) => [0]))
            (address-book-db-close db))))

      (test-case "periodic cleanup advances floor and cooperatively joins"
        (using (db (open-address-book-db ":memory:" limits cleanup-interval: 0.02) :- address-book-db)
          (unwind-protect
            (begin
              ;; Insert retained expired state directly so an earlier cleanup tick
              ;; cannot race supplied-time admission through an already advanced floor.
              (do-with-lock db.mutex
                (db.connection.exec! "INSERT INTO registrations VALUES (?, 0, 100, 190, 200)" [did])
                (db.connection.exec! "INSERT INTO registration_addresses VALUES (?, 0, 0, ?)"
                                     [did (encode-host-address (DNSAddress "host.example" 1234))]))
              (let (deadline (+ (current-time-seconds) 5))
                (let loop ()
                  (unless (do-with-lock db.mutex
                            (equal? (db.connection.query "SELECT COUNT(*) FROM registrations" []) [0]))
                    (when (>= (current-time-seconds) deadline) (error "cleanup deadline exceeded"))
                    (thread-sleep! 0.005)
                    (loop))))
              (check-exception (address-book-db-update-at! db (record) 110) ContractViolation?)
              (address-book-db-close db)
              (check (thread-join! db.cleanup 0 'waiting) => #!void))
            (address-book-db-close db))))

      (test-case "existing zero version, wrong version, non-database and invalid paths"
        (call-with-temporary-directory "addrbook-invalid-"
          (lambda (dir)
            (let (path (path-expand "book.db" dir))
              (using (sql (new-db (sqlite-open path)) :- DB)
                (unwind-protect (sql.exec! "CREATE TABLE sentinel (x)" []) (sql.close)))
              (check-exception (open-address-book-db path limits) CorruptAddressBook?)
              (using (sql (new-db (sqlite-open path)) :- DB)
                (unwind-protect
                  (begin
                    (check (sql.query "PRAGMA user_version" []) => [0])
                    (sql.exec! "PRAGMA user_version = 99" []))
                  (sql.close)))
              (check-exception (open-address-book-db path limits) CorruptAddressBook?)
              (let (bad (path-expand "not-sqlite" dir))
                (call-with-output-file bad (lambda (p) (display "not a database" p)))
                (check-exception (open-address-book-db bad limits) SQLError?)
                (check (call-with-input-file bad read-line) => "not a database")))))
        (for-each (lambda (path) (check-exception (open-address-book-db path limits) ContractViolation?))
                  ["" "file:book.db"])
        (for-each (lambda (interval)
                    (check-exception (open-address-book-db ":memory:" limits cleanup-interval: interval) ContractViolation?))
                  [0 -1 +inf.0 +nan.0]))

      (test-case "relative paths use Gerbil current-directory without initializing process-cwd files"
        ;; Keep both paths under a fresh owned directory without changing process cwd.
        (let (process-directory (##os-path-normalize-directory #f))
          (parameterize ((current-temporary-directory process-directory))
            (call-with-temporary-directory "addrbook-relative-"
              (lambda (dir)
                (let* ((relative (string-append (path-strip-directory dir) "/book.db"))
                       (sentinel (path-expand relative process-directory))
                       (working (path-expand "working" dir))
                       (target-dir (path-expand (path-strip-directory dir) working))
                       (target (path-expand relative working)))
                  (create-directory working)
                  (create-directory target-dir)
                  (using (raw (new-db (sqlite-open sentinel)) :- DB)
                    (unwind-protect
                      (begin
                        (raw.exec! "CREATE TABLE sentinel (value TEXT)" [])
                        (raw.exec! "INSERT INTO sentinel VALUES ('untouched')" []))
                      (raw.close)))
                  (parameterize ((current-directory working))
                    (check (##os-path-normalize-directory #f) => process-directory)
                    (check (file-exists? relative) => #f)
                    (using (db (open-address-book-db relative limits) :- address-book-db)
                      (unwind-protect (address-book-db-update-at! db (record) 110)
                                      (address-book-db-close db)))
                    (check (file-exists? target) => #t)
                    (using (db (open-address-book-db relative limits) :- address-book-db)
                      (unwind-protect (check (at db) => (snapshot [(record)]))
                                      (address-book-db-close db))))
                  (using (raw (new-db (sqlite-open sentinel)) :- DB)
                    (unwind-protect
                      (begin
                        (check (raw.query "PRAGMA user_version" []) => [0])
                        (check (raw.query "SELECT value FROM sentinel" []) => ["untouched"])
                        (check (raw.query "SELECT name FROM sqlite_master WHERE type = 'table'" [])
                               => ["sentinel"]))
                      (raw.close)))))))))

      (test-case "Unicode filename opens the actual file and preserves registrations on reopen"
        (call-with-temporary-directory "addrbook-unicode-"
          (lambda (dir)
            (let* ((path (path-expand "caf\x00e9;-\x4e66;.db" dir))
                   (registration (record 100 190 ["caf\x00e9;" "\x4e66;"]))
                   (db (open-address-book-db path limits)))
              (unwind-protect
                (begin
                  (address-book-db-update-at! db registration 110)
                  (address-book-db-close db)
                  (check (file-exists? path) => #t)
                  (set! db (open-address-book-db path limits))
                  (check (at db) => (snapshot [registration]))
                  (check (snapshot (address-book-db-name-at db "caf\x00e9;" 4 #t 110))
                         => (snapshot [registration])))
                (address-book-db-close db))))))

      (test-case "empty version-one stores require every table, column and named index"
        (for-each
         (lambda (sql)
           (call-with-temporary-directory "addrbook-schema-"
             (lambda (dir)
               (let* ((path (path-expand "book.db" dir)) (db (open-address-book-db path limits)))
                 (address-book-db-close db)
                 (using (raw (new-db (sqlite-open path)) :- DB)
                   (unwind-protect
                     (begin
                       (raw.exec! sql [])
                       (check (raw.query "PRAGMA user_version" []) => [1]))
                   (raw.close)))
                 (check-exception (address-book-db-close (open-address-book-db path limits))
                                  CorruptAddressBook?)))))
         ["DROP TABLE book_policy"
          "DROP TABLE registrations"
          "DROP TABLE registration_addresses"
          "DROP TABLE registration_aliases"
          "ALTER TABLE book_policy DROP COLUMN reclamation_floor"
          "ALTER TABLE registrations RENAME COLUMN expire TO missing_expire"
          "ALTER TABLE registration_addresses DROP COLUMN address"
          "ALTER TABLE registration_aliases RENAME COLUMN alias TO missing_alias"
          "DROP INDEX registration_alias_lookup"
          "DROP INDEX registration_retention"]))

      (test-case "initialization failure does not publish version or delete file"
        (call-with-temporary-directory "addrbook-init-"
          (lambda (dir)
            (let (path (path-expand "book.db" dir))
              (check (parameterize ((current-address-book-fault (fault 'before-commit #f)))
                       (capture (lambda () (open-address-book-db path limits)))) => ['error #f])
              (check (file-exists? path) => #t)
              (using (raw (new-db (sqlite-open path)) :- DB)
                (unwind-protect (check (raw.query "PRAGMA user_version" []) => [0]) (raw.close)))
              (check-exception (open-address-book-db path limits) CorruptAddressBook?)))))

      (test-case "public interface, close twice, closed operations and joined cleanup"
        (using (db (open-address-book-db ":memory:" limits) :- address-book-db)
          (unwind-protect
            (using (book db.this :- AddressBook)
              (check (AddressBookLimits-maximum-lifetime (book.limits)) => 100)
              (book.set-static-host-registration! did (record #f #f))
              (check (length (book.host-addresses did)) => 1)
              (check (length (book.name-hosts "old")) => 1)
              (check (thread-join! db.cleanup 0 'waiting) => 'waiting)
              (let (closer (spawn-thread (lambda () (book.close))))
                (check (thread-join! closer 5 'timeout) => #!void))
              (check (thread-join! db.cleanup 0 'waiting) => #!void)
              (book.close)
              (check-exception (book.limits) Closed?)
              (check-exception (book.host-addresses did) Closed?)
              (check-exception (book.name-hosts "old") Closed?)
              (check-exception (book.set-static-host-registration! did #f) Closed?)
              (check-exception (book.update-host-registration! (record)) Closed?))
            (address-book-db-close db))))

      (test-case "public facade constructor and actual-clock registration"
        (using (book (new-address-book ":memory:" limits) :- AddressBook)
          (unwind-protect
            (let* ((now (current-time-seconds))
                   (registration (record now (+ now 100))))
              (check (AddressBookLimits-maximum-lifetime (book.limits)) => 100)
              (check (snapshot [(book.update-host-registration! registration)])
                     => (snapshot [registration]))
              (check (snapshot (book.host-addresses did)) => (snapshot [registration]))
              (check (snapshot (book.name-hosts "shared" dynamic-only: #t))
                     => (snapshot [registration]))
              (book.close)
              (check-exception (book.host-addresses did) Closed?))
            (book.close))))))))
