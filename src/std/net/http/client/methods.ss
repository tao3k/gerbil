;;; -*- Gerbil -*-
;;; © vyzo
;;; HTTP client request methods
(export #t)
(import :std/error
        :std/net/url
        :std/net/ssl
        ./request)

;; http-request checks the header list before connecting.
(defrule (defrequest-method name method)
  (def (name target
             headers:          (headers       :^ (AList :string :string) := [])
             body:             (body          : :u8vector := '#u8())
             follow-redirects: (follow?       : :boolean := #t)
             max-redirects:    (max-redirects : :fixnum := 10)
             ssl-context:      (ssl-ctx       :~ SSL_CTX? :- :foreign := (default-client-ssl-context)))
    => Request
    (http-request (as-url target)
                  method: method
                  headers: headers
                  body: body
                  follow-redirects: follow?
                  redirect-history: []
                  max-redirects: max-redirects
                  ssl-context: ssl-ctx)))

(defrequest-method http-get "GET")
(defrequest-method http-head "HEAD")
(defrequest-method http-post "POST")
(defrequest-method http-put "PUT")
(defrequest-method http-delete "DELETE")
(defrequest-method http-options "OPTIONS")
