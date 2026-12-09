;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; :std/db/sqlite unit-test
(import :std/build-config)
(cond-expand
  (config-have-sqlite
   (import :std/test
           :std/iter
           :std/io/interface
           :std/error
           :std/sync/barrier
           ./interface
           ./db
           ./sqlite
           ./sqlite-driver)
   (export sqlite-test test-setup! test-cleanup!)

   (def (collect q)
     (for/collect (x q) x))

   (def db #f)
   (def (test-setup!)
     (set! db (new-db (sqlite-open ":memory:"))))
   (def (test-cleanup!)
     (DB-close db))

   (def sqlite-test
     (test-suite ":std/db/sqlite"
       (test-case "prepare table"
         (using (stmt (DB-prepare db "CREATE TABLE Users (FirstName VARCHAR, LastName VARCHAR, Secret VARCHAR)")
                      : Statement)
           (check (stmt.exec!) => #!void)
           (stmt.close))

         (using (stmt (DB-prepare db "INSERT INTO Users (FirstName, LastName, Secret) VALUES (?, ?, ?)")
                      : Statement)
           (stmt.bind! '("John" "Smith" "very secret"))
           (check (stmt.exec!) => #!void)
           (stmt.bind! '("Marc" "Smith" "oh so secret"))
           (check (stmt.exec!) => #!void)
           (stmt.close)))

       (test-case "read and modify table"
         (using (stmt (DB-prepare db "SELECT * FROM Users")
                      : Statement)
           (check (collect (stmt.query))
                  => '(#("John" "Smith" "very secret")
                       #("Marc" "Smith" "oh so secret")))
           (stmt.close))

         (using (stmt (DB-prepare db "SELECT * FROM Users WHERE FirstName = ?")
                      : Statement)
           (stmt.bind! '("John"))
           (check (collect (stmt.query))
                  => '(#("John" "Smith" "very secret")))
           (stmt.close))

         (using (stmt (DB-prepare db "DELETE FROM Users WHERE FirstName = ?")
                      : Statement)
           (stmt.bind! '("Marc"))
           (check (stmt.exec!) => #!void)
           (stmt.close))

         (using (stmt (DB-prepare db "SELECT * FROM Users")
                      : Statement)
           (check (collect (stmt.query))
                  => '(#("John" "Smith" "very secret")))
           (stmt.close)))

       (test-case "SMP concurrent prepare/query/bind vs close storm (zero double-free/UAF)"
         (let* ((vm-cores (##current-vm-processor-count))
                (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                               (let ((v (and s (string->number s))))
                                 (if (and (fixnum? v) (fx> v 0)) v 0))))
                (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
                (nworkers (fx* 2 cores)))
           ;; A. Concurrent statement bind/exec/query/reset vs concurrent statement-close
           (let loop ((round 0))
             (when (fx< round 8)
               (let* ((d (new-db (sqlite-open ":memory:")))
                      (init-stmt (DB-prepare d "CREATE TABLE T (k INTEGER, v TEXT)")))
                 (unwind-protect
                   (begin
                     (Statement-exec! init-stmt)
                     (Statement-close init-stmt)
                     (let* ((ins (DB-prepare d "INSERT INTO T VALUES (1, 'ok')"))
                            (sel (DB-prepare d "SELECT k, v FROM T"))
                            (bar (make-barrier (fx+ nworkers 1)))
                            (workers
                             (let mk ((i 0) (acc []))
                               (if (fx< i nworkers)
                                 (mk (fx+ i 1)
                                     (cons
                                      (spawn/name `(smp-sqlite-stmt ,round ,i)
                                        (lambda ()
                                          (barrier-post! bar)
                                          (barrier-wait! bar)
                                          (with-catch
                                           (lambda (e)
                                             (unless (or (ContractViolation? e) (SQLError? e))
                                               (raise e)))
                                           (lambda ()
                                             (case (fxmodulo i 4)
                                               ((0) (Statement-exec! ins))
                                               ((1)
                                                (let ((q (Statement-query sel)))
                                                  (ignore-errors (Query-fetch! q))
                                                  (Query-close q)))
                                               ((2) (Statement-close sel))
                                               (else (Statement-close ins)))))
                                          'ok))
                                      acc))
                                 acc))))
                       (barrier-post! bar)
                       (barrier-wait! bar)
                       (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                       (Statement-close ins)
                       (Statement-close sel)))
                   (DB-close d)))
               (loop (fx+ round 1))))
           ;; B. Concurrent DB-prepare vs DB-close storm
           (let loop ((round 0))
             (when (fx< round 8)
               (let* ((d (new-db (sqlite-open ":memory:")))
                      (bar (make-barrier (fx+ nworkers 1)))
                      (workers
                       (let mk ((i 0) (acc []))
                         (if (fx< i nworkers)
                           (mk (fx+ i 1)
                               (cons
                                (spawn/name `(smp-sqlite-db ,round ,i)
                                  (lambda ()
                                    (barrier-post! bar)
                                    (barrier-wait! bar)
                                    (with-catch
                                     (lambda (e)
                                       (unless (or (ContractViolation? e) (SQLError? e))
                                         (raise e)))
                                     (lambda ()
                                       (case (fxmodulo i 5)
                                         ((0) (DB-close d))
                                         ((1)
                                          (let ((s (DB-prepare d "SELECT 1")))
                                            (Statement-close s)))
                                         ((2) (DB-query d "SELECT 1" []))
                                         ((3) (DB-exec! d "SELECT 1" []))
                                         (else
                                          (ignore-errors (DB-begin! d))
                                          (ignore-errors (DB-abort! d))))))
                                    'ok))
                                acc))
                           acc))))
                 (barrier-post! bar)
                 (barrier-wait! bar)
                 (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                 (DB-close d))
               (loop (fx+ round 1))))))

         (test-case "empty and non-empty BLOB round-trip safety"
           (let ((d (new-db (sqlite-open ":memory:"))))
             (unwind-protect
               (begin
                 (DB-exec! d "CREATE TABLE blobs (id INTEGER, data BLOB)" [])
                 (DB-exec! d "INSERT INTO blobs VALUES (1, ?)" [#u8()])
                 (DB-exec! d "INSERT INTO blobs VALUES (2, ?)" [#u8(1 2 3 4)])
                 (check (DB-query d "SELECT data FROM blobs WHERE id = 1" []) => '(#u8()))
                 (check (DB-query d "SELECT data FROM blobs WHERE id = 2" []) => '(#u8(1 2 3 4))))
               (DB-close d))))

         (test-case "empty SQL rejection, exec error reset recovery, and FFI NULL/type guards"
           (let ((d (new-db (sqlite-open ":memory:"))))
             (unwind-protect
               (begin
                 (check-exception (DB-prepare d "") ContractViolation?)
                 (check-exception (DB-prepare d "  -- comment only") ContractViolation?)
                 (DB-exec! d "CREATE TABLE uniq (id INTEGER PRIMARY KEY)" [])
                 (using (stmt (DB-prepare d "INSERT INTO uniq VALUES (?)") : Statement)
                   (unwind-protect
                     (begin
                       (stmt.bind! [1])
                       (stmt.exec!)
                       ;; Duplicate primary key fails step, but must reset statement for reuse.
                       (stmt.bind! [1])
                       (check-exception (stmt.exec!) SQLError?)
                       (stmt.bind! [2])
                       (check (stmt.exec!) => #!void)
                       (check (DB-query d "SELECT id FROM uniq ORDER BY id" []) => '(1 2)))
                     (stmt.close))))
               (DB-close d)))
           ;; Exported low-level C-FFI guards against NULL pointers and non-u8vector arguments
           (check (sqlite3_open #f ":memory:" SQLITE_OPEN_READWRITE) => SQLITE_MISUSE)
           (check (sqlite3_prepare #f #f "SELECT 1" 0) => SQLITE_MISUSE)
           (check (sqlite3_bind_blob #f 1 "not-u8vector") => SQLITE_MISUSE)
           (check (sqlite3_bind_text #f 1 #f) => SQLITE_MISUSE)
           (check (sqlite3_ptr #f) => #f)
           (check (sqlite3_stmt_ptr #f) => #f)
           (check (sqlite3_column_blob #f 0 "not-u8vector") => #!void)
           ;; M21: query-iterator Closer-close and concurrent SMP next! safety
           (let ((d (new-db (sqlite-open ":memory:"))))
             (unwind-protect
               (begin
                 (DB-exec! d "CREATE TABLE qi (n INTEGER)" [])
                 (for (i (in-range 100))
                   (DB-exec! d "INSERT INTO qi VALUES (?)" [i]))
                 (using (stmt (DB-prepare d "SELECT n FROM qi ORDER BY n") : Statement)
                   (unwind-protect
                     (let* ((q (stmt.query))
                            (it (iter q))
                            (seen (make-vector 100 0))
                            (mx (make-mutex 'qi-seen))
                            (workers
                             (for/collect (_ (in-range 4))
                               (spawn (lambda ()
                                        (let loop ()
                                          (let ((v (Iterator-next! it)))
                                            (unless (eof-object? v)
                                              (do-with-lock mx
                                                (vector-set! seen v (fx+ 1 (vector-ref seen v))))
                                              (loop)))))))))
                       (for-each (lambda (t) (thread-join! t 5.0)) workers)
                       (Closer-close it)
                       ;; Idempotent close and post-close EOF
                       (Closer-close it)
                       (check (Iterator-next! it) => #!eof)
                       (let ((sum (let lp ((i 0) (s 0))
                                    (if (fx< i 100) (lp (fx+ i 1) (fx+ s (vector-ref seen i))) s))))
                         (check sum => 100)))
                     (stmt.close))))
               (DB-close d)))

          (test-case "M25: embedded NUL bytes round-trip in SQLite TEXT columns"
            (let ((d (new-db (sqlite-open ":memory:")))
                  (txt (string #\a #\nul #\b #\λ #\nul #\c)))
              (unwind-protect
                (begin
                  (DB-exec! d "CREATE TABLE nul_txt (id INTEGER, s TEXT)" [])
                  (DB-exec! d "INSERT INTO nul_txt VALUES (1, ?)" [txt])
                  (DB-exec! d "INSERT INTO nul_txt VALUES (2, ?)" [""])
                  (check (DB-query d "SELECT s FROM nul_txt WHERE id = 1" []) => [txt])
                  (check (DB-query d "SELECT s FROM nul_txt WHERE id = 2" []) => [""]))
                (DB-close d)))))
       (test-case "M27: reject trailing SQL statements on prepare"
         (let ((d (new-db (sqlite-open ":memory:"))))
           (unwind-protect
             (begin
               (check (DB-query d "SELECT 1; -- trailing comment" []) => [1])
               (check-exception (DB-exec! d "SELECT 1; SELECT 2" []) true))
             (DB-close d))))))))
