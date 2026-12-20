;;; -*- Gerbil -*-
(import :std/net/address
        :std/net/http/server
        :std/ensemble/svc/app/httpd
        ./greeting)
(export new-web-params)

(def (greet (req : Request) (res : ResponseHandler))
  (res.write! OK '(("Content-Type" . "text/plain; charset=utf-8"))
              (string->utf8 (greeting))))

;; The HTTP service owns its process-local mux and rotating request sink.
;; Both files and the log directory are relative to svc/app/httpd/v0/.
(def (new-web-params (listen :? :list))
  (new-httpd-params "/app/httpd/v0" (or listen [(InetAddress inaddr-any4 8080)])
    (new-static-mux path: "/greeting" (new-closure-handler greet)
                    file: "/" "www/index.html")))
