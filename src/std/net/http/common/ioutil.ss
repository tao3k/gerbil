;;; -*- Gerbil -*-
;;; © vyzo
;;; HTTP io utilities
(export #t)
(import :std/cache
        :std/error
        :std/io
        :std/iter
        :std/net/url
        :std/sync/spinlock)

(def max-status-line-length 256)
(def max-request-line-length 1024)
(def max-headers-length 32768)

(defrule (@int char)
  (@eval (char->integer char)))

(def (consume-newline! (reader : BufferedReader))
  (consume-next-token! reader (@int #\return))
  (consume-next-token! reader (@int #\newline)))

(def (consume-next-token! (reader : BufferedReader) (token : :fixnum))
  (let (next (reader.read-u8))
    (when (eof-object? next)
      (raise-premature-end-of-input consume-next-token!))
    (unless (eq? next token)
      (raise-io-error consume-next-token! "unexpected token"
                      token: next expected: token))))

(defsyntax-case write-char->u8 ()
  ((_ writer char)
   (with-identifier (writer.write-u8 #'writer #'writer ".write-u8")
     #'(writer.write-u8 (@int char)))))

(defrule (write-newline! writer)
  (begin
    (write-char->u8 writer #\return)
    (write-char->u8 writer #\newline)))

(defrule (write-space! writer)
  (write-char->u8 writer #\space))

(defrule (write-colon! writer)
  (write-char->u8 writer #\:))

;; each character as its octet, in one write (a call per octet costs more than the copy)
(def (write-string! (writer : BufferedWriter)
                    (str    : :string))
  => :void
  (let* ((n (string-length str))
         (octets (make-u8vector n)))
    (fill-octets! octets 0 str)
    (writer.write octets 0 n)
    (void)))

(def (fill-octets! (octets :- :u8vector) (at :- :fixnum) (str :- :string))
  => :fixnum
  (let ((n (string-length str)))
    (let loop ((i 0 :- :fixnum))
      (if (fx< i n)
        (begin
          (u8vector-set! octets (fx+ at i) (char->integer (string-ref str i)))
          (loop (fx1+ i)))
        (fx+ at n)))))

(def (write-request-line! (writer : BufferedWriter)
                          (url    : URL)
                          (method : :string)
                          (proto  : :string := "HTTP/1.1"))
  => :void
  (write-string! writer method)
  (write-space! writer)
  (write-string! writer url.path)
  (when url.query
    (writer.write-u8 (@int #\?))
    (write-string! writer url.query))
  (write-space! writer)
  (write-string! writer proto)
  (write-newline! writer))

;; Protocol errors are distinct from EOF, limits and transport failures.
(deferror-class (HTTPInputError IOError) ())
;; A head line longer than the reader allows: the client's error, which a
;; server answers (414 for its request line, 431 for its fields).
(deferror-class (HeadTooLong HTTPInputError) ())
(defraise/context (raise-head-too-long where message irritants ...)
  (HeadTooLong message irritants: [irritants ...]))
(deferror-class (MalformedRequestLine HTTPInputError) ())
(defraise/context (raise-malformed-request-line where message irritants ...)
  (MalformedRequestLine message irritants: [irritants ...]))

(def standard-methods
  (hash ("GET" #t) ("HEAD" #t) ("POST" #t) ("PUT" #t) ("DELETE" #t)
        ("CONNECT" #t) ("OPTIONS" #t) ("TRACE" #t) ("PATCH" #t)))

;; One workspace serves the start line and every field. Only the returned
;; strings escape the parser. Grow for an unusually long line or field.
(defstruct head-buffer ((text :- :string))
  final: #t)

(defconst initial-head-buffer-size 256)
(defconst max-cached-head-buffer-size 1024)

(def (new-head-buffer) => head-buffer
  (head-buffer (make-string initial-head-buffer-size)))

;; Keep idle workspaces small after a connection with unusually long fields.
(def head-buffer-cache
  (ObjectCache '/net/http/head-buffer (SpinLock) [] 0 DEFAULT-OBJECT-CACHE-SIZE
               new-head-buffer
               (lambda ((buffer :- head-buffer))
                 (when (fx> (string-length buffer.text) max-cached-head-buffer-size)
                   (string-shrink! buffer.text max-cached-head-buffer-size)))))

(global-cache-register! head-buffer-cache)

(def (head-buffer-cache.get) => head-buffer
  (:- (object-cache-get head-buffer-cache) head-buffer))

(def (head-buffer-cache.put! (buffer : head-buffer)) => :void
  (object-cache-put! head-buffer-cache buffer))

(def (grow-head-buffer! (buffer : head-buffer))
  => :void
  (let* ((old buffer.text)
         (size (string-length old))
         (new (make-string (max 1 (* 2 size)))))
    (substring-move! old 0 size new 0)
    (set! buffer.text new)))

(defrule (head-buffer-put! buffer index char)
  (using (buf buffer :- head-buffer)
    (when (fx= index (string-length buf.text))
      (grow-head-buffer! buf))
    (string-set! buf.text index char)))

(def header-name-characters
  (string->list "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz!#$%&'*+-.^_`|~"))

;; One table lookup both validates a token octet and folds its ASCII case.
(def (header-name-table (fold-case : (Fn (:char) :char)))
  => (Vector (Maybe :char))
  (let (table (make-vector 256 #f))
    (for (ch header-name-characters)
      (vector-set! table (char->integer ch) (fold-case ch)))
    table))

(def header-uppercase (header-name-table char-upcase))
(def header-lowercase (header-name-table char-downcase))

;; RFC 9112 section 3: token SP nonempty-target SP HTTP/DIGIT.DIGIT.
(def (read-request-line! (reader : BufferedReader)
                         (count  : (Box :fixnum))
                         (buffer : head-buffer := (new-head-buffer))
                         (target-octets? : :boolean := #f))
  => (Values :string :string :string)
  (let* ((end (read-head-line! reader count buffer))
         (line buffer.text)
         (method-end (string-index line #\space 0 end))
         (version-start (fx- end 8))
         (target-end (fx1- version-start)))
    (def (invalid!)
      (raise-malformed-request-line read-request-line! "invalid request line"
                                    (substring line 0 end)))
    (unless (and method-end (fx> method-end 0)
                 (fx< (fx1+ method-end) target-end)
                 (char=? (string-ref line target-end) #\space))
      (invalid!))
    (let ((method (substring line 0 method-end))
          (proto (substring line version-start end)))
      (unless (and (let loop ((i 0 :- :fixnum))
                     (or (fx= i method-end)
                         (and (vector-ref header-lowercase (char->integer (string-ref line i)))
                              (loop (fx1+ i)))))
                   (let loop ((i (fx1+ method-end) :- :fixnum))
                     (or (fx= i target-end)
                         (and (let (c (char->integer (string-ref line i)))
                                (or (fx< 32 c 127) (and target-octets? (fx> c 127))))
                              (loop (fx1+ i)))))
                   (or (equal? proto "HTTP/1.1")
                       (equal? proto "HTTP/1.0")
                       (and (string-prefix? "HTTP/" proto)
                            (char<=? #\0 (string-ref proto 5) #\9)
                            (char=? (string-ref proto 6) #\.)
                            (char<=? #\0 (string-ref proto 7) #\9))))
        (invalid!))
      (values method (substring line (fx1+ method-end) target-end) proto))))

(def (write-status-line! (writer : BufferedWriter)
                         (proto  : :string)
                         (status : :fixnum)
                         (text   : :string))
  (write-string! writer proto)
  (write-space! writer)
  (write-string! writer (number->string status))
  (write-space! writer)
  (write-string! writer text)
  (write-newline! writer))

(def (read-status-line! (reader : BufferedReader)
                        (count  : (Box :fixnum))
                        (buffer : head-buffer := (new-head-buffer)))
  => (Values :number :string)
  (let* ((line   (read-line! reader count buffer))
         (space1 (string-index line #\space))
         (space2 (and space1
                      (string-index line #\space (fx1+ space1))))
         (status (and space2
                      (string->number
                       (substring line (fx1+ space1) space2)))))
    (unless status
      (raise-io-error read-status-line! "no status code"
                      line: line))
    (values status line)))

;; Head line-ending syntax errors are distinct from EOF, limits and transport failures.
(deferror-class (MalformedLineEnding HTTPInputError) ())
(defraise/context (raise-malformed-line-ending where message irritants ...)
  (MalformedLineEnding message irritants: [irritants ...]))

;; A CR can end a head line only when followed by LF, even across reader fills.
(def (consume-line-feed! (reader : BufferedReader))
  => :void
  (let (next (reader.read-u8))
    (when (eof-object? next)
      (raise-premature-end-of-input consume-line-feed!))
    (unless (eq? next (@int #\newline))
      (raise-malformed-line-ending consume-line-feed! "expected LF after CR" next))))

(def (read-line! (reader : BufferedReader)
                 (count  : (Box :fixnum))
                 (buffer : head-buffer := (new-head-buffer)))
  => :string
  (let (end (read-head-line! reader count buffer))
    (substring buffer.text 0 end)))

(def (read-head-line! (reader : BufferedReader)
                      (count  : (Box :fixnum))
                      (buffer : head-buffer))
  => :fixnum
  (let loop ((i 0 :- :fixnum))
    (let (next (reader.read-u8))
      (cond
       ((eof-object? next)
        (raise-premature-end-of-input read-status-line!))
       ((fx<= (:- (##unbox count) :fixnum) 0)
        (raise-head-too-long read-line! "maximum length exceeded"))
       ((eq? next (@int #\return))
        (consume-line-feed! reader)
        i)
       ((eq? next (@int #\newline))
        (raise-malformed-line-ending read-line! "LF without CR"))
       (else
        (set! (box count) (fx1- (:- (##unbox count) :fixnum)))
        (head-buffer-put! buffer i (integer->char next))
        (loop (fx1+ i)))))))

;; Only complete fields enter this fresh list. Reverse once to restore wire order.
(def (read-headers! (reader : BufferedReader)
                    (count  : (Box :fixnum))
                    (buffer : head-buffer := (new-head-buffer)))
  => (:- (AList :string :string))
  (let loop ((result [] :- (AList :string :string)))
    (let (next (read-header! reader count buffer))
      (if next
        (loop (cons next result))
        (reverse! result)))))

;; Distinguish invalid field names from transport failures at the server's head boundary.
(deferror-class (MalformedHeaderName HTTPInputError) ())
(defraise/context (raise-malformed-header-name where message irritants ...)
  (MalformedHeaderName message irritants: [irritants ...]))

;; Invalid field-value octets are protocol errors, not reader failures.
(deferror-class (MalformedHeaderValue HTTPInputError) ())
(defraise/context (raise-malformed-header-value where message irritants ...)
  (MalformedHeaderValue message irritants: [irritants ...]))

;; Preserve field order and occurrences; canonicalize names for shared client/server lookup.
;; Only leading/trailing SP and HTAB are optional whitespace (RFC 9110 section 5.5).
(def (read-header! (reader : BufferedReader)
                   (count  : (Box :fixnum))
                   (buffer : head-buffer := (new-head-buffer)))
  => (:- (Maybe (Pair :string :string)))
  (def (read-value! (i :- :fixnum) (end :- :fixnum))
    => :string
    (let (next (reader.read-u8))
      (cond
       ((eof-object? next)
        (raise-premature-end-of-input read-header!))
       ((fx<= (:- (##unbox count) :fixnum) 0)
        (raise-head-too-long read-line! "maximum length exceeded"))
       ((eq? next (@int #\return))
        (consume-line-feed! reader)
        (substring buffer.text 0 end))
       ((eq? next (@int #\newline))
        (raise-malformed-line-ending read-header! "LF without CR"))
       (else
        (set! (box count) (fx1- (:- (##unbox count) :fixnum)))
        (cond
         ((or (eq? next (@int #\space)) (eq? next (@int #\tab)))
          (if (fxzero? i)
            (read-value! 0 0)
            (begin
              (head-buffer-put! buffer i (integer->char next))
              (read-value! (fx1+ i) end))))
         ((and (fx>= next 32) (not (fx= next 127)))
          (head-buffer-put! buffer i (integer->char next))
          (read-value! (fx1+ i) (fx1+ i)))
         (else
          (raise-malformed-header-value read-header! "invalid header value" next)))))))
  (let read-name ((i 0 :- :fixnum) (table header-uppercase :- (Vector (Maybe :char))))
    (let (next (reader.read-u8))
      (cond
       ((eof-object? next)
        (raise-premature-end-of-input read-header!))
       ((fx<= (:- (##unbox count) :fixnum) 0)
        (raise-head-too-long read-line! "maximum length exceeded"))
       ((vector-ref table next)
        => (lambda (ch)
             (set! (box count) (fx1- (:- (##unbox count) :fixnum)))
             (head-buffer-put! buffer i ch)
             (read-name (fx1+ i) (if (eq? ch #\-) header-uppercase header-lowercase))))
       ((eq? next (@int #\:))
        (set! (box count) (fx1- (:- (##unbox count) :fixnum)))
        (when (fxzero? i)
          (raise-malformed-header-name read-header! "empty header name"))
        (let (key (substring buffer.text 0 i))
          (cons key (read-value! 0 0))))
       ((eq? next (@int #\return))
        (set! (box count) (fx- (:- (##unbox count) :fixnum) 2))
        (unless (fxzero? i)
          (raise-malformed-header-name read-header! "incomplete header name"))
        (consume-line-feed! reader)
        #f)
       (else
        (raise-malformed-header-name read-header! "invalid header name" next))))))

(def (write-headers! (writer  : BufferedWriter)
                     (headers : (AList :string :string)))
  => :void
  (for ([k . v] (in-list headers))
    (__write-header! writer k v)))

(def (write-header! (writer : BufferedWriter)
                    (head   : :string)
                    (value  : :string))
  => :void
  (let* ((hn (string-length head))
         (n (fx+ hn (string-length value) 4))
         (octets (make-u8vector n))
         (at (fill-octets! octets 0 head)))
    (u8vector-set! octets at 58)          ; :
    (u8vector-set! octets (fx1+ at) 32)   ; space
    (let (at (fill-octets! octets (fx+ at 2) value))
      (u8vector-set! octets at 13)
      (u8vector-set! octets (fx1+ at) 10))
    (writer.write octets 0 n)
    (void)))
