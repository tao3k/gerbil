(import :std/net/http/server)
(export handler-init! request-handler)

(def message #f)

(def (handler-init! cfg)
  (set! message (string->utf8 "hello from the initialized handler\n")))

(def (request-handler)
  (new-closure-handler
   (lambda (req (res : ResponseHandler))
     (res.write! OK [] message))))
