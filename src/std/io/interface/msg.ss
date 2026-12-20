;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Message-oriented I/O interfaces
(import :std/error
        ./base
        ./bio)
(export #t)

(interface (MessageWriter Closer)
  (writer) => BufferedWriter
  ;; Borrowed storage: pending payload occupies [4, 4 + payload-length).
  (payload-buffer) => :u8vector
  (payload-length) => :fixnum
  (flush) => :void
  (discard) => :void)

(interface (MessageReader Closer)
  (reader) => BufferedReader
  ;; Fill and borrow the complete unread payload without advancing its cursor.
  (payload-buffer) => :u8vector
  (next-message) => :t
  (skip-message) => :void)

(deferror-class (MessageSizeError IOError)
  ((size  : :integer)
   (limit : :integer))
  message-size-error?
  (lambda (self message
                size: (size : :integer)
                limit: (limit : :integer)
                where: (where #f)
                irritants: (irritants []))
    (Error:::init! self message where: where irritants: irritants)
    (set! self.size size)
    (set! self.limit limit)))

(defraise/context (raise-message-size-error where size limit)
  ((cut make-MessageSizeError <> size: size limit: limit <...>)
   "message size exceeds limit"
   irritants: [size: size limit: limit]))
