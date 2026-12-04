;;; -*- Gerbil -*-
;;; © vyzo
;;; websocket API
(import :std/error
        ./interface
        ./client
        ./server
        ./socket)
(export (import: ./interface
                 ./client
                 ./server)
        WebSocket-send-all
        &WebSocket-send-all
        WebSocket-recv-all
        &WebSocket-recv-all)

(declare (not safe))

;; extension methods
(def (WebSocket-send-all (wsock : WebSocket)
                         (msg   :~ valid-message? :- Message))
  => :void
  (check-argument (not (&Message-partial? msg)) "full message" msg)
  (&WebSocket-send-all wsock msg))

(def (&WebSocket-send-all (wsock : WebSocket)
                          (msg   : Message))
  => :void
  (let ((raw (&interface-instance-object wsock)))
    (if (websocket? raw)
      (websocket-send-all! raw (message-data msg) msg.type)
      (send-all-frames wsock (message-data msg) msg.type))))

(def (send-all-frames (wsock : WebSocket)
                      (data  : :u8vector)
                      (type  : :fixnum))
  => :void
  (let ((len (u8vector-length data))
        (max-frame-size (wsock.max-frame-size)))
    (unless (fx> max-frame-size 0)
      (raise-bad-argument send-all-frames "positive max-frame-size" max-frame-size))
    (if (fx<= len max-frame-size)
      (wsock.send (message type data #f))
      ;; TODO use slices when we have them
      (let lp ((start 0))
        (let ((rem (fx- len start)))
          (if (fx<= rem max-frame-size)
            (wsock.send (message type (subu8vector data start len) #f))
            (let ((next (fx+ start max-frame-size)))
              (wsock.send (message type (subu8vector data start next) #t))
              (lp next))))))))

;; TODO define this with interface method infrastructure
(def (WebSocket-recv-all (wsock            : WebSocket)
                         (max-message-size : :fixnum))
  => Message
  (check-argument (nonnegative-fixnum? max-message-size) "nonnegative fixnum" max-message-size)
  (&WebSocket-recv-all wsock max-message-size))

(def (&WebSocket-recv-all (wsock            : WebSocket)
                          (max-message-size : :fixnum))
  => Message
  (let ((raw (&interface-instance-object wsock)))
    (if (websocket? raw)
      (websocket-recv-all! raw max-message-size)
      (let lp ((frames []) (type #f) (count 0))
        (using (msg (wsock.recv) :- Message)
          (cond
           ((fx>= msg.type #x8)
            (cond
             ((or (not type) (fx= msg.type +message-close+)) msg)
             ((fx= msg.type +message-ping+)
              (wsock.send (PongMessage (message-data msg)))
              (lp frames type count))
             (else (lp frames type count))))
           (else
            (when (and type (not (fx= type msg.type)))
              (raise-io-error websocket-recv "message type mismatch" type msg.type))
            (let* ((data (message-data msg))
                   (dlen (u8vector-length data)))
              (when (fx> dlen (fx- max-message-size count))
                (raise-io-error websocket-recv "oversize message"
                                msg.type (+ count dlen) max-message-size))
              (let ((new-count (fx+ count dlen)))
                (if msg.partial?
                  (lp (cons data frames) msg.type new-count)
                  (message msg.type (combine-frame-data (cons data frames)) #f)))))))))))

(def (combine-frame-data (data : :list)) => :u8vector
  (u8vector-concatenate (reverse! data)))
