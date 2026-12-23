;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Translated from OWASP Coraza v3.8.1 (Apache License 2.0): see waf/NOTICE.
;;; A web application firewall: ModSecurity's rule language (SecLang), run as Coraza v3.8.1
;;; runs it, so the OWASP Core Rule Set behaves as it does there
;;;
;;; A firewall is loaded once from its configuration; each request gets a transaction, fed
;;; in Coraza's order: connection, URI, headers (phase 1), body (phase 2), response headers
;;; (phase 3), response body (phase 4) and logging (phase 5). Each step returns #f, or the
;;; interruption that stops the request when the rule engine is On.
;;;
;;; Text given to a transaction is octet strings: strings whose characters are bytes.
(import :std/error
        :std/net/waf/seclang
        :std/net/waf/collection
        :std/net/waf/transaction
        :std/net/waf/rule
        :std/net/waf/url
        (rename-in :std/net/waf/body (process-request-body! process-body!)))
(export load-waf waf-transaction
        process-connection! process-uri! add-request-header! set-server-name!
        process-request-headers! process-request-body!
        add-response-header! process-response-headers! process-response-body!
        process-logging!
        transaction-interruption transaction-detected transaction-matched
        transaction-request-body-access? transaction-response-body-access?
        response-body-processable?
        (struct-out interruption)
        waf-setting waf-engine
        error-log-line)

;;; Loading
;; The firewall of a configuration file and those it includes; `log` is called with each
;; matching rule that logs: (log tx rule matches)
(def (load-waf (path : :string) log: (log #f))
  => waf
  (compile-waf (read-seclang-file path) log: log))

(def (waf-setting (w : waf) (name : :string) (default #f))
  (let (args (hash-get (waf-settings w) (string-downcase name)))
    (if (and args (pair? args)) (car args) default)))

(def (setting-list (w : waf) (name : :string))
  (or (hash-get (waf-settings w) (string-downcase name)) []))

(def (on? s) (and s (string-ci=? s "on")))

(def (waf-engine (w : waf))
  => :symbol
  (let (s (waf-setting w "SecRuleEngine" "DetectionOnly"))
    (cond ((string-ci=? s "on") 'on)
          ((string-ci=? s "off") 'off)
          (else 'detection-only))))

(def (setting-number (w :- waf) (name :- :string) (default :- :fixnum))
  (let-values (((n ok?) (go-atoi (waf-setting w name (number->string default)))))
    (if ok? n default)))

(def (argument-limit (w : waf))
  (setting-number w "SecArgumentsLimit" 1000))

;; a new transaction, with its UNIQUE_ID
(def (waf-transaction (w : waf) (id : :string))
  => transaction
  (new-transaction w id (waf-engine w)
                   request-body-access?: (on? (waf-setting w "SecRequestBodyAccess"))
                   response-body-access?: (on? (waf-setting w "SecResponseBodyAccess"))))

(def (off? (tx :- transaction)) => :boolean (eq? (transaction-engine tx) 'off))

;;; The request
(def (process-connection! (tx : transaction) (client : :string) (client-port : :fixnum)
                          (server : :string) (server-port : :fixnum))
  => :void
  (tx-single-set! tx "REMOTE_ADDR" client)
  (tx-single-set! tx "REMOTE_PORT" (number->string client-port))
  (tx-single-set! tx "SERVER_ADDR" server)
  (tx-single-set! tx "SERVER_PORT" (number->string server-port)))

(def (set-server-name! (tx : transaction) (name : :string))
  => :void
  (tx-single-set! tx "SERVER_NAME" name))

(def (string-find (s :- :string) (c :- :char) (start :- :fixnum := 0))
  => (Maybe :fixnum)
  (let loop ((i start :- :fixnum))
    (cond ((fx>= i (string-length s)) #f)
          ((eqv? (string-ref s i) c) i)
          (else (loop (fx+ i 1))))))

;; queryUnescape, as Coraza's url package has it
(def (query-unescape (s :- :string))
  => :string
  (if (not (or (string-find s #\%) (string-find s #\+)))
    s
    (query-unescape* s)))

(def (query-unescape* (s :- :string))
  => :string
  (let ((n (string-length s)) (out (open-output-string)))
    (def (hex c)
      (let (c (char->integer c))
        (cond ((fx<= 48 c 57) (fx- c 48))
              ((fx<= 97 c 102) (fx- c 87))
              ((fx<= 65 c 70) (fx- c 55))
              (else #f))))
    (let loop ((i 0))
      (if (fx< i n)
        (let (c (string-ref s i))
          (cond
           ((eqv? c #\+) (write-char #\space out) (loop (fx+ i 1)))
           ((and (eqv? c #\%) (fx< (fx+ i 2) n)
                 (hex (string-ref s (fx+ i 1))) (hex (string-ref s (fx+ i 2))))
            (write-char (integer->char (fx+ (fx* 16 (hex (string-ref s (fx+ i 1))))
                                            (hex (string-ref s (fx+ i 2)))))
                        out)
            (loop (fx+ i 3)))
           (else (write-char c out) (loop (fx+ i 1)))))
        (get-output-string out)))))

;; ExtractGetArguments: ParseQueryOrdered, then each to ARGS_GET within the limit
(def (extract-get-arguments! (tx :- transaction) (query :- :string))
  => :void
  (let* ((limit (argument-limit (transaction-waf tx)))
         (args (tx-map tx "ARGS_GET")))
    (let loop ((rest query) (count 0))
      (unless (string=? rest "")
        (let* ((amp (string-find rest #\&))
               (pair (if amp (substring rest 0 amp) rest))
               (rest (if amp (substring rest (fx+ amp 1) (string-length rest)) "")))
          (cond
           ((string=? pair "") (loop rest count))
           ((and (fx> limit 0) (fx>= count limit))
            (tx-single-set! tx "ARGUMENTS_LIMIT_REACHED" "1"))
           (else
            (let* ((eq (string-find pair #\=))
                   (key (query-unescape (if eq (substring pair 0 eq) pair)))
                   (value (query-unescape (if eq (substring pair (fx+ eq 1) (string-length pair))
                                              ""))))
              (if (fx>= (cmap-count args) limit)
                (tx-single-set! tx "ARGUMENTS_LIMIT_REACHED" "1")
                (cmap-add! args key value))
              (loop rest (fx+ count 1))))))))))

;; ProcessURI: the request line's parts, the path, its base name and the query's arguments
(def (process-uri! (tx : transaction) (uri : :string) (method : :string) (protocol : :string))
  => :void
  (tx-single-set! tx "REQUEST_METHOD" method)
  (tx-single-set! tx "REQUEST_PROTOCOL" protocol)
  (tx-single-set! tx "REQUEST_URI_RAW" uri)
  (tx-single-set! tx "REQUEST_LINE" (string-append method " " uri " " protocol))
  (let* ((hash (string-find uri #\#))
         (uri (if hash (substring uri 0 hash) uri))
         (parsed (parse-request-uri uri))
         (path+query
          (if parsed
            (begin
              (extract-get-arguments! tx (go-url-raw-query parsed))
              (tx-single-set! tx "REQUEST_URI" (go-url-string parsed))
              (cons (go-url-path parsed) (go-url-raw-query parsed)))
            (begin
              (tx-single-set! tx "URI_PARSE_ERROR" "1")
              (tx-single-set! tx "REQUEST_URI" uri)
              (let (q (string-find uri #\?))
                (if q
                  (let (query (substring uri (fx+ q 1) (string-length uri)))
                    (extract-get-arguments! tx query)
                    (cons (substring uri 0 q) query))
                  (cons uri ""))))))
         (path (car path+query))
         (offset (let loop ((i (fx- (string-length path) 1)))
                   (cond ((fx< i 0) #f)
                         ((memv (string-ref path i) '(#\/ #\\)) i)
                         (else (loop (fx- i 1)))))))
    (tx-single-set! tx "REQUEST_BASENAME"
                    (if (and offset (fx> (string-length path) (fx+ offset 1)))
                      (substring path (fx+ offset 1) (string-length path))
                      path))
    (tx-single-set! tx "REQUEST_FILENAME" path)
    (tx-single-set! tx "QUERY_STRING" (cdr path+query))))

(def (trim-ctl-space (s :- :string))
  => :string
  (let* ((n (string-length s))
         (bad? (lambda (c) (let (c (char->integer c)) (or (fx<= c 32) (fx= c 127)))))
         (start (let loop ((i 0)) (if (and (fx< i n) (bad? (string-ref s i))) (loop (fx+ i 1)) i)))
         (end (let loop ((i n))
                (if (and (fx> i start) (bad? (string-ref s (fx- i 1)))) (loop (fx- i 1)) i))))
    (if (and (fx= start 0) (fx= end n)) s (substring s start end))))

;; ParseCookies, with the values grouped by name in the order names come
(def (parse-cookies (raw :- :string))
  => (:- :list)
  (let loop ((rest (trim-ctl-space raw)) (out []))
    (if (string=? rest "")
      (reverse out)
      (let* ((semi (string-find rest #\;))
             (part (trim-ctl-space (if semi (substring rest 0 semi) rest)))
             (rest (if semi (substring rest (fx+ semi 1) (string-length rest)) "")))
        (if (string=? part "")
          (loop rest out)
          (let* ((eq (string-find part #\=))
                 (name (trim-ctl-space (if eq (substring part 0 eq) part)))
                 (value (trim-ctl-space (if eq (substring part (fx+ eq 1) (string-length part))
                                            ""))))
            (if (and (string=? name "") (string=? value ""))
              (loop rest out)
              (loop rest
                    (let (old (assoc name out))
                      (if old
                        (begin (set-cdr! old (append (cdr old) [value])) out)
                        (cons (cons name [value]) out)))))))))))

;; AddRequestHeader: the header, the body processor its Content-Type names, its cookies
(def (add-request-header! (tx : transaction) (key : :string) (value : :string))
  => :void
  (unless (string=? key "")
    (let ((headers (tx-map tx "REQUEST_HEADERS"))
          (lkey (lowercase key)))
      (cmap-add! headers key value)
      (cond
       ((string=? lkey "content-type")
        (when (fx= (length (cmap-get headers "content-type")) 1)
          (let (v (lowercase (trim-ctl-space value)))
            (cond ((string-prefix? "application/x-www-form-urlencoded" v)
                   (tx-single-set! tx "REQBODY_PROCESSOR" "URLENCODED"))
                  ((string-prefix? "multipart/form-data" v)
                   (tx-single-set! tx "REQBODY_PROCESSOR" "MULTIPART"))))))
       ((string=? lkey "cookie")
        (let (cookies (tx-map tx "REQUEST_COOKIES"))
          (for-each (lambda (c) (for-each (lambda (v) (cmap-add! cookies (car c) v)) (cdr c)))
                    (parse-cookies value))))))))

(def (string-prefix? (p :- :string) (s :- :string))
  => :boolean
  (let (n (string-length p))
    (and (fx<= n (string-length s))
         (let loop ((i 0 :- :fixnum))
           (or (fx= i n)
               (and (eqv? (string-ref p i) (string-ref s i))
                    (loop (fx+ i 1))))))))

(def (interrupted (tx :- transaction))
  => (Maybe interruption)
  (transaction-interruption tx))

(def (process-request-headers! (tx : transaction))
  => (Maybe interruption)
  (cond ((off? tx) #f)
        ((fx>= (transaction-last-phase tx) 1) (interrupted tx))
        ((interrupted tx))
        (else (evaluate-phase! tx 1) (interrupted tx))))

(def (body-error! (tx : transaction) (message : :string))
  (tx-single-set! tx "REQBODY_ERROR" "1")
  (tx-single-set! tx "REQBODY_ERROR_MSG" (string-append "body processor error: " message))
  (tx-single-set! tx "REQBODY_PROCESSOR_ERROR" "1")
  (tx-single-set! tx "REQBODY_PROCESSOR_ERROR_MSG" message))

;; ProcessRequestBody: the body through its processor, then phase 2
(def (process-request-body! (tx : transaction) (body : :string))
  => (Maybe interruption)
  (cond
   ((off? tx) #f)
   ((interrupted tx))
   ((not (fx= (transaction-last-phase tx) 1)) #f)
   ((or (not (transaction-request-body-access? tx)) (string=? body ""))
    (evaluate-phase! tx 2) (interrupted tx))
   (else
    (let* ((mime (let (m (cmap-get (tx-map tx "REQUEST_HEADERS") "content-type"))
                   (if (pair? m) (car m) "")))
           (processor (tx-single tx "REQBODY_PROCESSOR"))
           (processor (if (and (transaction-force-request-body? tx) (string=? processor ""))
                        "URLENCODED" processor))
           (_ (when (transaction-force-request-body? tx)
                (tx-single-set! tx "REQBODY_PROCESSOR" processor)))
           (processor (lowercase processor)))
      (unless (string=? processor "")
        (let* ((w (transaction-waf tx))
               (err (process-body! tx processor body
                                   mime: mime
                                   argument-limit: (argument-limit w)
                                   depth-limit: (setting-number w "SecRequestBodyJsonDepthLimit"
                                                                1024))))
          (when err (body-error! tx err))))
      (evaluate-phase! tx 2)
      (interrupted tx)))))

;;; The response
(def (add-response-header! (tx : transaction) (key : :string) (value : :string))
  => :void
  (unless (string=? key "")
    (cmap-add! (tx-map tx "RESPONSE_HEADERS") key value)
    (when (string=? (lowercase key) "content-type")
      (tx-single-set! tx "RESPONSE_CONTENT_TYPE"
                      (let (semi (string-find value #\;))
                        (if semi (substring value 0 semi) value))))))

(def (process-response-headers! (tx : transaction) (code : :fixnum) (protocol : :string))
  => (Maybe interruption)
  (cond ((off? tx) #f)
        ((fx>= (transaction-last-phase tx) 3) (interrupted tx))
        ((interrupted tx))
        (else
         (tx-single-set! tx "RESPONSE_STATUS" (number->string code))
         (tx-single-set! tx "RESPONSE_PROTOCOL" protocol)
         (evaluate-phase! tx 3)
         (interrupted tx))))

;; whether the response's body is for the rules: its type is one SecResponseBodyMimeType names
(def (response-body-processable? (tx : transaction))
  => :boolean
  (and (member (tx-single tx "RESPONSE_CONTENT_TYPE")
               (setting-list (transaction-waf tx) "SecResponseBodyMimeType"))
       #t))

(def (process-response-body! (tx : transaction) (body : :string))
  => (Maybe interruption)
  (cond
   ((off? tx) #f)
   ((interrupted tx))
   ((not (fx= (transaction-last-phase tx) 3)) #f)
   (else
    (when (and (transaction-response-body-access? tx) (response-body-processable? tx))
      (tx-single-set! tx "RESPONSE_CONTENT_LENGTH" (number->string (string-length body)))
      (tx-single-set! tx "RESPONSE_BODY" body))
    (evaluate-phase! tx 4)
    (interrupted tx))))

(def (process-logging! (tx : transaction))
  => :void
  (unless (off? tx) (evaluate-phase! tx 5)))

;;; The log
;; Go's %q, near enough: printable ASCII as it is, the rest escaped
(def (go-quote (s :- :string))
  => :string
  (let (out (open-output-string))
    (write-char #\" out)
    (let loop ((i 0))
      (when (fx< i (string-length s))
        (let* ((c (string-ref s i)) (n (char->integer c)))
          (cond ((eqv? c #\") (write-string "\\\"" out))
                ((eqv? c #\\) (write-string "\\\\" out))
                ((eqv? c #\newline) (write-string "\\n" out))
                ((eqv? c #\return) (write-string "\\r" out))
                ((eqv? c #\tab) (write-string "\\t" out))
                ((or (fx< n 32) (fx>= n 127))
                 (write-string "\\x" out)
                 (write-string (string-downcase
                                (string-append (if (fx< n 16) "0" "") (number->string n 16)))
                               out))
                (else (write-char c out))))
        (loop (fx+ i 1))))
    (write-char #\" out)
    (get-output-string out)))

(def (cut-280 s) (if (fx> (string-length s) 280) (substring s 0 280) s))

;; the line Coraza's ErrorLog gives for a matching rule
(def (error-log-line (tx : transaction) (r : rule) (matches : :pair))
  => :string
  (let* ((first (car matches))
         (message (or (let loop ((ms matches))
                        (cond ((null? ms) #f)
                              ((and (match-data-message (car ms))
                                    (not (string=? (match-data-message (car ms)) "")))
                               (match-data-message (car ms)))
                              (else (loop (cdr ms)))))
                      (or (match-data-message first) "")))
         (field (lambda (name value) (string-append "[" name " " (go-quote value) "]")))
         (disruptive? (and (eq? (transaction-engine tx) 'on) (rule-disruptive r)
                           (not (member (rule-disruptive r) '("pass" "block")))))
         (out (open-output-string)))
    (write-string (string-append "[client " (go-quote (tx-single tx "REMOTE_ADDR")) "] ") out)
    (write-string
     (if disruptive?
       (let (phase (number->string (rule-phase r)))
         (cond ((equal? (rule-disruptive r) "allow")
                (string-append "Coraza: Access allowed (phase " phase "). "))
               ((equal? (rule-disruptive r) "deny")
                (string-append "Coraza: Access denied (phase " phase "). "))
               ((equal? (rule-disruptive r) "drop")
                (string-append "Coraza: Access dropped (phase " phase "). "))
               (else (string-append "Coraza: Access redirected (phase " phase "). "))))
       "Coraza: Warning. ")
     out)
    (write-string (cut-280 message) out)
    (write-string " " out)
    (for-each (lambda (f) (write-string f out))
              [(field "file" (rule-source r)) " "
               (field "line" (number->string (rule-line r))) " "
               (field "id" (number->string (rule-id r))) " "
               (field "rev" (rule-rev r)) " "
               (field "msg" (cut-280 (or (match-data-message first) ""))) " "
               (field "data" (cut-280 (or (match-data-data first) ""))) " "
               (field "severity" (severity-name (rule-severity r))) " "
               (field "ver" (rule-ver r)) " "
               (field "maturity" (number->string (rule-maturity r))) " "
               (field "accuracy" (number->string (rule-accuracy r)))])
    (for-each (lambda (t) (write-string (string-append " " (field "tag" t)) out)) (rule-tags r))
    (write-string (string-append " " (field "hostname" (tx-single tx "SERVER_ADDR"))
                                 " " (field "uri" (tx-single tx "REQUEST_URI"))
                                 " " (field "unique_id" (transaction-id tx)))
                  out)
    (let loop ((ms (cdr matches)) (n 1))
      (unless (null? ms)
        (let ((m (match-data-message (car ms))) (d (match-data-data (car ms))))
          (when (or (and m (not (string=? m ""))) (and d (not (string=? d ""))))
            (write-string (string-append "[msg_match_" (number->string n) " "
                                         (go-quote (cut-280 (or m ""))) "] [data_match_"
                                         (number->string n) " " (go-quote (cut-280 (or d "")))
                                         "]")
                          out)))
        (loop (cdr ms) (fx+ n 1))))
    (get-output-string out)))
