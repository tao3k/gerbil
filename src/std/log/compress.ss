;;; -*- Gerbil -*-
;;; © vyzo
;;; log file compression
(import :std/misc/process)
(export #t)

(def (compress-gzip (file : :string)) => :string
  (invoke "gzip" ["--" file])
  (string-append file ".gz"))
