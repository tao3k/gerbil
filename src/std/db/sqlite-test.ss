;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; :std/db/sqlite unit-test
(import :std/build-config)
(cond-expand
  (config-have-sqlite
   (import :std/test
           :std/iter
           :std/io/tempfile
           ./interface
           ./db
           ./sqlite
           (only-in ./sqlite-driver
                    make_sqlite3_ptr_ptr sqlite3_open sqlite3_ptr sqlite3_close
                    make_sqlite3_stmt_ptr_ptr sqlite3_prepare sqlite3_stmt_ptr sqlite3_finalize
                    sqlite3_step sqlite3_column_blob SQLITE_ROW
                    SQLITE_OPEN_READWRITE SQLITE_OPEN_CREATE SQLITE_OPEN_URI SQLITE_OPEN_READONLY))
   (export sqlite-test test-setup! test-cleanup!)

   (def (collect q)
     (for/collect (x q) x))

;; the first column of the one row of sql, read by the driver into bytes
   (def (driver-column-blob sql bytes)
     (let (dbs (make_sqlite3_ptr_ptr))
       (sqlite3_open dbs ":memory:" (fxior SQLITE_OPEN_READWRITE SQLITE_OPEN_CREATE))
       (let* ((handle (sqlite3_ptr dbs))
              (stmts (make_sqlite3_stmt_ptr_ptr)))
         (sqlite3_prepare stmts handle sql 0)
         (let (stmt (sqlite3_stmt_ptr stmts))
           (sqlite3_step stmt)
           (sqlite3_column_blob stmt 0 bytes)
           (sqlite3_finalize stmt)
           (sqlite3_close handle)
           bytes))))

   (def db #f)
   (def (test-setup!)
     (set! db (new-db (sqlite-open ":memory:"))))
   (def (test-cleanup!)
     (DB-close db))

   (def sqlite-test
     (test-suite ":std/db/sqlite"
       (test-case "UTF-8 filenames survive close and reopen"
         (call-with-temporary-directory "sqlite-utf8-"
           (lambda (dir)
             (let (path (path-expand
                         (string-append "book-" (string #\x00e9 #\x4e66) ".db") dir))
               (using (database (new-db (sqlite-open path)) : DB)
                 (unwind-protect
                   (database.exec! "PRAGMA user_version = 17" [])
                   (database.close)))
               (check (file-exists? path) => #t)
               (using (database (new-db (sqlite-open path)) : DB)
                 (unwind-protect
                   (check (database.query "PRAGMA user_version" []) => [17])
                   (database.close)))))))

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

       (test-case "binding native errors are reported"
         (using (stmt (DB-prepare db "SELECT ?") : Statement)
           (unwind-protect
             (for-each
              (lambda ((value : :t))
                (stmt.bind! [value])
                (using (query (stmt.query) : Query)
                  (unwind-protect
                    (begin
                      (query.fetch!)
                      ;; SQLite rejects rebinding while a row is active.
                      (check-exception (stmt.bind! [value]) SQLError?))
                    (query.close))))
              [#f 1 4294967296 1.5 "text" #u8(1 2)])
             (stmt.close))))

       (test-case "blobs, including empty and NULL ones"
         (using (stmt (DB-prepare db "SELECT x'0102', x'', CAST(NULL AS BLOB)") : Statement)
           (check (collect (stmt.query)) => [#(#u8(1 2) #u8() #f)])
           (stmt.close)))

       (test-case "a failed open raises SQLite's message, with the file and code"
         ;; the message is the handle's, not the generic "SQL logic error" of the code
         (def (failure file flags)
           (with-catch (lambda (e) [(sql-error? e) (error-message e) (error-irritants e)])
                       (lambda () (sqlite-open file flags) 'opened)))
         (check (failure "file:bogus.db?mode=bogus"
                         (fxior SQLITE_OPEN_READWRITE SQLITE_OPEN_CREATE SQLITE_OPEN_URI))
                => [#t "no such access mode: bogus" ["file:bogus.db?mode=bogus" 1]])
         (check (car (failure "/nonexistent-directory/x.db" SQLITE_OPEN_READONLY)) => #t))

       (test-case "the driver copies at most the blob into the buffer"
         ;; shorter: the first bytes; longer: the blob, with the rest of the buffer unchanged
         (check (driver-column-blob "SELECT x'010203'" (make-u8vector 2 0)) => #u8(1 2))
         (check (driver-column-blob "SELECT x'010203'" (make-u8vector 5 9)) => #u8(1 2 3 9 9))
         (check (driver-column-blob "SELECT x''" (make-u8vector 2 9)) => #u8(9 9))
         (check (driver-column-blob "SELECT CAST(NULL AS BLOB)" (make-u8vector 2 9)) => #u8(9 9))
         (check-exception (driver-column-blob "SELECT x'01'" (vector 0)) true))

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

       (test-case "empty SQL is rejected and concurrent FULLMUTEX queries succeed"
         (check-exception (DB-prepare db "   -- comment only") Error?)
         (using (shared (new-db (sqlite-open ":memory:")) : DB)
           (unwind-protect
             (begin
               (shared.exec! "CREATE TABLE Items (k INTEGER PRIMARY KEY, v INTEGER)" [])
               (for (i (in-range 32))
                 (shared.exec! "INSERT INTO Items (k, v) VALUES (?, ?)" [i (fx* i i)]))
               (let (threads
                     (for/collect (t (in-range 8))
                       (spawn
                        (lambda ()
                          (for (r (in-range 40))
                            (let* ((k (fxmodulo (fx+ t r) 32))
                                   (rows (shared.query "SELECT v FROM Items WHERE k = ?" [k])))
                              (unless (equal? rows [(fx* k k)])
                                (error "sqlite concurrent mismatch" k rows))))
                          'ok))))
                 (for (th threads)
                   (check (thread-join! th) => 'ok))))
             (shared.close))))))))
