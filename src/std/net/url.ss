;;; -*- Gerbil -*-
;;; © vyzo
;;; URLs
(export (struct-out URL)
        URL-relative
        URL-with-query
        URL-from-components
        as-url
        url-rx
        url-path-rx)
(import :std/error
        :std/net/address
        :std/net/address/parser
        :std/net/uri
        :std/text/pregexp)

(defstruct URL
  ((string   :  :string)
   (address  :  Address)
   (proto    :  :string)
   (host     :  :string)
   (path     :  :string)
   (query    :? :string))
  print: (string)
  equal: (string)
  final: #t
  constructor: :init!)

(def url-rx
  (pregexp "^(?:([a-z]+(?=://))://)?([a-zA-Z0-9][^/?#:]*(?::[0-9]+)?)(/(?:[^/?#][^?#]*)?)?(?:[?]([^#]+))?(?:#.*)?$"))
(def url-path-rx
  (pregexp "^([^?#]*)(?:[?]([^#]*))?(?:#.*)?$"))

(def (url-alnum-code? (c :- :fixnum))
  => :boolean
  (or (and (fx>= c 97) (fx<= c 122))
      (and (fx>= c 65) (fx<= c 90))
      (and (fx>= c 48) (fx<= c 57))))

;; Zero-regex LL(1) scanner matching `url-rx` with exact group & rejection parity.
;; Returns (values ok? proto host path query).
(def (parse-url-string (str : :string))
  => :values
  (let ((len (string-length str)))
    (if (fx= len 0)
      (values #f #f #f #f #f)
      ;; 1. Optional proto: ^([a-z]+)://
      (let-values (((proto pos)
                    (let ploop ((i 0 :- :fixnum))
                      (if (fx< i len)
                        (let ((c (##char->integer (##string-ref str i))))
                          (if (if (fx= i 0)
                                (or (and (fx>= c 97) (fx<= c 122))
                                    (and (fx>= c 65) (fx<= c 90)))
                                (or (and (fx>= c 97) (fx<= c 122))
                                    (and (fx>= c 65) (fx<= c 90))
                                    (and (fx>= c 48) (fx<= c 57))
                                    (fx= c 43) (fx= c 45) (fx= c 46)))
                            (ploop (fx+ i 1))
                            (if (and (fx> i 0)
                                     (fx<= (fx+ i 3) len)
                                     (fx= c 58) ; #\:
                                     (eq? (##string-ref str (fx+ i 1)) #\/)
                                     (eq? (##string-ref str (fx+ i 2)) #\/))
                              (let* ((s (substring str 0 i))
                                     (out (make-string i)))
                                (let dlp ((k 0 :- :fixnum))
                                  (when (fx< k i)
                                    (let ((ch (##char->integer (##string-ref s k))))
                                      (##string-set! out k
                                                     (##integer->char
                                                      (if (and (fx>= ch 65) (fx<= ch 90))
                                                        (fx+ ch 32)
                                                        ch))))
                                    (dlp (fx+ k 1))))
                                (values out (fx+ i 3)))
                              (values #f 0))))
                        (values #f 0)))))
        ;; 2. Required host: either bracketed IPv6 `[...]` or `[a-zA-Z0-9][^/?#:]*`, optional `:[0-9]+`
        (cond
         ((fx>= pos len)
          (values #f #f #f #f #f))
         ((eq? (##string-ref str pos) #\[)
          (let ((hstart pos))
            (let bloop ((i (fx+ pos 1) :- :fixnum))
              (if (fx< i len)
                (let ((c (##string-ref str i)))
                  (cond
                   ((eq? c #\])
                    (let ((after (fx+ i 1)))
                      (cond
                       ((fx= after len)
                        (values #t proto (substring str hstart len) #f #f))
                       ((or (eq? (##string-ref str after) #\/)
                            (eq? (##string-ref str after) #\?)
                            (eq? (##string-ref str after) #\#))
                        (parse-url-tail str len proto (substring str hstart after) after))
                       ((eq? (##string-ref str after) #\:)
                        (let ((dstart (fx+ after 1)))
                          (if (and (fx< dstart len)
                                   (let ((dc (##char->integer (##string-ref str dstart))))
                                     (and (fx>= dc 48) (fx<= dc 57))))
                            (let dloop ((j (fx+ dstart 1) :- :fixnum))
                              (if (fx< j len)
                                (let ((c2 (##char->integer (##string-ref str j))))
                                  (if (and (fx>= c2 48) (fx<= c2 57))
                                    (dloop (fx+ j 1))
                                    (parse-url-tail str len proto (substring str hstart j) j)))
                                (values #t proto (substring str hstart len) #f #f)))
                            (values #f #f #f #f #f))))
                       (else
                        (values #f #f #f #f #f)))))
                   ((or (eq? c #\/) (eq? c #\?) (eq? c #\#) (eq? c #\[))
                    (values #f #f #f #f #f))
                   (else
                    (bloop (fx+ i 1)))))
                (values #f #f #f #f #f)))))
         ((not (url-alnum-code? (##char->integer (##string-ref str pos))))
          (values #f #f #f #f #f))
         (else
          (let ((hstart pos))
            (let hloop ((i (fx+ pos 1) :- :fixnum))
              (if (fx< i len)
                (let ((c (##string-ref str i)))
                  (cond
                   ((or (eq? c #\/) (eq? c #\?) (eq? c #\#))
                    (parse-url-tail str len proto (substring str hstart i) i))
                   ((eq? c #\:)
                    ;; Optional :[0-9]+ must have >= 1 ASCII digit
                    (let ((dstart (fx+ i 1)))
                      (if (fx< dstart len)
                        (let ((dc (##char->integer (##string-ref str dstart))))
                          (if (and (fx>= dc 48) (fx<= dc 57))
                            (let dloop ((j (fx+ dstart 1) :- :fixnum))
                              (if (fx< j len)
                                (let ((c2 (##char->integer (##string-ref str j))))
                                  (if (and (fx>= c2 48) (fx<= c2 57))
                                    (dloop (fx+ j 1))
                                    (parse-url-tail str len proto (substring str hstart j) j)))
                                (values #t proto (if (fx= hstart 0) str (substring str hstart len)) #f #f)))
                            (values #f #f #f #f #f)))
                        (values #f #f #f #f #f))))
                   (else
                    (hloop (fx+ i 1)))))
                (values #t proto (if (fx= hstart 0) str (substring str hstart len)) #f #f))))))))))

(def (parse-url-tail (str : :string) (len : :fixnum) proto (host : :string) (pos : :fixnum))
  => :values
  ;; 3. Optional path: (/(?:[^/?#][^?#]*)?)?
  (let-values (((path-ok? path pos)
                (if (and (fx< pos len) (eq? (##string-ref str pos) #\/))
                  (let ((pstart pos)
                        (next (fx+ pos 1)))
                    (if (fx< next len)
                      (let ((c1 (##string-ref str next)))
                        (cond
                         ((eq? c1 #\/)
                          ;; `[^/?#]` forbids immediate `//` after host
                          (values #f #f pos))
                         ((or (eq? c1 #\?) (eq? c1 #\#))
                          (values #t "/" next))
                         (else
                          (let ploop ((i (fx+ next 1) :- :fixnum))
                            (if (fx< i len)
                              (let ((c (##string-ref str i)))
                                (if (or (eq? c #\?) (eq? c #\#))
                                  (values #t (substring str pstart i) i)
                                  (ploop (fx+ i 1))))
                              (values #t (substring str pstart len) len))))))
                      (values #t "/" next)))
                  (values #t #f pos))))
    (if (not path-ok?)
      (values #f #f #f #f #f)
      ;; 4. Optional query: (?:[?]([^#]+))?
      (let-values (((query-ok? query pos)
                    (if (and (fx< pos len) (eq? (##string-ref str pos) #\?))
                      (let ((qstart (fx+ pos 1)))
                        (let qloop ((i qstart :- :fixnum))
                          (if (fx< i len)
                            (if (eq? (##string-ref str i) #\#)
                              (if (fx> i qstart)
                                (values #t (substring str qstart i) i)
                                (values #f #f pos))
                              (qloop (fx+ i 1)))
                            (if (fx> len qstart)
                              (values #t (substring str qstart len) len)
                              (values #f #f pos)))))
                      (values #t #f pos))))
        (if (not query-ok?)
          (values #f #f #f #f #f)
          ;; 5. Optional fragment: (?:#.*)?$  (`.` in pregexp excludes #\newline)
          (cond
           ((fx= pos len)
            (values #t proto host path query))
           ((eq? (##string-ref str pos) #\#)
            (let floop ((i (fx+ pos 1) :- :fixnum))
              (if (fx< i len)
                (if (eq? (##string-ref str i) #\newline)
                  (values #f #f #f #f #f)
                  (floop (fx+ i 1)))
                (values #t proto host path query))))
           (else
            (values #f #f #f #f #f))))))))

(defmethod {:init! URL}
  (lambda (self (str : :string))
    (let-values (((ok? proto host path query) (parse-url-string str)))
      (if ok?
        (begin
          (set! self.proto (or proto "https"))
          (set! self.host host)
          (let (address (url-host->address host self.proto))
            (set! self.address address))
          ;; TODO validation would be nice but maybe expensive
          (set! self.path (or path "/"))
          (set! self.query query)
          (set! self.string
            (if query
              (string-append self.proto "://" self.host self.path
                             "?" query)
              (string-append self.proto "://" self.host self.path))))
        (raise-bad-argument URL "malformed url" str)))))

(def (url-has-scheme-prefix? (str : :string))
  => :boolean
  (let ((len (string-length str)))
    (and (fx>= len 4)
         (let ((c0 (##char->integer (##string-ref str 0))))
           (and (or (and (fx>= c0 97) (fx<= c0 122))
                    (and (fx>= c0 65) (fx<= c0 90)))
                (let loop ((i 1 :- :fixnum))
                  (if (fx< i len)
                    (let ((c (##char->integer (##string-ref str i))))
                      (cond
                       ((or (and (fx>= c 97) (fx<= c 122))
                            (and (fx>= c 65) (fx<= c 90))
                            (and (fx>= c 48) (fx<= c 57))
                            (fx= c 43) (fx= c 45) (fx= c 46))
                        (loop (fx+ i 1)))
                       ((and (fx= c 58)
                             (fx<= (fx+ i 3) len)
                             (eq? (##string-ref str (fx+ i 1)) #\/)
                             (eq? (##string-ref str (fx+ i 2)) #\/))
                        #t)
                       (else #f)))
                    #f)))))))

(def (URL-relative (str : :string) (rel : URL))
  => URL
  (cond
   ((url-has-scheme-prefix? str)
    ;; absolute URL with RFC 3986 scheme prefix
    (URL str))
   ((and (fx>= (string-length str) 2)
         (eq? (##string-ref str 0) #\/)
         (eq? (##string-ref str 1) #\/))
    ;; protocol-relative authority URL (`//host/path`)
    (URL (string-append rel.proto ":" str)))
   (else
    (using (url (##structure-copy rel) :- URL)
      (def (update! (path :- :string) (query :- :string))
        (set! url.path path)
        (set! url.query query)
        (set! url.string
          (if query
            (string-append url.proto "://" url.host url.path "?" query)
            (string-append url.proto "://" url.host url.path))))

      (cond
       ((string-empty? str)
        ;; root
        (update! "/" #f))
       ((eq? (##string-ref str 0) #\/)
        ;; absolute path
        (let ((values path query)
              (split-url-path str))
          (update! path query)))
       ((eq? (##string-ref str 0) #\?)
        ;; RFC 3986 section 5.2.2: query-only reference preserves base path
        (let ((values _ query)
              (split-url-path str))
          (update! url.path query)))
       ((eq? (##string-ref str 0) #\#)
        ;; RFC 3986 section 5.2.2: fragment-only reference preserves base path and query
        (void))
       (else
        ;; relative path
        (let* ((slash (string-rindex url.path #\/))
               (base  (if slash (substring url.path 0 (fx+ slash 1)) "/"))
               ((values path query)
                (split-url-path str))
               (path (string-append base path)))
          (update! path query))))

      url))))

(defrules try-parse-address (=> else)
  ((_ (else fail)) fail)
  ((_ (try-parse => to-address) . rest)
   (try (to-address try-parse)
        (catch (e)
          (try-parse-address . rest)))))

(def (url-host->address (host : :string) (proto : :string))
  => Address
  (cond
   ((and (fx>= (string-length host) 2)
         (eq? (##string-ref host 0) #\[))
    (let* ((len (string-length host))
           (rb (string-index host #\])))
      (unless rb
        (raise-bad-argument url-host->address "url host" host))
      (let ((ip6 (string->ip6-address (substring host 1 rb))))
        (cond
         ((fx= (fx+ rb 1) len)
          (InetAddress ip6 (default-protocol-port proto)))
         ((and (fx< (fx+ rb 2) len)
               (eq? (##string-ref host (fx+ rb 1)) #\:))
          (let ((port (parse-port-substring host (fx+ rb 2) len)))
            (if (and port (fx>= port 0) (fx<= port 65535))
              (InetAddress ip6 port)
              (raise-bad-argument url-host->address "url port" host port))))
         (else
          (raise-bad-argument url-host->address "url host" host))))))
   ((ip4-address-dotted-quad? host)
    (InetAddress (string->ip4-address host)
                 (default-protocol-port proto)))
   ((let ((colon (string-rindex host #\:)))
      (and colon (ip4-address-dotted-quad? (substring host 0 colon))))
    (string->inet4-address host))
   ((dns-host-string? host)
    (DNSAddress host (default-protocol-port proto)))
   (else
    (try-parse-address
     ((string->dns-address host) => identity)
     ((string->inet4-address host) => identity)
     ((string->inet6-address host) => identity)
     ((string->ip6-address host)
      => (lambda (ip6addr)
           (InetAddress ip6addr (default-protocol-port proto))))
     (else
      (raise-bad-argument url-host->address "url host" host))))))

(def (default-protocol-port proto)
  (cond
   ((string=? proto "https") 443)
   ((string=? proto "http")  80)
   ((string=? proto "wss")   443)
   ((string=? proto "ws")    80)
   ((hash-get __default-ports proto))
   (else
    (raise-bad-argument default-protocol-port "no default port for proto" proto))))

(def __default-ports
  ;; TODO more from IANA, as needed
  (let ((ht (make-hash-table-string)))
    (hash-put! ht "http"  80)
    (hash-put! ht "https" 443)
    (hash-put! ht "ws"    80)
    (hash-put! ht "wss"   443)
    ht))

;; Zero-regex single-pass path/query/fragment splitter matching `url-path-rx`.
;; Allocates zero substrings when `str` has neither `?` nor `#`.
(def (split-url-path (str : :string))
  => :values
  (let ((len (string-length str)))
    (let loop ((i 0 :- :fixnum))
      (if (fx< i len)
        (let ((c (##string-ref str i)))
          (cond
           ((eq? c #\?)
            (let ((path (substring str 0 i))
                  (qstart (fx+ i 1)))
              (let qloop ((j qstart :- :fixnum))
                (if (fx< j len)
                  (if (eq? (##string-ref str j) #\#)
                    (values path (substring str qstart j))
                    (qloop (fx+ j 1)))
                  (values path (substring str qstart len))))))
           ((eq? c #\#)
            (values (substring str 0 i) #f))
           (else
            (loop (fx+ i 1)))))
        (values str #f)))))

(def (URL-with-query (url : URL) (params : :list))
  => URL
  (using (url (##structure-copy url) :- URL)
    (if (null? params)
      (begin
        (set! url.query #f)
        (set! url.string
          (string-append url.proto "://" url.host url.path)))
      (let* ((query (form-url-encode params))
             (string
              (string-append
               url.proto "://" url.host url.path
               "?" query)))
        (set! url.query query)
        (set! url.string string)))
    url))

(def (as-url x)
  => URL
  (cond
   ((URL? x) x)
   ((string? x) (URL x))
   (else
    (raise-bad-argument to-url "URL or string" x))))

(def (URL-from-components (proto   : :string)
                          (host    : :string)
                          (target  : :string)
                          (address :? Address := #f))
  => URL
  (using (url (new-instance URL::t) :- URL)
    (set! url.proto proto)
    (set! url.host  host)
    (let (address (or address (url-host->address url.host url.proto)))
      (set! url.address address))
    (let ((values path query)
          (split-url-path target))
      (set! url.path path)
      (set! url.query query))
    (set! url.string
      (if url.query
        (string-append url.proto "://" url.host url.path
                       "?" url.query)
        (string-append url.proto "://" url.host url.path)))
    url))
