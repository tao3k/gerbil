;;; -*- Gerbil -*-
(import :std/io
        :std/io/tempfile
        :std/list/walist
        :std/test
        :std/time/precise
        ./interface
        ./level
        ./rotate)
(export rotate-test)

(def rotate-test
  (test-suite "rotating log backlog"
    (test-case "restart reconstructs the backlog and rotation evicts the oldest file"
      (call-with-temporary-directory "gerbil-log-rotate-"
        (lambda (dir)
          (let* ((old (path-expand "app.log~previous" dir))
                 (unrelated (path-expand "other.log~previous" dir))
                 (record (Record (current-time-coarse) INFO "test" "x" (wanull)))
                 (sink (new-log-rotate-sink
                        (LogRotateOpt
                         dir: dir file: "app.log" size: 0 backlog: 1
                         write: (lambda (writer _) (BufferedWriter-write-u8 writer 120))
                         compress: (lambda (path)
                                     (let (archive (string-append path ".saved"))
                                       (rename-file path archive)
                                       archive))))))
            (for-each (lambda (file)
                        (call-with-output-file file (cut display "old" <>)))
                      [old unrelated])
            (LogSink-start! sink)
            (LogSink-stop! sink)
            (LogSink-start! sink)
            (try (Logger-log sink record)
                 (finally (LogSink-stop! sink)))
            (check (file-exists? old) => #f)
            (check (file-exists? unrelated) => #t)
            (let (archives (filter (cut string-suffix? ".saved" <>) (directory-files dir)))
              (check (length archives) => 1)
              (check (call-with-input-file (path-expand (car archives) dir) read-char)
                     => #\x))))))))
