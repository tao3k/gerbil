;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; firewall handlers: requests and answers through :std/net/waf's rules
(import
  :std/error
  :std/io
  :std/log
  :std/net/address
  :std/net/http/server
  :std/net/http/server/handlers/waf
  :std/net/waf/seclang
  :std/net/waf/rule
  :std/net/url
  :std/test
  :std/time/timeout)
(export
  waf-test)

(def waf-port 20016)

;; the rules every test runs, with its own settings before them
(def rules "SecRuleEngine On
SecRequestBodyAccess On
SecResponseBodyAccess On
SecResponseBodyMimeType text/plain
SecRule REQUEST_HEADERS:X-Bad \"@rx .\" \"id:1,phase:1,deny,status:406\"
SecRule ARGS \"@contains attack\" \"id:2,phase:2,deny,status:403\"
SecRule RESPONSE_HEADERS:X-Leak \"@rx .\" \"id:3,phase:3,deny,status:403\"
SecRule RESPONSE_BODY \"@contains secret\" \"id:4,phase:4,deny,status:403\"
SecRule ARGS:go \"@streq away\" \"id:5,phase:1,redirect:http://example.com/elsewhere\"
SecRule ARGS:cut \"@streq 1\" \"id:6,phase:1,drop\"
SecRule ARGS:odd \"@streq 1\" \"id:7,phase:1,deny,status:499\"
")

;; everything a reader gives, to its end
(def (read-to-end (reader : BufferedReader))
  => :u8vector
  (let loop ((chunks []))
    (let* ((buffer (make-u8vector 4096))
           (n (reader.read buffer 0 4096 0)))
      (if (fx= n 0)
        (apply u8vector-append (reverse chunks))
        (loop (cons (subu8vector buffer 0 n) chunks))))))

;; how often the application behind the firewall was called
(def called 0)

;; the application: /echo answers the body it reads, /stream begins an answer and writes it in
;; parts, /leak and /secret answer what the rules refuse, /big answers 2000 bytes
(def (application req (res : ResponseHandler))
  (set! called (fx+ called 1))
  (let (path (URL-path (Request-url req)))
    (cond
     ((equal? path "/echo")
      (let (body (read-to-end (Request-body req)))
        (res.write! OK '(("Content-Type" . "text/plain")) body)))
     ((equal? path "/stream")
      (let (out (res.begin! OK '(("Content-Type" . "text/plain"))))
        (BufferedWriter-write out (string->utf8 "a public part, "))
        (BufferedWriter-write out (string->utf8 "then a secret part"))
        (BufferedWriter-close out)))
     ((equal? path "/leak")
      (res.write! OK '(("Content-Type" . "text/plain") ("X-Leak" . "1")) (string->utf8 "ok")))
     ((equal? path "/secret")
      (res.write! OK '(("Content-Type" . "text/plain")) (string->utf8 "the secret is out")))
     ((equal? path "/image")
      (res.write! OK '(("Content-Type" . "image/png")) (string->utf8 "a secret in an image")))
     ((equal? path "/big")
      (res.write! OK '(("Content-Type" . "text/plain")) (make-u8vector 2000 65)))
     (else
      (res.write! OK '(("Content-Type" . "text/plain")) (string->utf8 "ok"))))))

(def (with-firewall settings exercise)
  (let* ((log (stderr-log-sink))
         (waf (compile-waf (read-seclang (string-append rules settings))))
         (server (new-http-server
                  (ServerConfig
                   mux: (new-static-mux rest: ""
                                        (new-waf-handler (new-closure-handler application) waf))
                   log: log
                   listen: [(string-append "inet4:127.0.0.1:" (number->string waf-port))]))))
    (LogSink-set-level! log CRITICAL)
    (set! called 0)
    (try
     (Server-start! server)
     (exercise)
     (finally (Server-stop! server)))))

;; send a request as it is and read the whole answer: (status body head), or ("" "" "") for none
(def (send text)
  (let (client (tcp-connect (InetAddress localhost4 waf-port) (IOTimeout 2)))
    (try
     (Socket-set-input-timeout! client (timeout->deadline (IOTimeout 5)))
     (let ((writer (open-buffered-writer (StreamSocket-writer client)))
           (reader (open-buffered-reader (StreamSocket-reader client))))
       (writer.write-string-utf8 text)
       (writer.flush)
       (let* ((answer (utf8->string (read-to-end reader)))
              (end (string-index-of answer "\r\n\r\n")))
         (if (fx< (string-length answer) 12)
           ["" "" ""]
           [(substring answer 9 12)
            (if end (substring answer (fx+ end 4) (string-length answer)) "")
            (if end (substring answer 0 end) answer)])))
     (finally (Socket-close client)))))

(def (string-index-of (s : :string) (part : :string))
  (let ((n (string-length s)) (k (string-length part)))
    (let loop ((i 0))
      (cond ((fx> (fx+ i k) n) #f)
            ((equal? (substring s i (fx+ i k)) part) i)
            (else (loop (fx+ i 1)))))))

;; the status and the body of an answer
(def (status+body answer)
  [(car answer) (cadr answer)])

(def (get path (fields ""))
  (send (string-append "GET " path " HTTP/1.1\r\nHost: localhost\r\n" fields
                       "Connection: close\r\n\r\n")))

(def (post path body)
  (send (string-append "POST " path " HTTP/1.1\r\nHost: localhost\r\n"
                       "Content-Type: application/x-www-form-urlencoded\r\n"
                       "Content-Length: " (number->string (string-length body)) "\r\n"
                       "Connection: close\r\n\r\n" body)))

(def waf-test
  (test-suite "firewall handlers"
    (test-case "a request the rules pass reaches the application, its body whole"
      (with-firewall ""
        (lambda ()
          (check (status+body (get "/hello")) => ["200" "ok"])
          (check (status+body (post "/echo" "a=1&b=2")) => ["200" "a=1&b=2"])
          (check called => 2))))

    (test-case "phases 1 and 2 refuse before the application is called"
      (with-firewall ""
        (lambda ()
          (check (car (get "/hello" "X-Bad: 1\r\n")) => "406")
          (check (car (get "/search?q=attack")) => "403")
          (check (car (post "/echo" "q=an+attack")) => "403")
          (check called => 0))))

    (test-case "redirect sends its Location, drop closes without an answer, any status is sent"
      (with-firewall ""
        (lambda ()
          (let (answer (get "/?go=away"))
            (check (car answer) => "302")
            (check (and (string-index-of (caddr answer) "Location: http://example.com/elsewhere") #t)
                   => #t))
          (check (get "/?cut=1") => ["" "" ""])
          (check (car (get "/?odd=1")) => "499")
          (check called => 0))))

    (test-case "a target Go's url parser refuses is a 400, as Go's server answers it"
      (with-firewall ""
        (lambda ()
          (check (car (get "/%zz")) => "400")
          (check called => 0))))

    (test-case "phases 3 and 4 refuse the answer: headers, a whole body and a streamed one"
      (with-firewall ""
        (lambda ()
          (check (car (get "/leak")) => "403")
          (check (car (get "/secret")) => "403")
          (check (car (get "/stream")) => "403")
          ;; a type SecResponseBodyMimeType doesn't name isn't read
          (check (status+body (get "/image")) => ["200" "a secret in an image"]))))

    (test-case "detection only refuses nothing"
      (with-firewall "SecRuleEngine DetectionOnly\n"
        (lambda ()
          (check (car (get "/search?q=attack")) => "200")
          (check (car (get "/secret")) => "200")
          (check (car (get "/stream")) => "200"))))

    (test-case "a request body that reaches SecRequestBodyLimit: Reject is a 413"
      (with-firewall "SecRequestBodyLimit 16\nSecRequestBodyLimitAction Reject\n"
        (lambda ()
          (check (status+body (post "/echo" "a=123456789")) => ["200" "a=123456789"])
          ;; as in Coraza, a body of exactly the limit has reached it
          (check (car (post "/echo" "a=12345678901234")) => "413")
          (check (car (post "/echo" "a=12345678901234567890")) => "413")
          (check called => 1))))

    (test-case "ProcessPartial: the rules read the limit, the application the whole body"
      (with-firewall "SecRequestBodyLimit 16\nSecRequestBodyLimitAction ProcessPartial\n"
        (lambda ()
          ;; the attack is past the limit, so the rules don't see it
          (check (status+body (post "/echo" "a=12345678901234&q=attack"))
                 => ["200" "a=12345678901234&q=attack"])
          (check (car (post "/echo" "q=attack&a=12345678901234")) => "403"))))

    (test-case "an answer that reaches SecResponseBodyLimit: ProcessPartial passes, Reject is a 500"
      (with-firewall "SecResponseBodyLimit 1000\n"
        (lambda ()
          (let (answer (get "/big"))
            (check (car answer) => "200")
            (check (string-length (cadr answer)) => 2000))))
      (with-firewall "SecResponseBodyLimit 1000\nSecResponseBodyLimitAction Reject\n"
        (lambda ()
          (check (car (get "/big")) => "500")
          (check (car (get "/hello")) => "200"))))

    (test-case "a limit that isn't a positive number, or an action other than Reject or ProcessPartial, is refused"
      (check (with-catch (lambda (e) 'refused)
                         (lambda ()
                           (new-waf-handler (new-closure-handler application)
                                            (compile-waf (read-seclang
                                                          "SecRequestBodyLimitAction Drop")))))
             => 'refused)
      (check (with-catch (lambda (e) 'refused)
                         (lambda ()
                           (new-waf-handler (new-closure-handler application)
                                            (compile-waf (read-seclang
                                                          "SecRequestBodyLimit 1MB")))))
             => 'refused))))
