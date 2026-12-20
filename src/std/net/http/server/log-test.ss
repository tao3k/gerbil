;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/format
        :std/io
        :std/list/walist
        :std/log
        :std/log/format
        :std/test
        :std/time/precise
        ./log)
(export request-log-test)

(def request-log-test
  (test-suite "request log encoding"
    (test-case "access, empty and application records retain their bytes and rotation counts"
      (let (ts (current-time-coarse))
        (for-each
         (lambda ((r : Record))
           (let (expected
                 (call-with-buffered-writer 'u8vector
                   (lambda (w)
                     (fprintf w "%d.%d %a %a %a %s\n"
                              (CoarseTime-seconds r.ts) (CoarseTime-useconds r.ts)
                              (log-level->string r.level) r.source r.msg r.data.alist))))
             (for-each
              (lambda (format-line)
                (let (bytes
                      (call-with-buffered-writer 'u8vector
                        (lambda (w)
                          (check (format-line w r) => (u8vector-length expected)))))
                  (check bytes => expected)))
              [write-request-log format-log-line])))
         [(Record ts INFO "/net/httpd/request" "GET" (wacollect target: "/a\"\\é" proto: "HTTP/1.1"))
          (Record ts WARN "worker" "no fields" (wanull))
          (Record ts ERROR "worker" "failure" (wacollect exception: "bad\nmessage"))])))))
