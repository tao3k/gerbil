;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Search snapshots, pagination, and actor-owned cursor lifetimes
(import :std/test
        :std/error
        :std/interface
        :std/actor
        :std/io
        :std/format
        :std/serde/marshal
        :std/serde/unmarshal
        :std/sync/channel
        (only-in :std/ensemble/ucan/interface Token DELEGATE)
        (only-in :std/encoding/zlib compress-gz)
        ../logger
        ./files
        ./search
        ./proto)
(export search-test)

(def (test-files (directory : :string))
  => LogFiles
  (LogFiles (new-logger-file-sink "search-test"
              (LogFileConfig directory: directory file: "test.log") (make-channel))))

(def (test-cursor (ttl : :real := 60))
  => LogSearchCursor
  (LogSearchCursor peer: (Handle "test" "search")
                   token: (Token type: DELEGATE issuer: "test" audience: "test"
                                 protocol: "/interaction/test"
                                 expire: (exact (ceiling (+ (##current-time-point) ttl))))))

(def (match-values (matches : :list))
  => :list
  (map (lambda ((match : LogMatch)) [match.name match.line match.text]) matches))

(def (remaining-matches (search : log-search))
  => :list
  (using (page (log-search-next! search) : LogSearchPage)
    (append page.matches (if page.cursor (remaining-matches search) []))))

(def search-test
  (test-suite "Logger regular-expression search"
    (test-case "search configuration, cursors, results and requests are readable"
      (using (config (read-object-from-string
                     (format "%s" (LoggerConfig search: (LogSearchConfig ttl: 1 page-matches: 2))))
              : LoggerConfig)
        (check config.search.ttl => 1)
        (check config.search.page-matches => 2))
      (using (page (unmarshal (marshal
                              (LogSearchPage
                               matches: [(LogMatch name: "test.log" line: 2 text: "error")]
                               cursor: (test-cursor)))) : LogSearchPage)
        (check (match-values page.matches) => [["test.log" 2 "error"]])
        (check page.cursor.token.protocol => "/interaction/test"))
      (check (unmarshal (marshal (!SearchLogs pattern: "ERROR|WARN" sink: sink:/system/log/rotate)))
             ? !SearchLogs?)
      (check (unmarshal (marshal (!SearchNext))) ? !SearchNext?)
      (check (read-object-from-string (format "%s" (!SearchClose))) ? !SearchClose?)
      (check-exception (LogSearchConfig ttl: 0) ContractViolation?)
      (check-exception (LogSearchConfig ttl: .5) ContractViolation?)
      (check-exception (LogSearchConfig ttl: (expt 2 100)) ContractViolation?)
      (check-exception (LoggerConfig download-ttl: (expt 2 100)) ContractViolation?)
      (check-exception (LogSearchConfig page-matches: -1) ContractViolation?)
      (check-exception (LogSearchConfig page-chars: 1.5) ContractViolation?)
      (check-exception (LogSearchConfig max-searches: -1) ContractViolation?))

    (test-case "regex pages retain plain and gzip snapshots across append, rotation and unlink"
      (call-with-temporary-directory "logger-search-"
        (lambda (directory)
          (let ((active (path-expand "test.log" directory))
                (archive (path-expand "test.log~1.gz" directory)))
            (write-file-string active "INFO ignored\nERROR old\nWARN old\n")
            (write-file-u8vector archive (compress-gz (string->utf8 "ERROR archived\nINFO ignored\nWARN archived\n")))
            (using (search (open-log-search (test-files directory) "^(ERROR|WARN) "
                                            (LogSearchConfig page-matches: 1) (test-cursor)) : log-search)
              (unwind-protect!
                (using (first (log-search-next! search) : LogSearchPage)
                  (check (match-values first.matches) => [["test.log" 2 "ERROR old"]])
                  (check first.cursor ? LogSearchCursor?)
                  (call-with-output-file [path: active append: #t]
                    (lambda (port) (display "ERROR appended\n" port)))
                  (rename-file active (path-expand "retired" directory))
                  (delete-file (path-expand "retired" directory))
                  (delete-file archive)
                  (write-file-string active "ERROR replacement\n")
                  (check (match-values (remaining-matches search))
                         => [["test.log" 3 "WARN old"]
                             ["test.log~1.gz" 1 "ERROR archived"]
                             ["test.log~1.gz" 3 "WARN archived"]]))
                (log-search-close! search)))))))

    (test-case "scan limits allow empty continuation pages and character limits retain pending matches"
      (call-with-temporary-directory "logger-search-budget-"
        (lambda (directory)
          (write-file-string (path-expand "test.log" directory) "no\nno\nhit\n")
          (using (search (open-log-search (test-files directory) "hit"
                                          (LogSearchConfig scan-chars: 3) (test-cursor)) : log-search)
            (unwind-protect!
              (begin
                (for-each
                 (lambda (_)
                   (using (page (log-search-next! search) : LogSearchPage)
                     (check page.matches => [])
                     (check page.cursor ? LogSearchCursor?))) [1 2])
                (check (match-values (remaining-matches search)) => [["test.log" 3 "hit"]]))
              (log-search-close! search)))
          (write-file-string (path-expand "test.log" directory) "aaaa\nbbbb\ncc")
          (using (search (open-log-search (test-files directory) "."
                                          (LogSearchConfig page-chars: 7) (test-cursor)) : log-search)
            (unwind-protect!
              (begin
                (using (page (log-search-next! search) : LogSearchPage)
                  (check (match-values page.matches) => [["test.log" 1 "aaaa"]])
                  (check page.cursor ? LogSearchCursor?))
                (using (page (log-search-next! search) : LogSearchPage)
                  (check (match-values page.matches) => [["test.log" 2 "bbbb"] ["test.log" 3 "cc"]])
                  (check page.cursor => #f)))
              (log-search-close! search))))))

    (test-case "zero disables individual limits while finite limits still paginate"
      (call-with-temporary-directory "logger-search-unlimited-"
        (lambda (directory)
          (write-file-string (path-expand "test.log" directory) "aaaa\nbbbb\ncccc\n")
          (for-each
           (lambda ((config : LogSearchConfig))
             (using (search (open-log-search (test-files directory) "." config (test-cursor)) : log-search)
               (unwind-protect!
                 (using (page (log-search-next! search) : LogSearchPage)
                   (check (match-values page.matches) => [["test.log" 1 "aaaa"]])
                   (check page.cursor ? LogSearchCursor?)
                   (check (match-values (remaining-matches search))
                          => [["test.log" 2 "bbbb"] ["test.log" 3 "cccc"]]))
                 (log-search-close! search))))
           [(LogSearchConfig page-matches: 1 page-chars: 0 scan-chars: 0)
            (LogSearchConfig page-matches: 0 page-chars: 7 scan-chars: 0)
            (LogSearchConfig page-matches: 0 page-chars: 0 scan-chars: 5)])
          (let (long-line (make-string 20000 #\x))
            (write-file-string (path-expand "test.log~1" directory) long-line)
            (using (search (open-log-search (test-files directory) "."
                                            (LogSearchConfig page-matches: 0 page-chars: 0
                                                             scan-chars: 0 max-files: 0)
                                            (test-cursor)) : log-search)
              (unwind-protect!
                (using (page (log-search-next! search) : LogSearchPage)
                  (check (match-values page.matches)
                         => [["test.log" 1 "aaaa"] ["test.log" 2 "bbbb"]
                             ["test.log" 3 "cccc"] ["test.log~1" 1 long-line]])
                  (check page.cursor => #f))
                (log-search-close! search)))))))

    (test-case "invalid regex, file limits, long lines, closed cursors and expired cursors fail"
      (call-with-temporary-directory "logger-search-errors-"
        (lambda (directory)
          (write-file-string (path-expand "test.log" directory) "12345678\n")
          (write-file-string (path-expand "test.log~1" directory) "x\n")
          (check-exception (open-log-search (test-files directory) "[" (LogSearchConfig) (test-cursor))
                           exception?)
          (check-exception (open-log-search (test-files directory) "." (LogSearchConfig max-files: 1)
                                           (test-cursor)) IOError?)
          (using (search (open-log-search (test-files directory) "." (LogSearchConfig page-chars: 8)
                                          (test-cursor)) : log-search)
            (unwind-protect!
              (check-exception (log-search-next! search) IOError?)
              (log-search-close! search))
            (check search.files => [])
            (check-exception (log-search-next! search) Closed?))
          (check-exception (open-log-search (test-files directory) "." (LogSearchConfig)
                                           (test-cursor -1)) Closed?))))))
