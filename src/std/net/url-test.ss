(import :std/test
        :std/error
        :std/net/address
        :std/sync/barrier
        :std/text/pregexp
        ./url)

(export url-constructor-test
        url-relative-test
        url-with-query-test)

(def url-rx
  (pregexp "^(?:([a-z]+(?=://))://)?([a-zA-Z0-9][^/?#:]*(?::[0-9]+)?)(/(?:[^/?#][^?#]*)?)?(?:[?]([^#]+))?(?:#.*)?$"))

(defrule (check-well-formed-URLs string ...)
  (begin
    (let (url (URL string))
      (match (pregexp-match url-rx string)
        ([_ proto host path query]
         (check (URL-proto url) => (or proto "https"))
         (check (URL-host url) => host)
         (check (URL-path url) => (or path "/"))
         (check (URL-query url) => query)))) ...))

(defrule (check-malformed-URLs string ...)
  (begin
    (check-exception (URL string) ContractViolation?) ...))

(defrule (check-url-relative base-url-str relative-str expected-string expected-path expected-query)
  (let* ((base (URL base-url-str))
         (new-url (URL-relative relative-str base)))
    (check (URL-string new-url) => expected-string)
    (check (URL-path new-url) => expected-path)
    (check (URL-query new-url) => expected-query)))

(defrule (check-query base-str params expected-str)
  (let* ((base (URL base-str))
         (new-url (URL-with-query base params))
         (expected-query
          (let ((idx (string-index expected-str #\?)))
            (if idx
              (substring expected-str (fx+ idx 1) (string-length expected-str))
              #f))))
    (check (URL-string new-url) => expected-str)
    (check (URL-query new-url) => expected-query)))

(def url-constructor-test
  (test-suite "URL from string"
    (test-case "Well-formed URL"
      (check-well-formed-URLs "http://www.example.com/api/v1/users?id=42#section2" ; complete URL string
                              "www.example.com/api/v1/users?id=42#section2" ; empty proto
                              "www.example.com:8080/api/v1/users?id=42#section2" ; explicit port
                              "http://127.0.0.1/api" ; IPv4 string
                              "http://www.example.com/?id=42#section2" ; empty path
                              "http://www.example.com/api/v1/users"))  ; empty query

    (test-case "Malformed URL"
      (check-malformed-URLs "https:///api/v1/users" "http://?id=42" ; empty domain
                            ""
                            "tcp://www.example.com/api/v1/users?id=42#section2" ; invalid protocol name
                            "http:/www.example.com" "https//www.example.com" "http:www.example.com" ; malformed protocol separator
                            "/api/v1/users"  "../index.html")) ; relative path

    (test-case "Differential parity against url-rx / url-path-rx and SMP storm"
      (let ((samples
             '("http://example.com"
               "https://example.com/"
               "example.com"
               "example.com:8080"
               "http://example.com:8080/a/b//c?x=1&y=2?3#frag"
               "http://example.com?q=1"
               "http://example.com#frag"
               "http://127.0.0.1:8080/test"
               "ws://localhost:9000/ws?token=abc"
               "wss://sub.domain-1.example.org/p#f"
               "http://example.com?"
               "http://example.com?#frag"
               "http://example.com//double"
               "http://example.com:"
               "http://example.com:abc"
               "http://example.com:80:90"
               "http://example.com#bad\nfrag"
               "http://999.999.999.999/badip")))
        (for-each
          (lambda (s)
            (let ((rx (pregexp-match url-rx s)))
              (if rx
                (match rx
                  ([_ proto host path query]
                   ;; Note: url-host->address may still reject invalid IPv4 octets like 999.999.999.999
                   (if (string=? host "999.999.999.999")
                     (check-exception (URL s) ContractViolation?)
                     (let ((u (URL s)))
                       (check (URL-proto u) => (or proto "https"))
                       (check (URL-host u) => host)
                       (check (URL-path u) => (or path "/"))
                       (check (URL-query u) => query)))))
                (check-exception (URL s) ContractViolation?))))
          samples))
      ;; Differential parity for URL-from-components / split-url-path vs url-path-rx
      (let ((addr (string->address "inet4:127.0.0.1:80"))
            (targets '("" "/" "/a/b/c" "/a?x=1" "/a?" "/a?x=1?2#frag" "/a#frag" "/a#frag?notq")))
        (for-each
          (lambda (t)
            (let ((u (URL-from-components "http" "example.com" t addr)))
              (match (pregexp-match url-path-rx t)
                ([_ p q]
                 (check (URL-path u) => p)
                 (check (URL-query u) => q)))))
          targets)
        ;; 2x-core SMP stress on URL & URL-from-components
        (let* ((vm-cores (##current-vm-processor-count))
               (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                              (let ((v (and s (string->number s))))
                                (if (and (fixnum? v) (fx> v 0)) v 0))))
               (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
               (nworkers (fx* 2 cores))
               (bar (make-barrier (fx+ nworkers 1)))
               (workers
                (let mk ((i 0) (acc '()))
                  (if (fx< i nworkers)
                    (mk (fx+ i 1)
                        (cons (spawn
                               (lambda ()
                                 (barrier-post! bar)
                                 (barrier-wait! bar)
                                 (let lp ((k 0))
                                   (when (fx< k 250)
                                     (let ((u1 (URL "https://www.example.com:8443/api/v1?id=42#s"))
                                           (u2 (URL-from-components "http" "api.example.com" "/v1/items?n=10" addr)))
                                       (unless (and (string=? (URL-path u1) "/api/v1")
                                                    (string=? (URL-query u1) "id=42")
                                                    (string=? (URL-path u2) "/v1/items")
                                                    (string=? (URL-query u2) "n=10"))
                                         (error "SMP URL parse mismatch")))
                                     (lp (fx+ k 1))))
                                 'ok))
                              acc))
                    acc))))
          (barrier-post! bar)
          (barrier-wait! bar)
          (for-each (lambda (th) (check (thread-join! th 10.0) => 'ok)) workers))))))

(def url-relative-test
  (test-suite "URL-relative"
    (test-case "Not relative"
      (check-url-relative "http://example.com/api/v1/"
                          "https://other.com/docs"
                          "https://other.com/docs" "/docs" #f))
    (test-case "Root"
      (check-url-relative "http://example.com/api/v1/users?id=1"
                          ""
                          "http://example.com/" "/" #f))
    (test-case "Absolute"
      (check-url-relative "http://example.com/api/v1/users"
                          "/v2/admins?role=admin"
                          "http://example.com/v2/admins?role=admin" "/v2/admins" "role=admin"))
    (test-case "Relative without /"
      (check-url-relative "http://example.com/api/v1/users"
                          "search?q=gerbil"
                          "http://example.com/api/v1/search?q=gerbil" "/api/v1/search" "q=gerbil"))
    (test-case "Relative from root"
      (check-url-relative "http://example.com/"
                          "index.html"
                          "http://example.com/index.html" "/index.html" #f))))

(def url-with-query-test
  (test-suite "URL-with-query"

    (test-case "Add query params to URL without query"
      (check-query "http://example.com/api/users"
                   '(("id" . "42") ("role" . "admin"))
                   "http://example.com/api/users?id=42&role=admin"))

    (test-case "Replace existing query params"
      (check-query "http://example.com/api/users?old_param=1"
                   '(("new_param" . "2"))
                   "http://example.com/api/users?new_param=2"))

    (test-case "Remove query params with empty list"
      (check-query "http://example.com/api/users?delete=me"
                   '()
                   "http://example.com/api/users"))

    (test-case "M24: RFC 3986 scheme case, relative query ://, protocol-relative, bracketed IPv6"
      (let ((u (URL "HTTP://example.com/path")))
        (check (URL-proto u) => "http")
        (check (URL-host u) => "example.com")
        (check (URL-path u) => "/path"))
      (let* ((base (URL "https://example.com/dir/page"))
             (r1 (URL-relative "next?redirect=http://other.example/x" base))
             (r2 (URL-relative "//cdn.example.com/app.js" base)))
        (check (URL-host r1) => "example.com")
        (check (URL-path r1) => "/dir/next")
        (check (URL-query r1) => "redirect=http://other.example/x")
        (check (URL-proto r2) => "https")
        (check (URL-host r2) => "cdn.example.com")
        (check (URL-path r2) => "/app.js"))
      (let ((u6 (URL "http://[::1]:8080/v6"))
            (u6d (URL "https://[::1]/def")))
        (check (URL-host u6) => "[::1]:8080")
        (check (InetAddress? (URL-address u6)) => #t)
        (check (InetAddress-port (URL-address u6)) => 8080)
        (check (InetAddress? (URL-address u6d)) => #t)
        (check (InetAddress-port (URL-address u6d)) => 443))
      ;; M26: RFC 3986 query-only & fragment-only relative refs + strict decimal IPv6 port
      (let* ((base (URL "https://example.com/api/items?old=1"))
             (rq (URL-relative "?foo=bar#sec" base))
             (rf (URL-relative "#onlyfrag" base)))
        (check (URL-path rq) => "/api/items")
        (check (URL-query rq) => "foo=bar")
        (check (URL-path rf) => "/api/items")
        (check (URL-query rf) => "old=1"))
      (check-exception (URL "http://[::1]:#x50/v6") ContractViolation?))))
