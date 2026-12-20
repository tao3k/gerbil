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
           ./sqlite)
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
           (stmt.close)))))))
