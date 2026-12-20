;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/net/http/server)
(export request-handler)

(def (request-handler)
  (new-closure-handler
   (lambda (req (res : ResponseHandler))
     (res.write! OK '(("Content-Type" . "text/plain; charset=utf-8"))
                 (string->utf8 "Notes from the greenhouse.\n")))))
