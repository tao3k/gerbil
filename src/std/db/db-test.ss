;;; -*- Gerbil -*-
;;; Concurrent DB wrapper and PostgreSQL OID catalog snapshot tests
(import :std/test
        :std/error
        :std/interface
        :std/io/interface
        :std/iter
        :std/sync/atomic
        :std/sync/barrier
        ./interface
        ./db
        ./postgresql)
(export db-test)

(defstruct tracked-stmt
  ((open-count :- :t)
   (closed-box :- :t))
  final: #t)

(def (tracked-stmt-bind! (self : tracked-stmt) (args : :list)) => :void (void))
(def (tracked-stmt-clear! (self : tracked-stmt)) => :void (void))
(def (tracked-stmt-reset! (self : tracked-stmt)) => :void (void))
(def (tracked-stmt-exec! (self : tracked-stmt)) => :void (void))
(def (tracked-stmt-query (self : tracked-stmt)) => Query (error "unused"))
(def (tracked-stmt-close (self : tracked-stmt))
  (when (fx= 0 (atomic-fxbox-swap! self.closed-box 1))
    (atomic-fxbox-fetch-sub! self.open-count 1))
  (void))

(defstruct tracked-driver
  ((open-count :- :t)
   (driver-closed :- :t)
   (prepared-count :- :t))
  final: #t)

(def (tracked-driver-prepare (self : tracked-driver) (sql : :string))
  => Statement
  (atomic-fxbox-fetch-add! self.prepared-count 1)
  (atomic-fxbox-fetch-add! self.open-count 1)
  (Statement (tracked-stmt self.open-count (make-atomic-fxbox 0))))

(def (tracked-driver-close (self : tracked-driver))
  (atomic-fxbox-fetch-add! self.driver-closed 1)
  (void))

(implement
  (Closer
   (tracked-stmt (close __tracked-stmt-close))
   (tracked-driver (close __tracked-driver-close)))
  (Statement
   (tracked-stmt
    (bind! __tracked-stmt-bind!)
    (clear! __tracked-stmt-clear!)
    (reset! __tracked-stmt-reset!)
    (exec! __tracked-stmt-exec!)
    (query __tracked-stmt-query)))
  (Driver
   (tracked-driver
    (prepare __tracked-driver-prepare))))

(def db-test
  (test-suite "test suite for std/db/db and catalog snapshots"
    (test-case "concurrent prepare, lazy txn statement conservation, and close race"
      (for (round (in-range 12))
        (let* ((open-stmts (make-atomic-fxbox 0))
               (driver-closed (make-atomic-fxbox 0))
               (prepared-count (make-atomic-fxbox 0))
               (drv (tracked-driver open-stmts driver-closed prepared-count))
               (db (new-db (Driver drv)))
               (nthreads 12)
               (bar (make-barrier (fx1+ nthreads)))
               (workers
                (for/collect (tid (in-range nthreads))
                  (spawn
                    (lambda ()
                      (barrier-post! bar)
                      (barrier-wait! bar)
                      (if (fx= tid 0)
                        (begin
                          (thread-yield!)
                          (Closer-close db)
                          (Closer-close db))
                        (for (i (in-range 200))
                          (try
                           (case (fxmodulo (fx+ i tid) 4)
                             ((0) (DB-begin! db))
                             ((1) (DB-commit! db))
                             ((2) (DB-abort! db))
                             (else
                              (let ((st (Driver-prepare db "SELECT 1")))
                                (Closer-close st))))
                           (catch (contract-violation-error? _e)
                             (void)))))
                      'ok)))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) workers)
          ;; Driver is closed exactly once; zero prepared statements leaked across duplicate/close races.
          (check (atomic-fxbox-ref driver-closed) => 1)
          (check (atomic-fxbox-ref open-stmts) => 0)
          ;; Post-close fast-paths fail closed with ContractViolation.
          (check-exception (Driver-prepare db "SELECT 1") contract-violation-error?)
          (check-exception (DB-begin! db) contract-violation-error?)
          (check-exception (DB-commit! db) contract-violation-error?)
          (check-exception (DB-abort! db) contract-violation-error?))))

    (test-case "postgresql catalog uses value-hashed eqv raw-tables under concurrent reads and writes"
      (defcatalog (cat default-catalog))
      (let* ((snap0 (std/db/postgresql#%catalog-snapshot cat))
             (s0 (std/db/postgresql#%CatalogSnap-s snap0))
             (nthreads 12)
             (bar (make-barrier (fx1+ nthreads))))
        ;; Backing tables are raw eqv hash tables, not GC-rehashed eq tables.
        (check (eq? (##structure-type (interface-instance-object s0))
                    (##structure-type (interface-instance-object (make-hash-table-eqv))))
               => #t)
        (check (eq? (##structure-type (interface-instance-object s0))
                    (##structure-type (interface-instance-object (make-hash-table-eq))))
               => #f)
        ;; Supports large uint32 custom OIDs alongside built-in fixnum OIDs.
        (catalog-register! cat '(#x80000001 #xFFFFFFFF) number->string string->number)
        (check (std/db/postgresql#catalog-serializer cat 23) => number->string)
        (check (std/db/postgresql#catalog-serializer cat #x80000001) => number->string)
        (check (std/db/postgresql#catalog-deserializer cat #xFFFFFFFF) => string->number)
        ;; Earlier pinned snapshot stays immutable across catalog-register!.
        (check (hash-get s0 #x80000001) => #f)
        (let ((workers
               (for/collect (tid (in-range nthreads))
                 (spawn
                   (lambda ()
                     (barrier-post! bar)
                     (barrier-wait! bar)
                     (if (fx< tid 2)
                       (for (k (in-range 1 25))
                         (let ((oid (fx+ 50000 (fx* tid 100) k)))
                           (catalog-register! cat [oid] number->string string->number)))
                       (for (k (in-range 2000))
                         (check (std/db/postgresql#catalog-serializer cat 23) => number->string)
                         (check (std/db/postgresql#catalog-deserializer cat 16)
                                => std/db/postgresql#deserialize-boolean)))
                     'ok)))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (for-each (lambda (th) (check (thread-join! th 15.0) => 'ok)) workers))
        (check (std/db/postgresql#catalog-serializer cat 50024) => number->string)
        (check (std/db/postgresql#catalog-serializer cat 50124) => number->string)))))
