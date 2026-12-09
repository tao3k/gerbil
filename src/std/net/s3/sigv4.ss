;;; -*- Gerbil -*-
;;; © gerbil contributors
;;; AWS Signature Version 4 — canonical requests and authorization headers.

(import :std/error
        :std/crypto/digest
        :std/crypto/hmac
        :std/encoding/hex
        :std/net/uri)
(export aws4-canonical-query-string
        aws4-canonical-request
        aws4-sign
        aws4-auth)

;; Reference: https://docs.aws.amazon.com/AmazonS3/latest/API/sig-v4-header-based-auth.html

(def +aws4-request-bytes+ (string->utf8 "aws4_request"))

(def (canonical-value (value : :t))
  => :string
  (cond
   ((not value) "")
   ((string? value) (uri-encode value))
   ((symbol? value) (uri-encode (symbol->string value)))
   ((fixnum? value) (number->string value))
   (else (uri-encode (with-output-to-string [] (cut display value))))))

(def (canonical-field<? a b)
  => :boolean
  (let ((a-key (car a))
        (b-key (car b)))
    (or (string<? a-key b-key)
        (and (string=? a-key b-key)
             (string<? (cdr a) (cdr b))))))

;; Encode and sort a query exactly as it appears in the signed request target.
(def (aws4-canonical-query-string (query : :list))
  => :string
  (if (null? query)
    ""
    (let ((fields
           (list-sort
            canonical-field<?
            (map (lambda (field)
                   (cons (uri-encode (car field))
                         (canonical-value (cdr field))))
                 query))))
      (string-join
       (map (lambda (field)
              (string-append (car field) "=" (cdr field)))
            fields)
       "&"))))

(def (canonical-header<? a b)
  => :boolean
  (string<? (car a) (car b)))

(defrule (%aws-ws? ch)
  (let ((c (##char->integer ch)))
    (or (##fx= c 32) (##fx= c 9) (##fx= c 13) (##fx= c 10))))

;; Zero-regex ASCII whitespace normalizer matching `pregexp-split "[ \t\r\n]+"` + single-space join:
;; strips leading/trailing [ \t\r\n] and collapses internal runs to a single #\space.
(def (%normalize-header-value (str : :string))
  => :string
  (let ((len (string-length str)))
    (let ()
      (declare (not safe))
      (let skip-lead ((lo 0))
        (if (and (##fx< lo len) (%aws-ws? (##string-ref str lo)))
          (skip-lead (##fx+ lo 1))
          (if (##fx= lo len)
            ""
            (let skip-tail ((hi len))
              (if (and (##fx> hi lo) (%aws-ws? (##string-ref str (##fx- hi 1))))
                (skip-tail (##fx- hi 1))
                ;; Measure collapsed output length; if clean (no runs / non-space ws), slice directly!
                (let measure ((i lo) (out-len 0) (in-ws? #f) (needs-copy? #f))
                  (if (##fx< i hi)
                    (let ((ch (##string-ref str i)))
                      (if (%aws-ws? ch)
                        (if in-ws?
                          (measure (##fx+ i 1) out-len #t #t)
                          (measure (##fx+ i 1) (##fx+ out-len 1) #t
                                   (or needs-copy? (not (##char=? ch #\space)))))
                        (measure (##fx+ i 1) (##fx+ out-len 1) #f needs-copy?)))
                    (if (not needs-copy?)
                      (if (and (##fx= lo 0) (##fx= hi len))
                        str
                        (substring str lo hi))
                      (let ((out (make-string out-len)))
                        (let emit ((i lo) (j 0) (in-ws? #f))
                          (when (##fx< i hi)
                            (let ((ch (##string-ref str i)))
                              (if (%aws-ws? ch)
                                (if in-ws?
                                  (emit (##fx+ i 1) j #t)
                                  (begin
                                    (##string-set! out j #\space)
                                    (emit (##fx+ i 1) (##fx+ j 1) #t)))
                                (begin
                                  (##string-set! out j ch)
                                  (emit (##fx+ i 1) (##fx+ j 1) #f))))))
                        out))))))))))))

;; Fast ASCII lowercase helper (avoids allocating when already lowercase).
(def (%ascii-downcase (str : :string))
  => :string
  (let ((len (string-length str)))
    (let ()
      (declare (not safe))
      (let check ((i 0))
        (if (##fx= i len)
          str
          (let ((c (##char->integer (##string-ref str i))))
            (if (and (##fx>= c 65) (##fx<= c 90))
              (let ((out (make-string len)))
                (let cp ((k 0))
                  (when (##fx< k i)
                    (##string-set! out k (##string-ref str k))
                    (cp (##fx+ k 1))))
                (let lp ((k i))
                  (when (##fx< k len)
                    (let ((cc (##char->integer (##string-ref str k))))
                      (##string-set! out k
                                     (if (and (##fx>= cc 65) (##fx<= cc 90))
                                       (##integer->char (##fx+ cc 32))
                                       (##string-ref str k))))
                    (lp (##fx+ k 1))))
                out)
              (check (##fx+ i 1)))))))))

(def (canonicalized-headers (headers : :list))
  => :list
  (let ((values-by-name (make-hash-table-string)))
    (for-each
     (lambda (header)
       (let ((name (%ascii-downcase (car header)))
             (value (%normalize-header-value (cdr header))))
         (let ((prev (hash-get values-by-name name)))
           (hash-put! values-by-name name (if prev (cons value prev) (list value))))))
     headers)
    ;; Merge case-insensitive duplicates in wire order, then sort field names.
    (list-sort
     canonical-header<?
     (let ((pairs []))
       (hash-for-each
        (lambda (name rev-vals)
          (let ((merged (if (null? (cdr rev-vals))
                          (car rev-vals)
                          (string-join (reverse rev-vals) ","))))
            (set! pairs (cons (cons name merged) pairs))))
        values-by-name)
       pairs))))

(def (format-canonical-headers (canon : :list))
  => :string
  (apply string-append
         (map (lambda (header)
                (string-append (car header) ":" (cdr header) "\n"))
              canon)))

(def (signed-headers-from-canon (canon : :list))
  => :string
  (string-join (map car canon) ";"))

;; Signed headers only need sorted unique lowercase header names — skip value normalization.
(def (signed-headers (headers : :list))
  => :string
  (let ((seen (make-hash-table-string)))
    (for-each
     (lambda (header)
       (hash-put! seen (%ascii-downcase (car header)) #t))
     headers)
    (string-join (list-sort string<? (hash-keys seen)) ";")))

;; Create the canonical request string used by AWS Signature Version 4.
(def (aws4-canonical-request
      verb: (verb : :symbol)
      uri: (uri : :string)
      query: (query : :list)
      headers: (headers : :list)
      hash: (hash : :u8vector))
  => :string
  (let ((canon (canonicalized-headers headers)))
    (string-append
     (symbol->string verb) "\n"
     uri "\n"
     (aws4-canonical-query-string query) "\n"
     (format-canonical-headers canon) "\n"
     (signed-headers-from-canon canon) "\n"
     (hex-encode hash))))

(def (signing-key (scope : :string) (secret-key : :string))
  => :u8vector
  (match (string-split scope #\/)
    ([date region service]
     (let* ((date-key
             (hmac-sha256 (string->utf8 (string-append "AWS4" secret-key))
                          (string->utf8 date)))
            (date-region-key
             (hmac-sha256 date-key (string->utf8 region)))
            (date-region-service-key
             (hmac-sha256 date-region-key (string->utf8 service))))
       (hmac-sha256 date-region-service-key +aws4-request-bytes+)))
    (else
     (raise-bad-argument aws4-sign "request scope date/region/service" scope))))

(def (string-to-sign (scope : :string)
                     (request : :string)
                     (timestamp : :string))
  => :string
  (string-append "AWS4-HMAC-SHA256\n"
                 timestamp "\n"
                 scope "/aws4_request\n"
                 (hex-encode (sha256 (string->utf8 request)))))

;; Calculate a signature for a canonical request.
(def (aws4-sign (scope : :string)
                (request : :string)
                (timestamp : :string)
                (secret-key : :string))
  => :u8vector
  (hmac-sha256 (signing-key scope secret-key)
               (string->utf8 (string-to-sign scope request timestamp))))

;; Build the Authorization header value for a canonical request.
(def (aws4-auth (scope : :string)
                (request : :string)
                (timestamp : :string)
                (headers : :list)
                (secret-key : :string)
                (access-key : :string))
  => :string
  (string-append
   "AWS4-HMAC-SHA256 "
   "Credential=" access-key "/" scope "/aws4_request,"
   "SignedHeaders=" (signed-headers headers) ","
   "Signature=" (hex-encode
                 (aws4-sign scope request timestamp secret-key))))
