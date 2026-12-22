#!/usr/bin/env gxi
;; -*- Gerbil -*-
(import :std/build-script :std/make)

(defbuild-script
  `("proto"
    "server"
    "kvstore-svc"
    (exe: "kvstorec" "-ld-options" ,(ldflags "lmdb" "-llmdb"))))
