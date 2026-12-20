;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Message-oriented I/O constructors
(import :std/error
        :std/interface
        ../interface
        ./util
        ./writer
        ./reader)
(export open-message-writer
        open-message-reader
        maximum-message-size-limit)

;; Ownership transfers only after validation and construction succeed.
(def (open-message-writer (pre-writer : :t)
                         (limit      : :fixnum))
  => MessageWriter
  (let (sink (try-Writer pre-writer))
    (unless sink
      (raise-bad-argument open-message-writer "Writer" pre-writer))
    (new-message-writer sink (check-message-size-limit open-message-writer limit))))

(def (open-message-reader (pre-reader : :t)
                         (limit      : :fixnum))
  => MessageReader
  (let (source (try-Reader pre-reader))
    (unless source
      (raise-bad-argument open-message-reader "Reader" pre-reader))
    (new-message-reader source (check-message-size-limit open-message-reader limit))))
