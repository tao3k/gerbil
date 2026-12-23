;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Single-owner durable SQLite address book
(import :std/error
        (only-in :std/log deflogger log-errors)
        :std/interface
        (only-in :std/io/interface Closer)
        :std/db/interface
        :std/db/db
        :std/db/cache
        :std/db/schema
        :std/db/sqlite
        (only-in :std/db/sqlite-driver
                 SQLITE_OPEN_READONLY SQLITE_OPEN_READWRITE SQLITE_OPEN_CREATE)
        :std/iter
        :std/text/include
        ../util
        :std/time/time
        :std/net/address/types
        ./interface
        ./codec)
(export new-address-book
        RegistrationConflict
        RegistrationConflict?
        CorruptAddressBook
        CorruptAddressBook?
        address-book-db
        open-address-book-db
        address-book-db-close
        address-book-db-update-at!
        address-book-db-host-at
        address-book-db-name-at
        address-book-db-cleanup-at!
        address-book-db-static!
        current-address-book-fault)

(deferror-class RegistrationConflict () registration-conflict?)
(defraise/context (raise-registration-conflict where irritants ...)
  (RegistrationConflict "conflicting equal issuance" irritants: [irritants ...]))
(deferror-class CorruptAddressBook () corrupt-address-book?)
(defraise/context (raise-corrupt-book where irritants ...)
  (CorruptAddressBook "invalid address book storage" irritants: [irritants ...]))

(def book-schema         (include-text "db.sql"))
(def book-schema-version 1)
(def book-dynamic        0)
(def book-static         1)

(def sql-version          "PRAGMA user_version")
(def sql-init-version     "PRAGMA user_version = 1")
(def sql-enable-fk        "PRAGMA foreign_keys = ON")
(def sql-busy-timeout     "PRAGMA busy_timeout = 5000")
(def sql-fk               "PRAGMA foreign_keys")
(def sql-enable-wal       "PRAGMA journal_mode = WAL")
(def sql-enable-full      "PRAGMA synchronous = FULL")
(def sql-journal          "PRAGMA journal_mode")
(def sql-synchronous      "PRAGMA synchronous")
(def sql-schema-check
  (string-append
   "SELECT (SELECT COUNT(*) FROM sqlite_master WHERE type = 'table' AND name IN ('book_policy', 'registrations', 'registration_addresses', 'registration_aliases')) = 4"
   " AND (SELECT COUNT(*) FROM pragma_table_info('book_policy') WHERE name IN ('singleton', 'maximum_lifetime', 'reclamation_floor')) = 3"
   " AND (SELECT COUNT(*) FROM pragma_table_info('registrations') WHERE name IN ('host', 'kind', 'issued_at', 'expire', 'retain_until')) = 5"
   " AND (SELECT COUNT(*) FROM pragma_table_info('registration_addresses') WHERE name IN ('host', 'kind', 'position', 'address')) = 4"
   " AND (SELECT COUNT(*) FROM pragma_table_info('registration_aliases') WHERE name IN ('host', 'kind', 'alias')) = 3"
   " AND EXISTS (SELECT 1 FROM sqlite_master WHERE type = 'index' AND name = 'registration_alias_lookup' AND tbl_name = 'registration_aliases')"
   " AND EXISTS (SELECT 1 FROM sqlite_master WHERE type = 'index' AND name = 'registration_retention' AND tbl_name = 'registrations')"))
(def sql-policy           "SELECT maximum_lifetime, reclamation_floor FROM book_policy WHERE singleton = 1")
(def sql-init-policy      "INSERT INTO book_policy VALUES (1, ?, 0)")
(def sql-floor            "UPDATE book_policy SET reclamation_floor = MAX(reclamation_floor, ?) WHERE singleton = 1")
(def sql-reclaim          "DELETE FROM registrations WHERE kind = ? AND retain_until <= ?")
(def sql-registration-columns
  "SELECT r.host, r.kind, r.issued_at, r.expire, r.retain_until FROM registrations r")
(def sql-retained         (string-append sql-registration-columns " WHERE r.host = ? AND r.kind = ?"))
(def sql-host             (string-append sql-registration-columns " WHERE r.host = ? AND (r.kind = ? OR r.expire > ?) ORDER BY r.kind"))
(def sql-name
  (string-append sql-registration-columns
    " JOIN registration_aliases a ON r.host = a.host AND r.kind = a.kind"
    " WHERE a.alias = ? AND (? = 0 OR r.kind = ?) AND (r.kind = ? OR r.expire > ?)"
    " AND (? = 0 OR r.kind = ? OR NOT EXISTS"
    " (SELECT 1 FROM registrations d WHERE d.host = r.host AND d.kind = ? AND d.expire > ?))"
    " ORDER BY r.host, r.kind LIMIT ?"))
(def sql-addresses        "SELECT position, address FROM registration_addresses WHERE host = ? AND kind = ? ORDER BY position")
(def sql-aliases          "SELECT alias FROM registration_aliases WHERE host = ? AND kind = ? ORDER BY alias")
(def sql-parent           "INSERT INTO registrations VALUES (?, ?, ?, ?, ?) ON CONFLICT(host, kind) DO UPDATE SET issued_at = excluded.issued_at, expire = excluded.expire, retain_until = excluded.retain_until")
(def sql-delete           "DELETE FROM registrations WHERE host = ? AND kind = ?")
(def sql-delete-addresses "DELETE FROM registration_addresses WHERE host = ? AND kind = ?")
(def sql-delete-aliases   "DELETE FROM registration_aliases WHERE host = ? AND kind = ?")
(def sql-add-address      "INSERT INTO registration_addresses VALUES (?, ?, ?, ?)")
(def sql-add-alias        "INSERT INTO registration_aliases VALUES (?, ?, ?)")

;; Diagnostics are best effort: a failed logger must not replace a primary
;; failure or prevent the remaining ownership cleanup.
(deflogger log name: "/ensemble/addrbook")

(defrule (book-log-errors expr ...)
  (ignore-errors (log-errors log.error expr ...)))

;; Internal synchronous test seam. Production leaves this parameter false.
(def current-address-book-fault (make-parameter #f))
(def (book-fault (stage : :symbol)) => :void
  (cond ((current-address-book-fault) => (lambda (hook) (hook stage)))))

(defstruct address-book-db
  ((connection :- DB)
   (statements :- StatementCache)
   (policy :- AddressBookLimits)
   (mutex :- :mutex)
   (closed? :- :boolean)
   (cleanup :? :thread)
   (this :- AddressBook))
  final: #t transparent: #f)

(defrule (with-book self body ...)
  (using (db self :- address-book-db)
    (do-with-lock db.mutex
      (when db.closed?
        (raise-io-closed address-book-db "address book is closed"))
      body ...)))

;; Statements never escape the owner lock. Return-boundary cleanup preserves an
;; operation's primary exception, even #f, if releasing the statement also fails.
(def (book-statement (self   : address-book-db)
                     (sql    : :string)
                     (args   : List)
                     (query? : :boolean))
  => :t
  (using (stmt (statement-cache-get self.statements sql) :- Statement)
    (let ((failed? #f) (primary #f) (result #f))
      (with-catch
       (lambda (e) (set! failed? #t) (set! primary e))
       (lambda ()
         (stmt.bind! args)
         (set! result (if query? (for/collect (row (stmt.query)) row) (stmt.exec!)))))
      (with-catch
       (lambda (e)
          (book-log-errors (stmt.close))
          (if failed?
            (ignore-errors (log.error "unhandled exception" exception: (exception->string e)))
            (raise e)))
       (lambda () (statement-cache-put self.statements sql stmt)))
      (if failed? (raise primary) result))))

(def (book-exec! (self : address-book-db)
                 (sql  : :string)
                 (args : List))
  => :void
  (book-statement self sql args #f))

(def (book-query (self : address-book-db)
                 (sql  : :string)
                 (args : List))
  => List
  (book-statement self sql args #t))

;; Called under the mutex (or before publication). Joining belongs to close,
;; outside the mutex; retirement may be initiated by the cleanup worker itself.
(def (book-retire! (self : address-book-db)) => :void
  (unless self.closed?
    (set! self.closed? #t)
    (unwind-protect
      (begin
        (book-fault 'close-notify)
        (when self.cleanup (thread-send self.cleanup 'close)))
      (unwind-protect
        (statement-cache-close self.statements)
        (self.connection.close))))
  #!void)

;; A commit exception has an uncertain outcome, even if rollback succeeds.
;; A post-commit response failure never rolls back or replays the mutation.
(def {R} (book-transaction (self : address-book-db)
                           (body : (Fn () R)))
  => R
  (let (phase 'not-started)
    (with-catch
     (lambda (primary)
       (when (memq phase '(starting active committing))
         (let (retire? (not (eq? phase 'active)))
           (with-catch
            (lambda (secondary)
              (set! retire? #t)
              (ignore-errors
                (log.error "unhandled exception" exception: (exception->string secondary))))
            (lambda ()
              (book-fault 'rollback)
              (self.connection.abort!)))
           (when retire? (book-log-errors (book-retire! self)))))
       (raise primary))
     (lambda ()
       (book-fault 'before-begin)
       (set! phase 'starting)
       (self.connection.begin!)
       (set! phase 'active)
       (let (result (body))
         (book-fault 'before-commit)
         (set! phase 'committing)
         (book-fault 'commit)
         (self.connection.commit!)
         (book-fault 'commit-done)
         (set! phase 'committed)
         (book-fault 'after-commit)
         result)))))

(def (book-time? (value : :t)) => :boolean
  (and (exact-integer? value) (<= 0 value #x7fffffffffffffff)))

;; Policy is read from storage, not an independently published floor mirror.
(def (book-floor (self : address-book-db)) => :integer
  (let (rows (book-query self sql-policy []))
    (unless (and (pair? rows)
                 (null? (cdr rows))
                 (equal? (vector-ref (car rows) 0)
                         self.policy.maximum-lifetime))
      (raise-corrupt-book book-floor rows))
    (: (vector-ref (car rows) 1) :integer)))

;; Rows originate exclusively from validated interface mutations.
(def (book-decode (self : address-book-db)
                  (row  : :vector))
  => HostRegistration
  (let* ((host (vector-ref row 0))
         (kind (vector-ref row 1))
         (issued (vector-ref row 2))
         (expire (vector-ref row 3)))
    (let ((addresses (book-query self sql-addresses [host kind]))
          (alias-rows (book-query self sql-aliases [host kind])))
      (HostRegistration
       host: host
       addresses: (map (lambda ((entry :- :vector))
                         (decode-host-address (vector-ref entry 1) self.policy))
                       addresses)
       aliases: alias-rows
       issued-at: issued
       expire: expire))))

;; Replace parent and children in separate stages within the caller's transaction.
(def (book-replace! (self   :  address-book-db)
                    (record :  HostRegistration)
                    (kind   :  :fixnum)
                    (retain :? :integer))
  => :void
  (book-exec! self sql-parent [record.host kind record.issued-at record.expire retain])
  (book-fault 'parent)
  (book-exec! self sql-delete-addresses [record.host kind])
  (book-fault 'address-delete)
  (book-exec! self sql-delete-aliases [record.host kind])
  (book-fault 'alias-delete)
  (let (position 0)
    (for-each
     (lambda ((address :- Address))
       (book-exec! self sql-add-address
                   [record.host kind position (encode-host-address address self.policy)])
       (set! position (fx+ position 1))
       (book-fault 'address-insert))
     record.addresses))
  (for-each
   (lambda ((alias :- :string))
     (book-exec! self sql-add-alias [record.host kind alias])
     (book-fault 'alias-insert))
   record.aliases))

(def (address-book-db-update-at! (self         : address-book-db)
                                 (registration : HostRegistration)
                                 (wall-now     : :integer))
  => HostRegistration
  (with-book self
    (using ((normalized
             (normalize-host-registration/normalized-limits registration self.policy)
             :- HostRegistration)
            (incoming
             (admit-normalized-dynamic-host-registration
              normalized self.policy wall-now (max wall-now (book-floor self)))
             :- HostRegistration))
      (book-transaction self
        (lambda ()
          (let (rows (book-query self sql-retained [incoming.host book-dynamic]))
            (using (retained (and (pair? rows) (book-decode self (car rows))) :? HostRegistration)
              (cond
               ((and retained (< incoming.issued-at retained.issued-at)) retained)
               ((and retained (= incoming.issued-at retained.issued-at))
                 (unless (normalized-host-registration-semantic=?
                          incoming retained self.policy)
                  (raise-registration-conflict address-book-db-update-at!
                                               incoming.host incoming.issued-at))
                retained)
               (else
                (book-replace! self incoming book-dynamic
                  (max (+ incoming.issued-at self.policy.maximum-lifetime)
                       (if (pair? rows) (vector-ref (car rows) 4) 0)))
                (book-decode self (car (book-query self sql-retained [incoming.host book-dynamic]))))))))))))

(def (address-book-db-static! (self         :  address-book-db)
                              (host         :  :string)
                              (registration :? HostRegistration))
  => :void
  (with-book self
    (let (host (normalize-host-did host self.policy))
      (using (record
              (and registration
                   (normalize-host-registration/normalized-limits
                    registration self.policy))
              :? HostRegistration)
        (when record
          (unless (and (string=? record.host host) (not record.issued-at))
            (raise-bad-argument address-book-db-static! "matching static registration" host)))
        (book-transaction self
          (lambda ()
            (if (and record (pair? record.addresses))
              (book-replace! self record book-static #f)
              (book-exec! self sql-delete [host book-static]))))))))

(def (address-book-db-host-at (self     : address-book-db)
                              (host     : :string)
                              (wall-now : :integer))
  => List
  (with-book self
    (map (lambda ((row :- :vector)) (book-decode self row))
         (book-query self sql-host [(normalize-host-did host self.policy) book-static
                                    (max wall-now (book-floor self))]))))

(def (address-book-db-name-at (self          :  address-book-db)
                              (alias         :  :string)
                              (limit         :? :fixnum)
                              (dynamic-only? :  :boolean)
                              (wall-now      :  :integer)
                              effective: (effective? : :boolean := #f))
  => List
  (with-book self
    (let (limit (or limit self.policy.default-name-limit))
      (check-host-text! alias self.policy.maximum-alias-bytes address-book-db-name-at
                        "bounded alias")
      (unless (fx<= 1 limit self.policy.maximum-name-limit)
        (raise-bad-argument address-book-db-name-at "bounded result limit" limit))
      ;; Shadow against the registration, not its alias rows: a newer dynamic
      ;; snapshot may deliberately omit an alias still present in static config.
      (let (now (max wall-now (book-floor self)))
        (map (lambda ((row :- :vector)) (book-decode self row))
             (book-query self sql-name
                         [alias (if dynamic-only? 1 0) book-dynamic book-static now
                                (if effective? 1 0) book-dynamic book-dynamic now limit]))))))

;; Floor publication and deletion have one commit point. A rollback leaves both.
(def (address-book-db-cleanup-at! (self   : address-book-db)
                                  (cutoff : :integer))
  => :void
  (with-book self
    (unless (book-time? cutoff)
      (raise-bad-argument address-book-db-cleanup-at! "signed-64 cutoff" cutoff))
    (book-transaction self
      (lambda ()
        (book-floor self)
        (book-exec! self sql-floor [cutoff])
        (book-fault 'floor)
        (book-exec! self sql-reclaim [book-dynamic cutoff])
        (book-fault 'reclaim)))))

(def (address-book-db-cleanup-thread (self     : address-book-db)
                                    (interval : :real))
  => :void
  (let loop ()
    (unless (eq? (thread-receive interval #f) 'close)
      (unless (do-with-lock self.mutex self.closed?)
        (book-log-errors (address-book-db-cleanup-at! self (current-time-seconds)))
        (loop)))))

(def (address-book-db-close (self : address-book-db)) => :void
  (unwind-protect
    (do-with-lock self.mutex (book-retire! self))
    (when self.cleanup (thread-join! self.cleanup)))
  #!void)

;; Opening never reinitializes an existing file or removes caller files. Persisted
;; registration content is trusted because mutations occur through this interface.
;; A read-only book, such as another's profile book that a client consults, opens an
;; existing file with SQLITE_OPEN_READONLY and checks its schema; it initializes
;; nothing, leaves the journal mode as it is, and has no cleanup worker. Lookups
;; already skip expired registrations, so maintenance stays with the book's owner.
(def (open-address-book-db (path   : :string)
                           (limits : AddressBookLimits := (AddressBookLimits))
                           cleanup-interval: (interval : :real := 60)
                           read-only: (read-only? : :boolean := #f))
  => address-book-db
  (unless (and (fx> (string-length path) 0)
               (not (string-prefix? "file:" path))
               (> interval 0) (< interval +inf.0))
    (raise-bad-argument open-address-book-db "plain nonempty path and finite positive cleanup interval" path interval))
  (let* ((policy (normalize-address-book-limits limits))
         (memory? (string=? path ":memory:"))
         (path (if memory? path (path-expand path)))
         (exists? (and (not memory?) (file-exists? path))))
    (when (and read-only? (not exists?))
      (raise-bad-argument open-address-book-db "existing address book file to read" path))
    (using (connection (new-db (sqlite-open path (if read-only?
                                                   SQLITE_OPEN_READONLY
                                                   (fxior SQLITE_OPEN_READWRITE SQLITE_OPEN_CREATE))))
                       :- DB)
      (let (self #f)
        (with-catch
         (lambda (e)
           (if self
             (book-log-errors (address-book-db-close self))
             (book-log-errors (connection.close)))
           (raise e))
         (lambda ()
           (connection.exec! sql-enable-fk [])
           (connection.exec! sql-busy-timeout [])
           (unless (equal? (connection.query sql-fk []) [1])
             (raise-corrupt-book open-address-book-db "foreign keys unavailable"))
           (when exists?
             (unless (equal? (connection.query sql-version []) [book-schema-version])
               (raise-corrupt-book open-address-book-db "unsupported schema version")))
           (unless (or memory? read-only?)
             (unless (equal? (connection.query sql-enable-wal []) ["wal"])
               (raise-corrupt-book open-address-book-db "WAL unavailable"))
             (connection.exec! sql-enable-full [])
             (unless (and (equal? (connection.query sql-journal []) ["wal"])
                          (equal? (connection.query sql-synchronous []) [2]))
               (raise-corrupt-book open-address-book-db "WAL/FULL unavailable")))
           (set! self (address-book-db connection (StatementCache connection) policy
                                      (make-mutex 'address-book) #f #f #f))
           (using (self :- address-book-db)
             (unless exists?
               (book-transaction self
                 (lambda ()
                   (exec-schema! connection book-schema)
                   (book-exec! self sql-init-policy [self.policy.maximum-lifetime])
                   (book-exec! self sql-init-version []))))
             ;; Check required objects/columns even when there are no records.
             ;; Metadata misses are corruption; operational query failures escape.
              (unless (equal? (connection.query sql-schema-check []) [1])
                (raise-corrupt-book open-address-book-db "incomplete schema"))
              (book-floor self)
              (set! self.this (AddressBook self))
             (unless read-only?
               (set! self.cleanup
                 (spawn-thread (lambda () (address-book-db-cleanup-thread self interval)))))
           self)))))))

(def (new-address-book (path   : :string)
                       (limits : AddressBookLimits := (AddressBookLimits))
                       cleanup-interval: (interval : :real := 60)
                       read-only: (read-only? : :boolean := #f))
  => AddressBook
  (using (self (open-address-book-db path limits cleanup-interval: interval read-only: read-only?)
               :- address-book-db)
    self.this))

(def (address-book-db-limits (self : address-book-db)) => AddressBookLimits
  (with-book self self.policy))

(def (address-book-db-host (self : address-book-db)
                           (host : :string)) => List
  (address-book-db-host-at self host (current-time-seconds)))

(def (address-book-db-name (self  : address-book-db)
                           (alias : :string)
                           limit: (limit :? :fixnum := #f)
                           dynamic-only: (dynamic-only? : :boolean := #f)
                           effective: (effective? : :boolean := #f))
  => List
  (address-book-db-name-at self alias limit dynamic-only? (current-time-seconds)
                          effective: effective?))

(def (address-book-db-update! (self   : address-book-db)
                              (record : HostRegistration)) => HostRegistration
  (address-book-db-update-at! self record (current-time-seconds)))

(implement
 (Closer
  (address-book-db
   (close __address-book-db-close)))
 (AddressBook
  (address-book-db
   (limits __address-book-db-limits)
   (host-addresses __address-book-db-host)
   (name-hosts __address-book-db-name)
   (update-host-registration! __address-book-db-update!)
   (set-static-host-registration! __address-book-db-static!))))
