;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        :std/error
        :std/interface
        :std/io
        :std/log/interface
        :std/log/level
        :std/list/walist
        :std/time/precise
        :std/sync/channel
        (only-in :std/encoding/zlib compress-gz uncompress)
        (only-in ../logger/interface LogFile LogFileConfig)
        ./files)
(export files-test)

(def (write-bytes (path : :string)
                  (bytes : :u8vector))
  => :void
  (call-with-file-writer path (lambda ((writer : Writer)) (writer.write bytes)))
  (void))

(def files-test
  (test-suite "Logger file snapshots"
    (test-case "inventory selects this sink's regular files and reports compression"
      (call-with-temporary-directory "logger-files-"
        (lambda (dir)
          (write-bytes (path-expand "test.log" dir) #u8(1 2 3))
          (write-bytes (path-expand "test.log~1" dir) #u8(4 5))
          (write-bytes (path-expand "test.log~2.gz" dir) (compress-gz #u8(6 7)))
          (write-bytes (path-expand "unrelated" dir) #u8(8))
          (create-directory (path-expand "test.log~directory" dir))
          (create-symbolic-link "unrelated" (path-expand "test.log~link" dir))
          (using (files (LogFiles (new-logger-file-sink "test"
                                   (LogFileConfig directory: dir file: "test.log")
                                   (make-channel))) : LogFiles)
            (let (inventory (files.list-logs))
              (check (map (lambda ((file :- LogFile)) file.name) inventory)
                     => ["test.log" "test.log~1" "test.log~2.gz"])
              (using (active (car inventory) : LogFile)
                (check active.active => #t)
                (check active.size => 3)
                (check active.modified ? real?)
                (check active.compression => 'none))
              (using (archive (caddr inventory) : LogFile)
                (check archive.active => #f)
                (check archive.compression => 'gzip)))
            (for-each
             (lambda (name) (check-exception (files.open-log name) Error?))
             ["../unrelated" "/unrelated" "unrelated" "test.log~directory" "test.log~link"])
            (delete-file (path-expand "test.log~1" dir))
            (check-exception (files.open-log "test.log~1") no-such-file-or-directory-exception?)
            (check (length (files.list-logs)) => 2)))))

    (test-case "an opened active snapshot excludes appends and survives rotation and retention"
      (call-with-temporary-directory "logger-files-"
        (lambda (dir)
          (let ((path (path-expand "test.log" dir))
                (archive (path-expand "test.log~1" dir)))
            (write-bytes path #u8(1 2 3))
            (using ((files (LogFiles (new-logger-file-sink "test"
                                     (LogFileConfig directory: dir file: "test.log")
                                     (make-channel))) : LogFiles)
                    (source (files.open-log "test.log") : LogSource))
              (unwind-protect!
                (begin
                  (call-with-output-file [path: path append: #t]
                    (lambda (port) (write-u8 4 port)))
                  (rename-file path archive)
                  (delete-file archive)
                  (write-bytes path #u8(9))
                  (check source.size => 3)
                  (check source.compression => 'none)
                  (check (read-all-from-reader source.reader) => #u8(1 2 3)))
                (source.reader.close)))))))

    (test-case "a gzip snapshot retains the original archive bytes after unlink"
      (call-with-temporary-directory "logger-files-"
        (lambda (dir)
          (let ((bytes (compress-gz #u8(1 2 3 4 5)))
                (path (path-expand "test.log~1.gz" dir)))
            (write-bytes path bytes)
            (using ((files (LogFiles (new-logger-file-sink "test"
                                     (LogFileConfig directory: dir file: "test.log")
                                     (make-channel))) : LogFiles)
                    (source (files.open-log "test.log~1.gz") : LogSource))
              (unwind-protect!
                (begin
                  (delete-file path)
                  (check source.size => (u8vector-length bytes))
                  (check source.compression => 'gzip)
                  (check (read-all-from-reader source.reader) => bytes))
                (source.reader.close)))))))

    (test-case "unfinished compression output is neither listed nor opened"
      (call-with-temporary-directory "logger-files-"
        (lambda (dir)
          (let (path (path-expand "test.log~1.gz" dir))
            (write-bytes path #u8(31 139))
            (using ((sink (new-logger-file-sink "test"
                           (LogFileConfig directory: dir file: "test.log") (make-channel)) : LogSink)
                    (files (LogFiles sink) : LogFiles))
              ;; Simulate gzip paused after creating its output. This tests the
              ;; observable file API without adding a production scheduling hook.
              (slot-set! (interface-instance-object sink) 'pending path)
              (check (files.list-logs) => [])
              (check-exception (files.open-log "test.log~1.gz") IOError?)
              (write-bytes path (compress-gz #u8(1 2 3)))
              (slot-set! (interface-instance-object sink) 'pending #f)
              (check (length (files.list-logs)) => 1))))))

    (test-case "real rotation publishes a complete gzip archive through the wrapper"
      (call-with-temporary-directory "logger-files-"
        (lambda (dir)
          (using ((sink (new-logger-file-sink "test"
                         (LogFileConfig directory: dir file: "test.log" size: 0)
                         (make-channel)) : LogSink)
                  (files (LogFiles sink) : LogFiles))
            (sink.start!)
            (unwind-protect!
              (sink.log (Record (current-time-coarse) INFO "test" "archive content" (wanull)))
              (sink.stop!))
            (let (archives (filter (lambda ((file :- LogFile)) (not file.active)) (files.list-logs)))
              (check (length archives) => 1)
              (using ((archive (car archives) : LogFile)
                      (source (files.open-log archive.name) : LogSource))
                (unwind-protect!
                  (begin
                    (check archive.compression => 'gzip)
                    (check (string-contains (utf8->string (uncompress (read-all-from-reader source.reader)))
                                            "archive content") ? integer?))
                  (source.reader.close))))))))))
