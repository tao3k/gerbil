;;; -*- Gerbil -*-
;;; © gerbil contributors
;;; AWS S3 client — authenticated bucket and object requests.

(import :std/crypto/digest
        :std/encoding/hex
        :std/error
        :std/interface
        :std/net/http/client
        :std/net/uri
        :std/net/url
        :std/time/date
        ./interface
        ./response
        ./sigv4)
(export s3-client
        s3-client-error?)

(defstruct s3-client-impl
  ((endpoint    :- URL)
   (access-key  : :string)
   (secret-key  : :string)
   (region      : :string)
   (path-style? : :boolean)
   (this        :- S3Client))
  final: #t)

(defstruct bucket
  ((client :- s3-client-impl)
   (name   : :string)
   (region : :string))
  final: #t)

(deferror-class (S3ClientError Error) () s3-client-error?)

(defraise/context (raise-s3-error where message irritants ...)
  (S3ClientError message irritants: [irritants ...]))

(def empty-sha256 (sha256 '#u8()))

(def (parse-s3-endpoint (endpoint : :string))
  => URL
  (using (url (URL endpoint) :- URL)
    (unless (member url.proto '("http" "https"))
      (raise-s3-error s3-client "Unsupported endpoint protocol" url.proto))
    (unless (and (equal? url.path "/") (not url.query))
      (raise-s3-error s3-client
                      "Endpoint must not include a path or query"
                      endpoint))
    url))

(def (s3-validate-key! (key : :string))
  => :void
  (when (fx= (string-length key) 0)
    (raise-s3-error s3-client "Object key must not be empty" key))
  (void))

(def (s3-encode-key (key : :string))
  => :string
  (string-join (map uri-encode (string-split key #\/)) "/"))

(def (s3-validate-bucket-name! (name : :string))
  => :void
  (let ((len (string-length name)))
    (when (or (fx= len 0) (equal? name ".") (equal? name ".."))
      (raise-s3-error s3-client "Invalid bucket name" name))
    (let lp ((i 0))
      (when (fx< i len)
        (let* ((ch (string-ref name i))
               (code (char->integer ch)))
          (when (or (fx< code 33) (fx>= code 127)
                    (char=? ch #\/) (char=? ch #\?) (char=? ch #\#)
                    (char=? ch #\%) (char=? ch #\@) (char=? ch #\:)
                    (char=? ch #\\))
            (raise-s3-error s3-client "Invalid character in bucket name" name)))
        (lp (fx+ i 1)))))
  (void))

(defrule (with-s3-request (var expr) body ...)
  (let ((var #f))
    (unwind-protect
      (begin
        (set! var expr)
        body ...)
      (when var
        (ignore-errors (Request-close var))))))

(def (s3-client
      endpoint: (endpoint : :string := "https://s3.amazonaws.com")
      access-key: (access-key :? :string := (getenv "AWS_ACCESS_KEY_ID" #f))
      secret-key: (secret-key :? :string := (or (getenv "AWS_SECRET_ACCESS_KEY" #f)
                                                (getenv "AWS_SECRET_KEY" #f)))
      region: (region : :string := (getenv "AWS_DEFAULT_REGION" "us-east-1"))
      path-style: (path-style? : :boolean := #f))
  => S3Client
  (unless access-key
    (raise-s3-error s3-client "Must provide access key" "access-key"))
  (unless secret-key
    (raise-s3-error s3-client "Must provide secret key" "secret-key"))
  (using (client (make-s3-client-impl (parse-s3-endpoint endpoint)
                                    access-key secret-key region path-style? #f)
                 :- s3-client-impl)
    (set! client.this (S3Client client))
    client.this))

(def (make-client-bucket (client : s3-client-impl) (name : :string))
  => S3Bucket
  (s3-validate-bucket-name! name)
  (S3Bucket (make-bucket client name client.region)))

(defmethod {list-buckets s3-client-impl}
  (lambda (self)
    (:- (with-s3-request (request (s3-request/error self verb: 'GET))
          (map (lambda (name) (make-client-bucket self name))
               (s3-bucket-names (s3-response-root (Request-content request)))))
        :list))
  interface: S3Client)

(defmethod {create-bucket! s3-client-impl}
  (lambda (self bucket-name)
    (s3-validate-bucket-name! bucket-name)
    (:- (with-s3-request (request (s3-request/error self verb: 'PUT bucket: bucket-name))
          (make-client-bucket self bucket-name))
        S3Bucket))
  interface: S3Client)

(defmethod {get-bucket s3-client-impl}
  (lambda (self bucket-name)
    (s3-validate-bucket-name! bucket-name)
    (if (self.this.bucket-exists? bucket-name)
      (make-client-bucket self bucket-name)
      (raise-s3-error s3-client-impl::get-bucket
                      "Bucket does not exist"
                      bucket-name)))
  interface: S3Client)

(defmethod {delete-bucket! s3-client-impl}
  (lambda (self bucket-name)
    (s3-validate-bucket-name! bucket-name)
    (when (self.this.bucket-exists? bucket-name)
      (with-s3-request (request (s3-request/error self verb: 'DELETE bucket: bucket-name))
        (void)))
    (void))
  interface: S3Client)

(defmethod {bucket-exists? s3-client-impl}
  (lambda (self bucket-name)
    (s3-validate-bucket-name! bucket-name)
    (:- (with-s3-request (request (s3-request self verb: 'HEAD bucket: bucket-name))
          (let ((status (Request-status request)))
            (cond
             ((fx= status 200) #t)
             ((fx= status 404) #f)
             (else
              (with-request-error request)
              #f))))
        :boolean))
  interface: S3Client)

(defmethod {list-objects bucket}
  (lambda (self)
    (:- (let ((seen (make-hash-table-string)))
          (let loop ((marker #f) (acc []))
            (when marker
              (hash-put! seen marker #t))
            (let-values (((keys truncated? next-marker)
                          (with-s3-request
                            (request (s3-request/error self.client
                                       verb: 'GET
                                       bucket: self.name
                                       query: (if marker (list (cons "marker" marker)) [])))
                            (let* ((root (s3-response-root (Request-content request)))
                                   (page-keys (s3-object-keys root))
                                   (trunc? (s3-list-truncated? root))
                                   (nxt (and trunc?
                                             (or (s3-next-marker root)
                                                 (and (pair? page-keys) (last page-keys))))))
                              (values page-keys trunc? nxt)))))
              (let ((merged (foldl cons acc keys)))
                (if (and truncated? next-marker (not (hash-key? seen next-marker)))
                  (loop next-marker merged)
                  (reverse merged))))))
        :list))
  interface: S3Bucket)

(defmethod {get bucket}
  (lambda (self key)
    (s3-validate-key! key)
    (:- (with-s3-request (request (s3-request/error self.client
                                    verb: 'GET
                                    bucket: self.name
                                    path: (string-append "/" (s3-encode-key key))))
          (Request-content request))
        :u8vector))
  interface: S3Bucket)

(defmethod {exists? bucket}
  (lambda (self key)
    (s3-validate-key! key)
    (:- (with-s3-request (request (s3-request self.client
                                    verb: 'HEAD
                                    bucket: self.name
                                    path: (string-append "/" (s3-encode-key key))))
          (let ((status (Request-status request)))
            (cond
             ((fx= status 200) #t)
             ((fx= status 404) #f)
             (else
              (with-request-error request)
              #f))))
        :boolean))
  interface: S3Bucket)

(defmethod {put! bucket}
  (lambda (self key data
                content-type: content-type)
    (s3-validate-key! key)
    (with-s3-request (request (s3-request/error self.client
                                verb: 'PUT
                                bucket: self.name
                                path: (string-append "/" (s3-encode-key key))
                                body: data
                                content-type: content-type))
      (void))
    (void))
  interface: S3Bucket)

(defmethod {delete! bucket}
  (lambda (self key)
    (s3-validate-key! key)
    (with-s3-request (request (s3-request/error self.client
                                verb: 'DELETE
                                bucket: self.name
                                path: (string-append "/" (s3-encode-key key))))
      (void))
    (void))
  interface: S3Bucket)

(defmethod {copy-to! bucket}
  (lambda (self source destination)
    (s3-validate-key! source)
    (s3-validate-key! destination)
    (with-s3-request
      (request (s3-request self.client
                 verb: 'PUT
                 bucket: self.name
                 path: (string-append "/" (s3-encode-key destination))
                 extra-headers: (list (cons "x-amz-copy-source" (s3-encode-key source)))))
      (let* ((status (Request-status request))
             (status-line (Request-status-line request))
             (body (Request-content request))
             (error-code
              (if (fx> (u8vector-length body) 0)
                (if (and (fx>= status 200) (fx< status 300))
                  (s3-response-error-code (s3-response-root body))
                  (with-catch (lambda (_) #f)
                    (lambda () (s3-response-error-code (s3-response-root body)))))
                #f)))
        (cond
         (error-code
          (raise-s3-error bucket::copy-to!
                          "Unable to perform server-side copy"
                          error-code
                          status-line))
         ((or (fx< status 200) (fx>= status 300))
          (raise-s3-error bucket::copy-to! status-line status))
         (else
          (void)))))
    (void))
  interface: S3Bucket)

(@implement S3Client s3-client-impl)
(@implement S3Bucket bucket)

(def (s3-request-host (self : s3-client-impl) (bucket :? :string))
  => :string
  (let (endpoint-host self.endpoint.host)
    (if (and bucket (not self.path-style?))
      (string-append bucket "." endpoint-host)
      endpoint-host)))

(def (s3-request-path (self : s3-client-impl)
                      (bucket :? :string)
                      (path : :string))
  => :string
  (unless (and (fx> (string-length path) 0)
               (char=? (string-ref path 0) #\/))
    (raise-s3-error s3-request
                    "Request path must begin with /"
                    path))
  (if (and bucket self.path-style?)
    (if (equal? path "/")
      (string-append "/" bucket)
      (string-append "/" bucket path))
    path))

(def (s3-request-url (self : s3-client-impl)
                     (host : :string)
                     (path : :string)
                     (query : :string))
  => URL
  ;; Use URL-from-components so keys with a leading "/" (path "//...") preserve
  ;; the exact SigV4 canonical URI without failing parse-url-tail's "//" rule.
  (URL-from-components self.endpoint.proto
                       host
                       (if (string-empty? query)
                         path
                         (string-append path "?" query))))

(def (s3-request (self : s3-client-impl)
                 verb: (verb : :symbol := 'GET)
                 bucket: (bucket :? :string := #f)
                 path: (path : :string := "/")
                 query: (query : :list := [])
                 body: (body : :u8vector := '#u8())
                 extra-headers: (extra-headers : :list := [])
                 content-type: (content-type :? :string := #f))
  => Request
  (when (and (fx> (u8vector-length body) 0)
             (not content-type))
    (raise-s3-error s3-request
                    "Content type is required for a non-empty body"))
  (let* ((now (current-date))
         (timestamp (date->string now "%Y%m%dT%H%M%SZ"))
         (scope-date (date->string now "%Y%m%d"))
         (scope (string-append scope-date "/" self.region "/s3"))
         (hash (if (fxzero? (u8vector-length body))
                 empty-sha256
                 (sha256 body)))
         (host (s3-request-host self bucket))
         (request-path (s3-request-path self bucket path))
         (query-string (aws4-canonical-query-string query))
         (headers
          (append
           (list (cons "Host" host)
                 (cons "x-amz-date" timestamp)
                 (cons "x-amz-content-sha256" (hex-encode hash)))
           (if content-type
             (list (cons "Content-Type" content-type))
             [])
           extra-headers))
         (canonical-request
          (aws4-canonical-request
           verb: verb
           uri: request-path
           query: query
           headers: headers
           hash: hash))
         (authorization
          (aws4-auth scope canonical-request timestamp headers
                     self.secret-key self.access-key))
         ;; The HTTP client emits Host from the URL; do not duplicate it.
         (wire-headers
          (cons (cons "Authorization" authorization)
                (filter (lambda (header)
                          (not (string-ci=? (car header) "Host")))
                        headers)))
         (url (s3-request-url self host request-path query-string)))
    (case verb
      ((GET)
       (http-get url headers: wire-headers body: body follow-redirects: #f))
      ((PUT)
       (http-put url headers: wire-headers body: body follow-redirects: #f))
      ((DELETE)
       (http-delete url headers: wire-headers body: body follow-redirects: #f))
      ((HEAD)
       (http-head url headers: wire-headers body: body follow-redirects: #f))
      (else
       (raise-s3-error s3-request
                       "Unsupported request method"
                       verb)))))

(defrule (s3-request/error self args ...)
  (with-request-error (s3-request self args ...)))

(def (with-request-error (request : Request))
  => Request
  (let ((status (Request-status request))
        (status-line (Request-status-line request)))
    (if (and (fx>= status 200) (fx< status 300))
      request
      (begin
        (Request-close request)
        (raise-s3-error s3-request status-line status)))))
