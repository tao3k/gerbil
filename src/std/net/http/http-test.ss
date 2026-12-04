;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; http unit test
(import :std/test
        :std/error
        :std/io
        :std/log
        ./server
        ./common/ioutil
        :std/net/url
        (prefix-in ./client client.))
(export http-test test-setup! test-cleanup!)

(def log-dir
  (make-temporary-file-name "log."))

(def server
  (delay
    (new-http-server
     (ServerConfig
      mux: (new-static-mux
            path: "/simple" (new-closure-handler simple-handler)
            path: "/chunked" (new-closure-handler chunked-handler)
            path: "/echo" (new-closure-handler echo-handler))
      log: (new-log-rotate-sink
            (LogRotateOpt
             name: "/net/httpd"
             level: INFO
             file: "request.log"
             dir: log-dir))
      listen: [server-listen-address]))))

(def (test-setup!)
  (create-directory log-dir)
  (using (server (force server) : Server)
    (server.start!)))

(def (test-cleanup!)
  (using (server (force server) : Server)
    (server.stop!))
  (delete-file-or-directory log-dir #t))

(def server-address
  "127.0.0.1:20001")
(def server-listen-address
  (string-append "inet4:" server-address))
(def server-url
  (string-append "http://" server-address))

(def greeting
  "hello there!")

(def (simple-handler (req :- Request) (res :- ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain"))
              (string->utf8 greeting)))

(def (chunked-handler (req :- Request) (res :- ResponseHandler))
  (using (writer (res.begin! OK'(("Content-Type" . "text/plain")))
                 : BufferedWriter)
    (writer.write-string-utf8 "hello ")
    (writer.write-string-utf8 "there!")
    (writer.close)))

(def (echo-handler (req :- Request) (res :- ResponseHandler))
  (using (writer (res.begin! OK '(("Content-Type" . "application/octet-stream")))
                 : Writer)
    (io-copy! req.body writer)
    (writer.close)))

(def http-test
  (test-suite "http server and client"
    (test-case "basic handlers"
      (let (req (client.http-get (string-append server-url "/")))
        (check (client.Request-status req) => 404)
        (client.Request-close req))

      (let (req (client.http-get (string-append server-url "/simple")))
        (check (client.Request-status req) => 200)
        (check (client.Request-content req) => (string->utf8 greeting))
        (client.Request-close req))

      (let (req (client.http-get (string-append server-url "/chunked")))
        (check (client.Request-status req) => 200)
        (check (client.Request-content req) => (string->utf8 greeting))
        (client.Request-close req)))

    (test-case "Expect 100-continue returns the fixed-length final response"
      (let (req (client.http-post (string-append server-url "/simple")
                                  headers: '(("Expect" . "100-continue"))
                                  body: (string->utf8 greeting)))
        (try
         (check (client.Request-status req) => 200)
         (check (aget "Content-Length" (client.Request-headers req))
                => (number->string (u8vector-length (string->utf8 greeting))))
         (check (aget "Content-Type" (client.Request-headers req)) => "text/plain")
         (check (client.Request-content req) => (string->utf8 greeting))
         (finally (client.Request-close req)))))

    (test-case "Expect 100-continue returns the chunked final echo"
      (let (req (client.http-post (string-append server-url "/echo")
                                  headers: '(("Expect" . "100-continue"))
                                  body: (string->utf8 greeting)))
        (try
         (check (client.Request-status req) => 200)
         (check (aget "Transfer-Encoding" (client.Request-headers req)) => "chunked")
         (check (aget "Content-Type" (client.Request-headers req)) => "application/octet-stream")
         (check (client.Request-content req) => (string->utf8 greeting))
         (finally (client.Request-close req)))))

    (test-case "echo handler"
      ;; small text body
      (let (req (client.http-post (string-append server-url "/echo")
                                  body: (string->utf8 greeting)))
        (check (client.Request-status req) => 200)
        (check (client.Request-content req) => (string->utf8 greeting))
        (client.Request-close req))

      ;; large data blob (bigger than server buffer)
      (let* ((data (random-u8vector (expt 2 20)))
             (req (client.http-post (string-append server-url "/echo")
                                    body: data)))
        (check (client.Request-status req) => 200)
        (check (client.Request-content req) => data)
        (client.Request-close req)))

    (test-case "origin-form URL with :// in query, status bounds, and wire header safety"
      ;; Origin-form target with "://" in query string must not be misclassified as absolute-form URL.
      (let (req (client.http-get (string-append server-url "/simple?next=https://example.com/cb")))
        (try
         (check (client.Request-status req) => 200)
         (check (client.Request-content req) => (string->utf8 greeting))
         (finally (client.Request-close req))))
      ;; status-code->status bounds validation
      (check-exception (status-code->status -1) ContractViolation?)
      (check-exception (status-code->status 600) ContractViolation?)
      ;; write-header! rejects CR/LF and >U+00FF truncation
      (let ((wr (open-buffered-writer #f)))
        (check-exception (write-header! wr "X-Bad" "a\r\nb") ContractViolation?)
        (check-exception (write-header! wr "X-Bad" (string (integer->char #x010a))) ContractViolation?)
        ;; M23: write-request-line! rejects CTL/space/CRLF injection in method, path, query, proto
        (let ((ok-url (URL-from-components "http" "example.com" "/ok")))
          (check-exception (write-request-line! wr "GET\r\nEvil: 1" ok-url "HTTP/1.1") ContractViolation?)
          (check-exception (write-request-line! wr "GET" ok-url "HTTP/1.1\r\nEvil: 1") ContractViolation?))
        (let ((bad-path (URL-from-components "http" "example.com" "/a b\r\nX: 1"))
              (bad-query (URL-from-components "http" "example.com" "/ok?a=1\r\nX: 1")))
          (check-exception (write-request-line! wr "GET" bad-path "HTTP/1.1") ContractViolation?)
          (check-exception (write-request-line! wr "GET" bad-query "HTTP/1.1") ContractViolation?))
        (Closer-close wr)))))
