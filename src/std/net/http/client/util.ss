;;; -*- Gerbil -*-
;;; © vyzo
;;; HTTP client utilities
(export #t)
(import :std/error
        :std/string/stringer
        :std/encoding/base64)

(def (http-basic-auth-header (user : :string)
                             (password : :string))
  => :pair
  (let (credentials
        (base64-encode
         (string->utf8
          (string-append user ":" password))))
    (cons "Authorization" (string-append "Basic " credentials))))

(def (http-digest-auth-header . args)
  => :pair
  (TODO http-digest-auth-header))

(def (http-cookie-header (cookies : :list))
  => :pair
  (cons "Cookie"
        (call-with-output-string
          (lambda (port)
            (let loop ((rest cookies) (first? #t))
              (when (pair? rest)
                (with ([key . value] (car rest))
                  (unless first?
                    (write-string "; " port))
                  (write-string key port)
                  (write-char #\= port)
                  (write-string (to-string value) port))
                (loop (cdr rest) #f)))))))

(def (http-form-data-header)
  => :pair
  '("Content-Type" . "application/x-www-form-urlencoded"))
