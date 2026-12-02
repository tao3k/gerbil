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
                          (if (and (fx>= c 97) (fx<= c 122))
                            (ploop (fx+ i 1))
                            (if (and (fx> i 0)
                                     (fx<= (fx+ i 3) len)
                                     (fx= c 58) ; #\:
                                     (eq? (##string-ref str (fx+ i 1)) #\/)
                                     (eq? (##string-ref str (fx+ i 2)) #\/))
                              (values (substring str 0 i) (fx+ i 3))
                              (values #f 0))))
                        (values #f 0)))))
        ;; 2. Required host: [a-zA-Z0-9][^/?#:]*(?::[0-9]+)?
        (if (or (fx>= pos len)
                (not (url-alnum-code? (##char->integer (##string-ref str pos)))))
          (values #f #f #f #f #f)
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
                (values #t proto (if (fx= hstart 0) str (substring str hstart len)) #f #f)))))))))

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

(def (URL-relative (str : :string) (rel : URL))
  => URL
  (if (string-contains str "://")
    ;; not relative
    (URL str)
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
        ;; absolute
        (let ((values path query)
              (split-url-path str))
          (update! path query)))
       (else
        ;; relative
        (let* ((slash (string-rindex url.path #\/))
               (base  (substring url.path 0 (fx+ slash 1)))
               ((values path query)
                (split-url-path str))
               (path (string-append base path)))
          (update! path query))))

      url)))

(defrules try-parse-address (=> else)
  ((_ (else fail)) fail)
  ((_ (try-parse => to-address) . rest)
   (try try-parse
        (catch (e)
          (try-parse-address . rest)))))

(def (url-host->address (host : :string) (proto : :string))
  => Address
  (cond
   ((ip4-address-dotted-quad? host)
    (InetAddress (string->ip4-address host)
                 (default-protocol-port proto)))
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
