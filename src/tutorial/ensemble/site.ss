;;; -*- Gerbil -*-
prelude: :std/ensemble/server/lang

(defserver site
  (hostname "spark.lan")
  (registry)
  (service "/app/httpd/v0"
    (factory :tutorial/web 'new-web-params)
    (content "public/" "www/")))
