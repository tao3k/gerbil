;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Translated from OWASP Coraza v3.8.1 (Apache License 2.0): see NOTICE in this directory.
;;; A transaction: one request and its response, the variables its rules look at, and what
;;; the rules decided; with macros (%{tx.score}) and setvar, as Coraza v3.8.1 has them
(import :std/error
        ./collection)
(export (struct-out transaction interruption macro-ref)
        variable-index variable-name variable-lname variable-names
        TX-var RULE-var MATCHED_VARS-var MATCHED_VAR-var MATCHED_VAR_NAME-var
        HIGHEST_SEVERITY-var
        new-transaction tx-variable tx-single tx-single-set! tx-map
        compile-macro expand-macro macro-text?
        go-atoi capture-field! reset-captures!
        compile-setvar run-setvar!)

;;; Variables
;; Coraza's variables, each with its number
(def variable-names
  #("UNKNOWN" "RESPONSE_CONTENT_TYPE" "UNIQUE_ID" "ARGS_COMBINED_SIZE" "FILES_COMBINED_SIZE"
    "FULL_REQUEST_LENGTH" "INBOUND_DATA_ERROR" "MATCHED_VAR" "MATCHED_VAR_NAME"
    "MULTIPART_DATA_AFTER" "OUTBOUND_DATA_ERROR" "QUERY_STRING" "REMOTE_ADDR" "REMOTE_HOST"
    "REMOTE_PORT" "REQBODY_ERROR" "REQBODY_ERROR_MSG" "REQBODY_PROCESSOR_ERROR"
    "REQBODY_PROCESSOR_ERROR_MSG" "REQBODY_PROCESSOR" "REQUEST_BASENAME" "REQUEST_BODY"
    "REQUEST_BODY_LENGTH" "REQUEST_FILENAME" "REQUEST_LINE" "REQUEST_METHOD"
    "REQUEST_PROTOCOL" "REQUEST_URI" "REQUEST_URI_RAW" "RESPONSE_BODY"
    "RESPONSE_CONTENT_LENGTH" "RESPONSE_PROTOCOL" "RESPONSE_STATUS" "SERVER_ADDR"
    "SERVER_NAME" "SERVER_PORT" "HIGHEST_SEVERITY" "STATUS_LINE" "DURATION"
    "RESPONSE_HEADERS_NAMES" "REQUEST_HEADERS_NAMES" "ARGS" "ARGS_GET" "ARGS_POST"
    "ARGS_PATH" "FILES_SIZES" "FILES_NAMES" "FILES_TMP_CONTENT" "MULTIPART_FILENAME"
    "MULTIPART_NAME" "MULTIPART_FILENAME_CHARSET" "MULTIPART_FILENAME_LANGUAGE"
    "MULTIPART_DUPLICATE_PART_HEADER" "MATCHED_VARS_NAMES" "MATCHED_VARS" "FILES"
    "REQUEST_COOKIES" "REQUEST_HEADERS" "RESPONSE_HEADERS" "RES_BODY_PROCESSOR" "GEO"
    "REQUEST_COOKIES_NAMES" "FILES_TMPNAMES" "ARGS_NAMES" "ARGS_GET_NAMES" "ARGS_POST_NAMES"
    "TX" "RULE" "JSON" "ENV" "URLENCODED_ERROR" "RESPONSE_ARGS" "RESPONSE_XML" "REQUEST_XML"
    "XML" "MULTIPART_PART_HEADERS" "RES_BODY_ERROR" "RES_BODY_ERROR_MSG"
    "RES_BODY_PROCESSOR_ERROR" "RES_BODY_PROCESSOR_ERROR_MSG" "TIME" "TIME_DAY" "TIME_EPOCH"
    "TIME_HOUR" "TIME_MIN" "TIME_MON" "TIME_SEC" "TIME_WDAY" "TIME_YEAR" "AUTH_TYPE"
    "FULL_REQUEST" "MULTIPART_BOUNDARY_QUOTED" "MULTIPART_BOUNDARY_WHITESPACE"
    "MULTIPART_CRLF_LF_LINES" "MULTIPART_DATA_BEFORE" "MULTIPART_FILE_LIMIT_EXCEEDED"
    "MULTIPART_HEADER_FOLDING" "MULTIPART_INVALID_HEADER_FOLDING" "MULTIPART_INVALID_PART"
    "MULTIPART_INVALID_QUOTING" "MULTIPART_LF_LINE" "MULTIPART_MISSING_SEMICOLON"
    "MULTIPART_STRICT_ERROR" "MULTIPART_UNMATCHED_BOUNDARY" "PATH_INFO" "SESSIONID" "USERID"
    "IP" "URI_PARSE_ERROR" "ARGUMENTS_LIMIT_REACHED"))

(def variable-numbers
  (let (h (make-table test: string=?))
    (let loop ((i 0))
      (when (fx< i (vector-length variable-names))
        (table-set! h (vector-ref variable-names i) i)
        (loop (fx+ i 1))))
    h))

;; a variable's number, from its name in any case; #f for none
(def (variable-index (name : :string))
  => (:- (Maybe :fixnum))
  (or (table-ref variable-numbers name #f)
      (table-ref variable-numbers (string-upcase name) #f)))

;; the numbers the engine uses on every rule
(def TX-var (variable-index "TX"))
(def RULE-var (variable-index "RULE"))
(def MATCHED_VARS-var (variable-index "MATCHED_VARS"))
(def MATCHED_VAR-var (variable-index "MATCHED_VAR"))
(def MATCHED_VAR_NAME-var (variable-index "MATCHED_VAR_NAME"))
(def HIGHEST_SEVERITY-var (variable-index "HIGHEST_SEVERITY"))

(def (variable-name (i : :fixnum))
  => (:- :string)
  (vector-ref variable-names i))

;; a variable's name lowered, as a map's key (MATCHED_VARS), made once
(def variable-lnames (vector-map string-downcase variable-names))

(def (variable-lname (i : :fixnum)) => :string
  (:- (vector-ref variable-lnames i) :string))

(def single-variables
  '("URLENCODED_ERROR" "URI_PARSE_ERROR" "ARGUMENTS_LIMIT_REACHED" "RESPONSE_CONTENT_TYPE"
    "UNIQUE_ID" "FILES_COMBINED_SIZE" "FULL_REQUEST_LENGTH" "INBOUND_DATA_ERROR"
    "MATCHED_VAR" "MATCHED_VAR_NAME" "MULTIPART_DATA_AFTER" "OUTBOUND_DATA_ERROR"
    "QUERY_STRING" "REMOTE_ADDR" "REMOTE_HOST" "REMOTE_PORT" "REQBODY_ERROR"
    "REQBODY_ERROR_MSG" "REQBODY_PROCESSOR_ERROR" "REQBODY_PROCESSOR_ERROR_MSG"
    "REQBODY_PROCESSOR" "REQUEST_BASENAME" "REQUEST_BODY" "REQUEST_BODY_LENGTH"
    "REQUEST_FILENAME" "REQUEST_LINE" "REQUEST_METHOD" "REQUEST_PROTOCOL" "REQUEST_URI"
    "REQUEST_URI_RAW" "RESPONSE_BODY" "RESPONSE_CONTENT_LENGTH" "RESPONSE_PROTOCOL"
    "RESPONSE_STATUS" "SERVER_ADDR" "SERVER_NAME" "SERVER_PORT" "HIGHEST_SEVERITY"
    "STATUS_LINE" "DURATION" "RES_BODY_ERROR" "RES_BODY_ERROR_MSG" "RES_BODY_PROCESSOR_ERROR"
    "RES_BODY_PROCESSOR_ERROR_MSG" "RES_BODY_PROCESSOR" "MULTIPART_STRICT_ERROR"
    "MULTIPART_DUPLICATE_PART_HEADER" "MULTIPART_INVALID_QUOTING" "TIME" "TIME_DAY"
    "TIME_EPOCH" "TIME_HOUR" "TIME_MIN" "TIME_MON" "TIME_SEC" "TIME_WDAY" "TIME_YEAR"))

(def map-variables
  '("RESPONSE_ARGS" "FILES_SIZES" "FILES_TMP_CONTENT" "MULTIPART_FILENAME"
    "MULTIPART_FILENAME_CHARSET" "MULTIPART_FILENAME_LANGUAGE" "MULTIPART_NAME" "GEO" "TX"
    "ENV" "FILES" "FILES_NAMES" "FILES_TMPNAMES" "RESPONSE_XML" "REQUEST_XML"
    "MULTIPART_PART_HEADERS" "MATCHED_VARS" "REQUEST_COOKIES" "REQUEST_HEADERS"
    "RESPONSE_HEADERS" "ARGS_GET" "ARGS_POST" "ARGS_PATH"))

(def zero-variables
  '("FILES_COMBINED_SIZE" "URLENCODED_ERROR" "URI_PARSE_ERROR" "ARGUMENTS_LIMIT_REACHED"
    "FULL_REQUEST_LENGTH" "MULTIPART_DATA_AFTER" "MULTIPART_DUPLICATE_PART_HEADER"
    "MULTIPART_INVALID_QUOTING" "OUTBOUND_DATA_ERROR" "REQBODY_ERROR"
    "REQBODY_PROCESSOR_ERROR" "REQUEST_BODY_LENGTH" "DURATION"))

;; a new transaction's collections, by number; #f where Coraza has none
(def (make-variables id)
  (let* ((v (make-vector (vector-length variable-names) #f))
         (put! (lambda (name c) (vector-set! v (variable-index name) c)))
         (get (lambda (name) (vector-ref v (variable-index name)))))
    (for-each (lambda (name) (put! name (single ""))) single-variables)
    (for-each (lambda (name) (put! name (new-cmap))) map-variables)
    (put! "XML" (get "REQUEST_XML"))
    (put! "RULE" (computed #f))
    (for-each (lambda (name) (put! (string-append name "_NAMES") (make-names (get name))))
              '("MATCHED_VARS" "REQUEST_COOKIES" "REQUEST_HEADERS" "RESPONSE_HEADERS"
                "ARGS_GET" "ARGS_POST"))
    (put! "ARGS_COMBINED_SIZE" (make-size [(get "ARGS_GET") (get "ARGS_POST")]))
    (put! "ARGS" (make-concat [(get "ARGS_GET") (get "ARGS_POST") (get "ARGS_PATH")]))
    (put! "ARGS_NAMES" (make-concat [(get "ARGS_GET_NAMES") (get "ARGS_POST_NAMES")
                                     (make-names (get "ARGS_PATH"))]))
    (let (tx (get "TX"))
      (let loop ((i 0))
        (when (fx<= i 10)
          (cmap-set! tx (number->string i) [""])
          (loop (fx+ i 1)))))
    (for-each (lambda (name) (single-value-set! (get name) "0")) zero-variables)
    (single-value-set! (get "HIGHEST_SEVERITY") "255")
    (single-value-set! (get "UNIQUE_ID") id)
    v))

;;; Transactions
;; What stopped a transaction (or would have, detecting only): the rule, its action
;; ("deny", "drop", "redirect"...), the status and the action's data
(defstruct interruption (rule-id action status data) final: #t)

(defstruct transaction
  ((waf                   :- :t)        ; the rules and settings it runs under
   (id                    :- :string)   ; its UNIQUE_ID
   (variables             :- :vector)   ; its collections, by number
   (engine                :- :symbol)   ; on, detection-only or off
   (capture?              :- :boolean)  ; the rule being evaluated captures
   (last-phase            :- :fixnum)   ; the last phase evaluated, 0 before any
   (skip                  :- :fixnum)   ; rules left to skip
   (skip-after            :- :t)        ; the marker to skip to, or #f
   (allow                 :- :t)        ; #f, phase, request or all
   (remove-ids            :- :t)        ; rule ids removed by ctl: id -> #t
   (remove-ranges         :- :list)     ; rule id ranges removed by ctl: (low . high)s
   (remove-targets        :- :t)        ; variables removed from rules by ctl: id -> exceptions
   (interruption          :- :t)        ; #f, or what stopped it
   (detected              :- :t)        ; detecting only: #f, or what would have stopped it
   (matched               :- :list)     ; the rules that matched, newest first
   (cache                 :- :t)        ; transformed values for the phase being evaluated
   (audit?                :- :boolean)  ; a matching rule asked for the audit log
   (request-body-access?  :- :boolean)  ; ctl may change these
   (force-request-body?   :- :boolean)
   (response-body-access? :- :boolean)
   (data                  :- :t)        ; for whoever runs it
   (rule                  :- :t))       ; the rule being evaluated
  final: #t)

(def (new-transaction waf id engine
                       request-body-access?: (request-body-access? #t)
                       response-body-access?: (response-body-access? #f))
  => transaction
  (transaction waf id (make-variables id) engine #f 0 0 #f #f
               (make-table) [] (make-table) #f #f [] (make-table test: eq?) #f
               (and request-body-access? #t) #f (and response-body-access? #t) #f #f))

;; a transaction's collection, by variable number or name
(def (tx-variable (tx : transaction) v)
  => :t
  (vector-ref tx.variables (if (fixnum? v) v (variable-index v))))

(def (tx-single (tx : transaction) v)
  => :string
  (single-value (tx-variable tx v)))

(def (tx-single-set! (tx : transaction) v (value : :string))
  => :void
  (single-value-set! (tx-variable tx v) value))

(def (tx-map (tx : transaction) v)
  => (:- cmap)
  (tx-variable tx v))

;; TX:0 to TX:9, as operators capture them
(def (capture-field! (tx : transaction) (i : :fixnum) (value : :string))
  => :void
  (when (transaction-capture? tx)
    (cmap-set-index! (:- (tx-variable tx TX-var) cmap) (:- (vector-ref digits i) :string) 0 value)))

(def digits #("0" "1" "2" "3" "4" "5" "6" "7" "8" "9"))

(def (reset-captures! (tx : transaction))
  => :void
  (let (m (:- (tx-variable tx TX-var) cmap))
    (let loop ((i 0))
      (when (fx<= i 9)
        (cmap-set-index! m (:- (vector-ref digits i) :string) 0 "")
        (loop (fx+ i 1))))))

;;; Numbers
;; Go's strconv.Atoi: the number and #t, or 0 and #f; out of range, the nearest and #f
(def (go-atoi (s : :string))
  (let* ((n (string-length s))
         (sign (and (fx> n 0) (memv (string-ref s 0) '(#\+ #\-)) (string-ref s 0)))
         (start (if sign 1 0)))
    (if (fx<= n start)
      (values 0 #f)
      (let loop ((i start) (value 0))
        (if (fx< i n)
          (let (c (string-ref s i))
            (if (char<=? #\0 c #\9)
              (loop (fx+ i 1) (+ (* value 10) (fx- (char->integer c) 48)))
              (values 0 #f)))
          (let (value (if (eqv? sign #\-) (- value) value))
            (cond ((> value 9223372036854775807) (values 9223372036854775807 #f))
                  ((< value -9223372036854775808) (values -9223372036854775808 #f))
                  (else (values value #t)))))))))

;;; Macros
;; %{VARIABLE.key}: the variable's number, its key lowered, and the text it stands for
(defstruct macro-ref ((variable :- :fixnum) (key :- :string) (text :- :string)) final: #t)

(def (macro-char? c)
  (or (memv c '(#\[ #\] #\. #\_ #\-))
      (char<=? #\0 c #\9) (char<=? #\A c #\Z) (char<=? #\a c #\z)))

;; A macro: a string when it has nothing to expand, else a list of strings and macro-refs
(def (compile-macro (input : :string))
  (let ((n (string-length input))
        (out (open-output-string)))
    (let loop ((i 0) (tokens []) (in-macro? #f))
      (cond
       ((fx= i n)
        (let* ((rest (get-output-string out))
               (tokens (reverse (if (equal? rest "") tokens (cons rest tokens)))))
          (cond ((null? tokens) "")
                ((and (null? (cdr tokens)) (string? (car tokens))) (car tokens))
                (else tokens))))
       ((and (eqv? (string-ref input i) #\%) (fx< (fx+ i 1) n)
             (eqv? (string-ref input (fx+ i 1)) #\{))
        (let (text (get-output-string out))
          (set! out (open-output-string))
          (loop (fx+ i 2) (if (equal? text "") tokens (cons text tokens)) #t)))
       (in-macro?
        (let (c (string-ref input i))
          (cond
           ((eqv? c #\})
            (when (eqv? (string-ref input (fx- i 1)) #\.)
              (raise-bad-argument compile-macro "a variable's name" input))
            (let* ((text (get-output-string out))
                   (dot (string-index text #\.))
                   (name (if dot (substring text 0 dot) text))
                   (key (if dot (substring text (fx+ dot 1) (string-length text)) ""))
                   (v (variable-index name)))
              (unless v
                (raise-bad-argument compile-macro "a known variable" name))
              (set! out (open-output-string))
              (loop (fx+ i 1) (cons (macro-ref v (lowercase key) text) tokens) #f)))
           ((not (macro-char? c))
            (raise-bad-argument compile-macro "a well-formed variable" input))
           ((fx= (fx+ i 1) n)
            (raise-bad-argument compile-macro "closing braces" input))
           (else (write-char c out) (loop (fx+ i 1) tokens #t)))))
       (else
        (write-char (string-ref input i) out)
        (loop (fx+ i 1) tokens #f))))))

(def (string-index (s : :string) (c : :char))
  (let loop ((i 0))
    (cond ((fx= i (string-length s)) #f)
          ((eqv? (string-ref s i) c) i)
          (else (loop (fx+ i 1))))))

;; a compiled macro with nothing to expand
(def (macro-text? m) => :boolean (string? m))

(def (expand-ref (tx :- transaction) (r :- macro-ref))
  => (:- :string)
  (let (vs (collection-get (tx-variable tx r.variable) r.key))
    (if (pair? vs) (car vs) r.text)))

(def (expand-macro tx m)
  => (:- :string)
  (cond ((string? m) m)
        ((null? (cdr m))
         (let (t (car m)) (if (string? t) t (expand-ref tx t))))
        (else
         (apply string-append
                (map (lambda (t) (if (string? t) t (expand-ref tx t))) m)))))

;;; setvar
;; setvar:tx.key=value, setvar:!tx.key, setvar:tx.key=+N
(defstruct setvar ((remove? :- :boolean) (key :- :t) (value :- :t)) final: #t)

(def (compile-setvar (data : :string))
  => setvar
  (let* ((remove? (and (fx> (string-length data) 0) (eqv? (string-ref data 0) #\!)))
         (data (if remove? (substring data 1 (string-length data)) data))
         (eq (string-index data #\=))
         (name (if eq (substring data 0 eq) data))
         (value (if eq (substring data (fx+ eq 1) (string-length data)) ""))
         (dot (string-index name #\.))
         (collection (if dot (substring name 0 dot) name))
         (key (if dot (substring name (fx+ dot 1) (string-length name)) "")))
    (unless (equal? (string-upcase collection) "TX")
      (raise-bad-argument compile-setvar "the collection TX" data))
    (when (equal? (string-trim-spaces key) "")
      (raise-bad-argument compile-setvar "TX.{key}={value}" data))
    (setvar remove? (compile-macro key) (compile-macro value))))

(def (string-trim-spaces (s : :string))
  (let* ((n (string-length s))
         (start (let loop ((i 0))
                  (if (and (fx< i n) (char-whitespace? (string-ref s i))) (loop (fx+ i 1)) i)))
         (end (let loop ((i n))
                (if (and (fx> i start) (char-whitespace? (string-ref s (fx- i 1))))
                  (loop (fx- i 1)) i))))
    (substring s start end)))

(def (run-setvar! (tx : transaction) (s : setvar))
  => :void
  (let* ((m (:- (tx-variable tx TX-var) cmap))
         (key (lowercase (expand-macro tx (setvar-key s))))
         (value (expand-macro tx (setvar-value s))))
    (cond
     ((setvar-remove? s) (cmap-remove! m key))
     ((equal? value "") (cmap-set! m key [""]))
     ((memv (string-ref value 0) '(#\+ #\-))
      (let* ((rest (substring value 1 (string-length value)))
             (current (let (vs (cmap-get m key)) (if (pair? vs) (:- (car vs) :string) ""))))
        (let-values (((n ok?) (if (equal? rest "") (values 0 #t) (go-atoi rest))))
          (cond
           ((not ok?)
            (unless (and (fx>= (string-length rest) 3) (equal? (substring rest 0 3) "tx."))
              (cmap-set! m key [value])))
           (else
            (let-values (((c c-ok?) (if (equal? current "") (values 0 #t) (go-atoi current))))
              (when c-ok?
                (cmap-set! m key [(number->string (if (eqv? (string-ref value 0) #\+)
                                                     (+ c n) (- c n)))]))))))))
     (else (cmap-set! m key [value])))))
