;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Write normal HTTP access records without a general object graph traversal.
(import :std/format/ioutil
        :std/io
        :std/log/format
        :std/log/interface
        :std/serde/serialize)
(export write-request-log)

(def (write-request-log (writer : BufferedWriter)
                        (record : Record))
  => :fixnum
  (match record.data.alist
    ([[target: . target] [proto: . proto]]
     (do-write (count 0)
       (write-log-prefix writer record)
       (writer.write (@string->utf8 "((target: . "))
       (writer.write-string/quote target)
       (writer.write (@string->utf8 ") (proto: . "))
       (writer.write-string/quote proto)
       (writer.write (@string->utf8 "))\n"))
       count))
    (_
     (format-log-line writer record))))
