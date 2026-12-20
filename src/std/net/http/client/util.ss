;;; -*- Gerbil -*-
;;; © vyzo
;;; HTTP client utilities
(export #t)
(import :std/error
        :std/string/stringer
        :std/encoding/base64)

(def (http-basic-auth-header (user     : :string)
                             (password : :string))
  => (Pair :string :string)
  (let (credentials
        (base64-encode
         (string->utf8
          (string-append user ":" password))))
    (cons "Authorization" (string-append "Basic " credentials))))

(def (http-digest-auth-header . args)
  => :pair
  (TODO http-digest-auth-header))

(def (http-cookie-header (cookies : (AList :string :t)))
  => (Pair :string :string)
  (def (fold-cookie cookie str)
    (with ([key . value] cookie)
      (if (string-empty? str)
        (string-append key "=" (to-string value))
        (string-append key "=" (to-string value) "; " str))))
  (cons "Cookie" (foldr fold-cookie "" cookies)))

(def (http-form-data-header)
  => (:- (Pair :string :string))
  '("Content-Type" . "application/x-www-form-urlencoded"))
