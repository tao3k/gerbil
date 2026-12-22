;;; -*- Gerbil -*-
prelude: :std/ensemble/server/lang

(defserver store
  (listen (InetAddress localhost4 9443))
  (announce (InetAddress localhost4 9443))
  (service "/app/kvstore/v0"
    (factory :tutorial/kvstore/kvstore-svc 'new-kvstore-params)))
