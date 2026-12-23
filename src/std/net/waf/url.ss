;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Translated from Go's net/url (BSD): see NOTICE in this directory.
;;; Request URIs as Go's net/url (go1.27) reads and writes them: Coraza sees a request's URI
;;; through url.ParseRequestURI and URL.String, so the firewall must too
;;;
;;; Strings here are octet strings.
(import :std/net/address/parser)
(export (struct-out go-url)
        parse-request-uri go-url-string escaped-path
        go-unescape go-escape)

;; scheme (lowered), opaque, user (#f, or (name . password-or-#f)), host, path, raw-path,
;; force-query?, raw-query, omit-host?
(defstruct go-url
  ((scheme       :- :string)
   (opaque       :- :string)
   (user         :- :t)
   (host         :- :string)
   (path         :- :string)
   (raw-path     :- :string)
   (force-query? :- :boolean)
   (raw-query    :- :string)
   (omit-host?   :- :boolean))
  final: #t)

;;; Escaping
(def (octet (s :- :string) (i :- :fixnum)) => :fixnum (char->integer (string-ref s i)))

(def (alnum? (c :- :fixnum)) => :boolean
  (or (fx<= 97 c 122) (fx<= 65 c 90) (fx<= 48 c 57)))

(def (hex? (c :- :fixnum)) => :boolean
  (or (fx<= 48 c 57) (fx<= 97 c 102) (fx<= 65 c 70)))

(def (unhex (c :- :fixnum)) => :fixnum
  (cond ((fx<= 48 c 57) (fx- c 48))
        ((fx<= 97 c 102) (fx- c 87))
        (else (fx- c 55))))

;; Go's shouldEscape; mode is one of path, path-segment, host, zone, user-password,
;; query-component, fragment
(def (should-escape? (c :- :fixnum) mode)
  (cond
   ((alnum? c) #f)
   ((and (memq mode '(host zone))
         (memv c '(33 36 38 39 40 41 42 43 44 59 61 58 91 93 60 62 34)))
    #f)
   ((memv c '(45 95 46 126)) #f)                   ; - _ . ~
   ((memv c '(36 38 43 44 47 58 59 61 63 64))       ; $ & + , / : ; = ? @
    (case mode
      ((path) (fx= c 63))
      ((path-segment) (memv c '(47 59 44 63)))
      ((user-password) (memv c '(64 47 63 58)))
      ((query-component) #t)
      ((fragment) #f)
      (else #t)))
   ((and (eq? mode 'fragment) (memv c '(33 40 41 42))) #f)
   (else #t)))

;; Go's unescape: the text, or #f where Go gives an error
(def (go-unescape (s : :string) (mode : :symbol))
  => (Maybe :string)
  (let ((n (string-length s)))
    (let check ((i 0) (escapes 0) (plus? #f))
      (if (fx< i n)
        (let (c (octet s i))
          (cond
           ((fx= c 37)
            (cond
             ((or (fx>= (fx+ i 2) n) (not (hex? (octet s (fx+ i 1))))
                  (not (hex? (octet s (fx+ i 2)))))
              #f)
             ((and (eq? mode 'host) (fx< (unhex (octet s (fx+ i 1))) 8)
                   (not (string=? (substring s i (fx+ i 3)) "%25")))
              #f)
             ((and (eq? mode 'zone)
                   (let (v (fx+ (fx* 16 (unhex (octet s (fx+ i 1)))) (unhex (octet s (fx+ i 2)))))
                     (and (not (string=? (substring s i (fx+ i 3)) "%25"))
                          (not (fx= v 32))
                          (should-escape? v 'host))))
              #f)
             (else (check (fx+ i 3) (fx+ escapes 1) plus?))))
           ((fx= c 43) (check (fx+ i 1) escapes (eq? mode 'query-component)))
           ((and (memq mode '(host zone)) (fx< c 128) (should-escape? c mode)) #f)
           (else (check (fx+ i 1) escapes plus?))))
        (if (and (fx= escapes 0) (not plus?))
          s
          (let (out (open-output-string))
            (let loop ((i 0))
              (if (fx< i n)
                (let (c (octet s i))
                  (cond
                   ((fx= c 37)
                    (write-char (integer->char (fx+ (fx* 16 (unhex (octet s (fx+ i 1))))
                                                    (unhex (octet s (fx+ i 2)))))
                                out)
                    (loop (fx+ i 3)))
                   ((fx= c 43)
                    (write-char (if (eq? mode 'query-component) #\space #\+) out)
                    (loop (fx+ i 1)))
                   (else (write-char (string-ref s i) out) (loop (fx+ i 1)))))
                (get-output-string out)))))))))

(def upper-hex "0123456789ABCDEF")

(def (go-escape (s : :string) (mode : :symbol))
  => :string
  (let ((n (string-length s)))
    (if (let loop ((i 0))
          (and (fx< i n) (or (should-escape? (octet s i) mode) (loop (fx+ i 1)))))
      (let (out (open-output-string))
        (let loop ((i 0))
          (if (fx< i n)
            (let (c (octet s i))
              (cond ((and (fx= c 32) (eq? mode 'query-component)) (write-char #\+ out))
                    ((should-escape? c mode)
                     (write-char #\% out)
                     (write-char (string-ref upper-hex (fxarithmetic-shift-right c 4)) out)
                     (write-char (string-ref upper-hex (fxand c 15)) out))
                    (else (write-char (string-ref s i) out)))
              (loop (fx+ i 1)))
            (get-output-string out))))
      s)))

(def (valid-encoded? (s :- :string) mode) => :boolean
  (let ((n (string-length s)))
    (let loop ((i 0))
      (or (fx= i n)
          (let (c (octet s i))
            (and (or (memv c '(33 36 38 39 40 41 42 43 44 59 61 58 64 91 93 37))
                     (not (should-escape? c mode)))
                 (loop (fx+ i 1))))))))

;;; Parsing
(def (string-index-of (s :- :string) (c :- :char) (start 0))
  (let loop ((i start))
    (cond ((fx>= i (string-length s)) #f)
          ((eqv? (string-ref s i) c) i)
          (else (loop (fx+ i 1))))))

(def (string-last-index-of (s :- :string) (c :- :char))
  (let loop ((i (fx- (string-length s) 1)))
    (cond ((fx< i 0) #f)
          ((eqv? (string-ref s i) c) i)
          (else (loop (fx- i 1))))))

(def (prefix? (s :- :string) (p :- :string)) => :boolean
  (and (fx<= (string-length p) (string-length s))
       (string=? (substring s 0 (string-length p)) p)))

(def (ctl-byte? (s :- :string)) => :boolean
  (let loop ((i 0))
    (and (fx< i (string-length s))
         (let (c (octet s i))
           (or (fx< c 32) (fx= c 127) (loop (fx+ i 1)))))))

;; scheme and rest, or #f for "missing protocol scheme"
(def (get-scheme (s :- :string))
  (let ((n (string-length s)))
    (let loop ((i 0))
      (if (fx= i n)
        (values "" s)
        (let (c (octet s i))
          (cond
           ((or (fx<= 97 c 122) (fx<= 65 c 90)) (loop (fx+ i 1)))
           ((or (fx<= 48 c 57) (memv c '(43 45 46)))
            (if (fx= i 0) (values "" s) (loop (fx+ i 1))))
           ((fx= c 58)
            (if (fx= i 0) (values #f #f) (values (substring s 0 i) (substring s (fx+ i 1) n))))
           (else (values "" s))))))))

(def (valid-optional-port? (port :- :string)) => :boolean
  (or (string=? port "")
      (and (eqv? (string-ref port 0) #\:)
           (let loop ((i 1))
             (or (fx= i (string-length port))
                 (and (char<=? #\0 (string-ref port i) #\9) (loop (fx+ i 1))))))))

(def (parse-host (host :- :string))
  (let ((open (string-last-index-of host #\[)))
    (cond
     ((and open (fx> open 0)) #f)
     (open
      (let (close (string-last-index-of host #\]))
        (and close
             (let ((colon-port (substring host (fx+ close 1) (string-length host)))
                   (hostname (substring host 1 close)))
               (and (valid-optional-port? colon-port)
                    (let* ((zone (let loop ((i 0))
                                   (cond ((fx> (fx+ i 3) (string-length hostname)) #f)
                                         ((string=? (substring hostname i (fx+ i 3)) "%25") i)
                                         (else (loop (fx+ i 1))))))
                           (name (if zone
                                   (let ((h (go-unescape (substring hostname 0 zone) 'host))
                                         (z (go-unescape (substring hostname zone
                                                                    (string-length hostname))
                                                         'zone)))
                                     (and h z (string-append h z)))
                                   (go-unescape hostname 'host)))
                           (port (go-unescape colon-port 'host)))
                      (and name port
                           (not (string-index-of name #\.))
                           (with-catch (lambda (e) #f)
                                       (lambda ()
                                         (parse-ip6-address
                                          (if zone (substring name 0 zone) name))
                                         #t))
                           (string-append "[" name "]" port))))))))
     (else
      (let (colon (string-index-of host #\:))
        (and (or (not colon)
                 (valid-optional-port? (substring host colon (string-length host))))
             (go-unescape host 'host)))))))

(def (valid-userinfo? (s :- :string)) => :boolean
  (let loop ((i 0))
    (or (fx= i (string-length s))
        (let (c (octet s i))
          (and (or (alnum? c) (memv c '(45 46 95 58 126 33 36 38 39 40 41 42 43 44 59 61 37 64)))
               (loop (fx+ i 1)))))))

;; user and host, or #f for #f
(def (parse-authority (authority :- :string))
  (let* ((at (string-last-index-of authority #\@))
         (host (parse-host (if at (substring authority (fx+ at 1) (string-length authority))
                               authority))))
    (cond
     ((not host) (values #f #f))
     ((not at) (values #f host))
     (else
      (let (userinfo (substring authority 0 at))
        (if (not (valid-userinfo? userinfo))
          (values #f #f)
          (let* ((colon (string-index-of userinfo #\:))
                 (name (go-unescape (if colon (substring userinfo 0 colon) userinfo)
                                    'user-password))
                 (password (and colon (go-unescape (substring userinfo (fx+ colon 1)
                                                              (string-length userinfo))
                                                   'user-password))))
            (if (and name (or (not colon) password))
              (values (cons name password) host)
              (values #f #f)))))))))

;; Go's url.ParseRequestURI: a go-url, or #f where Go gives an error
(def (parse-request-uri (raw : :string))
  => (Maybe go-url)
  (cond
   ((ctl-byte? raw) #f)
   ((string=? raw "") #f)
   ((string=? raw "*") (go-url "" "" #f "" "*" "" #f "" #f))
   (else
    (let-values (((scheme rest) (get-scheme raw)))
      (and scheme
           (let* ((scheme (string-downcase scheme))
                  (count (let loop ((i 0) (k 0))
                           (cond ((fx= i (string-length rest)) k)
                                 ((eqv? (string-ref rest i) #\?) (loop (fx+ i 1) (fx+ k 1)))
                                 (else (loop (fx+ i 1) k)))))
                  (force? (and (fx> (string-length rest) 0)
                               (eqv? (string-ref rest (fx- (string-length rest) 1)) #\?)
                               (fx= count 1)))
                  (q (and (not force?) (string-index-of rest #\?)))
                  (query (if q (substring rest (fx+ q 1) (string-length rest)) ""))
                  (rest (cond (force? (substring rest 0 (fx- (string-length rest) 1)))
                              (q (substring rest 0 q))
                              (else rest))))
             (cond
              ((not (prefix? rest "/"))
               (and (not (string=? scheme ""))
                    (go-url scheme rest #f "" "" "" force? query #f)))
              ((and (not (string=? scheme "")) (prefix? rest "//"))
               (let* ((authority (substring rest 2 (string-length rest)))
                      (slash (string-index-of authority #\/))
                      (path (if slash (substring authority slash (string-length authority)) ""))
                      (authority (if slash (substring authority 0 slash) authority)))
                 (let-values (((user host) (parse-authority authority)))
                   (and host (with-path scheme user host path force? query #f)))))
              (else
               (with-path scheme #f "" rest force? query (not (string=? scheme "")))))))))))

(def (with-path scheme user host p force? query omit-host?)
  (let (path (go-unescape p 'path))
    (and path
         (go-url scheme "" user host path (if (string=? (go-escape path 'path) p) "" p)
                 force? query omit-host?))))

;;; Writing
(def (escaped-path (u : go-url))
  => :string
  (let ((raw (go-url-raw-path u)) (path (go-url-path u)))
    (cond ((and (not (string=? raw "")) (valid-encoded? raw 'path)
                (equal? (go-unescape raw 'path) path))
           raw)
          ((string=? path "*") "*")
          (else (go-escape path 'path)))))

;; URL.String
(def (go-url-string (u : go-url))
  => :string
  (let ((parts []) (scheme (go-url-scheme u)) (host (go-url-host u)) (user (go-url-user u)))
    (def (emit! s) (set! parts (cons s parts)))
    (unless (string=? scheme "")
      (emit! scheme) (emit! ":"))
    (if (not (string=? (go-url-opaque u) ""))
      (emit! (go-url-opaque u))
      (begin
        (when (or (not (string=? scheme "")) (not (string=? host "")) user)
          (unless (and (go-url-omit-host? u) (string=? host "") (not user))
            (when (or (not (string=? host "")) (not (string=? (go-url-path u) "")) user)
              (emit! "//"))
            (when user
              (emit! (go-escape (car user) 'user-password))
              (when (cdr user)
                (emit! ":")
                (emit! (go-escape (cdr user) 'user-password)))
              (emit! "@"))
            (unless (string=? host "")
              (emit! (go-escape host 'host)))))
        (let* ((path (escaped-path u))
               (path (if (and (go-url-omit-host? u) (string=? host "") (not user)
                              (prefix? path "//"))
                       (begin (emit! "%2F") (substring path 1 (string-length path)))
                       path)))
          (when (and (not (string=? path "")) (not (eqv? (string-ref path 0) #\/))
                     (not (string=? host "")))
            (emit! "/"))
          (when (andmap (lambda (p) (string=? p "")) parts)
            (let* ((slash (string-index-of path #\/))
                   (segment (if slash (substring path 0 slash) path)))
              (when (string-index-of segment #\:)
                (emit! "./"))))
          (emit! path))))
    (when (or (go-url-force-query? u) (not (string=? (go-url-raw-query u) "")))
      (emit! "?")
      (emit! (go-url-raw-query u)))
    (apply string-append (reverse parts))))
