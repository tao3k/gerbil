;;; -*- Gerbil -*-
prelude: :std/ensemble/server/lang

(defserver dev
  (hostname "thinker0.lan")
  (service "/app/httpd/v0"
    (factory :tutorial/web 'new-web-params)
    (config [(InetAddress localhost4 8080)])
    (content "public/" "www/")))
