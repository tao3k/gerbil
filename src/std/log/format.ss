;;; -*- Gerbil -*-
;;; © vyzo
;;; log record formatting
(import :std/format
        :std/io
        :std/serde/serialize
        :std/time/precise
        ./interface
        ./level)
(export format-log-line
        write-log-prefix)

;; The fixed prefix contains two integers and three display strings. Writing
;; these fields directly leaves the object formatter for arbitrary record data.
(def (write-log-prefix (writer : BufferedWriter)
                       (record : Record))
  => :fixnum
  (do-write (bytes 0)
    (writer.write-string-utf8 (number->string (CoarseTime-seconds record.ts)))
    (writer.write-dot)
    (writer.write-string-utf8 (number->string (CoarseTime-useconds record.ts)))
    (writer.write-space)
    (writer.write-string-utf8 (log-level->string record.level))
    (writer.write-space)
    (writer.write-string-utf8 record.source)
    (writer.write-space)
    (writer.write-string-utf8 record.msg)
    (writer.write-space)
    bytes))

(def (format-log-line (writer : BufferedWriter)
                      (record : Record))
  => :fixnum
  (do-write (bytes 0)
    (write-log-prefix writer record)
    (if (null? record.data.alist)
      (writer.write (@string->utf8 "()\n"))
      (fprintf writer "%s\n" record.data.alist))
    bytes))
