;;; -*- Gerbil -*-
;;; © vyzo
;;; stream sockets
(import :std/error
        :std/os/error
        :std/os/device
        :std/os/socket
        :std/sync/rwlock
        ../interface
        ./types
        ./basic
        ./client)
(export #t)

;; generic stream sockets
(def (stream-socket-get-reader (sock : stream-socket))
  => Reader
  (Reader (make-stream-socket-reader sock)))

(def (stream-socket-get-writer (sock : stream-socket))
  => Writer
  (Writer (make-stream-socket-writer sock)))

(def (stream-socket-shutdown (sock : stream-socket) (dir : :fixnum))
  => :void
  (do-with-write-lock sock.lock
    (socket-device-shutdown sock.dev dir)))

;; stream socket reader
(def (stream-socket-read (reader       : stream-socket-reader)
                         (output       : :u8vector)
                         (output-start : :fixnum)
                         (output-end   : :fixnum)
                         (input-need   : :fixnum))
  => :fixnum
  (let ((len (u8vector-length output)))
    (unless (and (fx<= 0 output-start) (fx<= output-start output-end) (fx<= output-end len))
      (raise-bad-argument stream-socket-read "0 <= start <= end <= u8vector-length"
                          output-start output-end len))
    (unless (and (fx<= 0 input-need) (fx<= input-need (fx- output-end output-start)))
      (raise-bad-argument stream-socket-read "0 <= need <= end - start"
                          input-need output-start output-end)))
  (let loop ((output-start output-start :- :fixnum)
             (input-need   input-need   :- :fixnum)
             (result       0            :- :fixnum))
    => :fixnum
    (if (fx< output-start output-end)
      (let (rd (client-socket-recv reader.sock output output-start output-end 0))
        (cond
         ((fx= rd 0)
          (if (fxpositive? input-need)
            (raise-premature-end-of-input stream-socket-read input-need)
            result))
         ((fx>= rd input-need)
          (fx+ result rd))
         (else
          (loop (fx+ output-start rd) (fx- input-need rd) (fx+ result rd)))))
      result)))

(def (stream-socket-close-reader (reader : stream-socket-reader))
  => :void
  (stream-socket-shutdown reader.sock SHUT_RD))

;; stream socket writer
(def (stream-socket-write (writer      : stream-socket-writer)
                          (input       : :u8vector)
                          (input-start : :fixnum)
                          (input-end   : :fixnum))
  => :fixnum
  (let ((len (u8vector-length input)))
    (unless (and (fx<= 0 input-start) (fx<= input-start input-end) (fx<= input-end len))
      (raise-bad-argument stream-socket-write "0 <= start <= end <= u8vector-length"
                          input-start input-end len)))
  (let loop ((input-start input-start :- :fixnum)
             (result      0           :- :fixnum))
    => :fixnum
    (if (fx< input-start input-end)
      (let (wr (client-socket-send writer.sock input input-start input-end 0))
        (when (fx= wr 0)
          (raise-io-closed stream-socket-write "stream socket closed during write"))
        (loop (fx+ input-start wr) (fx+ result wr)))
      result)))

(def (stream-socket-close-writer (writer : stream-socket-writer))
  => :void
  (stream-socket-shutdown writer.sock SHUT_WR))
