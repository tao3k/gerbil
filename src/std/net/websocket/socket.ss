;;; -*- Gerbil -*-
;;; © vyzo
;;; websocket socket implementation
(import :std/error
        :std/io
        :std/io/bio/cache
        (only-in :std/io/bio/port utf8-complete-prefix-end)
        :std/interface
        :std/net/address/types
        :std/os/sockopt
        :std/sync/atomic
        :std/time/timeout
        :std/crypto/random
        ./interface)
(export #t)

(def default-max-frame-size (expt 2 20)) ; 1MB

(defstruct websocket
  ((sock            :- StreamSocket)
   (reader          :- BufferedReader)
   (writer          :- BufferedWriter)
   (server?         :- :boolean)
   (closed?         :- :boolean)
   (proto           :- :t)
   (max-frame-size  :- :fixnum)
   (send-mx         :- :mutex)
   (recv-mx         :- :mutex)
   (send-frag-type  :- :t)
   (recv-frag-type  :- :t)
   (recv-utf8-tail  :- :t))
  final: #t
  constructor: :init!)

(defmethod {:init! websocket}
  (lambda (self
           (sock            : StreamSocket)
           (reader          : BufferedReader)
           (writer          : BufferedWriter)
           (server?         : :boolean)
           (proto           : :t)
           (max-frame-size  : :fixnum))
    (unless (fx> max-frame-size 0)
      (raise-bad-argument make-websocket "positive max-frame-size" max-frame-size))
    (set! self.sock sock)
    (set! self.reader reader)
    (set! self.writer writer)
    (set! self.server? server?)
    (set! self.closed? #f)
    (set! self.proto proto)
    (set! self.max-frame-size max-frame-size)
    (set! self.send-mx (make-mutex 'websocket-send))
    (set! self.recv-mx (make-mutex 'websocket-recv))
    (set! self.send-frag-type #f)
    (set! self.recv-frag-type #f)
    (set! self.recv-utf8-tail #f)))

;;; WebSocket interface implementation

;; high level message constructor; dispatches to the appropriate struct in the Message hierarchy
(def (message (type     : :fixnum)
              (data     : :t)
              (partial? : :boolean := #f))
  => Message
  (cond
   ((fx= type +message-text+)
    (TextMessage (message-data->string data) partial?))
   ((fx= type +message-close+)
    (CloseMessage (message-data->string data) partial?))
   ((fx= type +message-binary+)
    (BinaryMessage (message-data->u8vector data) partial?))
   ((fx= type +message-ping+)
    (PingMessage (message-data->u8vector data) partial?))
   ((fx= type +message-pong+)
    (PongMessage (message-data->u8vector data) partial?))
   (else
    (raise-bad-argument message "message type; text, binary, close, ping, or pong" type))))

;; returns the message payload as a u8vector, regardless of the message type
(def (message-data (msg : Message)) => :u8vector
  (cond
   ((BinaryMessage? msg)
    (using (bin msg :- BinaryMessage) bin.data))
   ((TextMessage? msg)
    (string->utf8 (using (txt msg :- TextMessage) txt.data)))
   (else
    (raise-bad-argument message-data "websocket message" msg))))

(def (message-data->string (data : :t)) => :string
  (cond
   ((string? data) data)
   ((u8vector? data) (utf8->string data))
   (else
    (raise-bad-argument message "message data; string or u8vector" data))))

(def (message-data->u8vector (data : :t)) => :u8vector
  (cond
   ((u8vector? data) data)
   ((string? data) (string->utf8 data))
   (else
    (raise-bad-argument message "message data; u8vector or string" data))))

;; Direction-serialized full-duplex send/recv paired with two-phase close:
;; `send` holds `send-mx`, `recv` holds `recv-mx` (so full-duplex send+recv stay
;; 100% concurrent while same-direction concurrent calls never interleave frames),
;; and `close` shuts down `self.sock` FIRST to unblock parked I/O before acquiring
;; `recv-mx` and `send-mx` to recycle `reader`/`writer` buffers safely (Model 34).
(defmethod {send websocket}
  (lambda (self msg)
    (do-with-lock self.send-mx
      (when (struct-atomic-ref websocket self closed? acquire)
        (raise-io-closed send "websocket has been closed" self))
      (let* ((data (message-data msg))
             (len (u8vector-length data))
             (typ msg.type)
             (control? (fx>= typ #x8)))
        (when control?
          (when msg.partial?
            (raise-io-error websocket-send "control frame cannot be fragmented" typ))
          (when (fx> len 125)
            (raise-io-error websocket-send "control frame payload exceeds 125 bytes" len)))
        (if (fx<= len self.max-frame-size)
          (let ((wire-op
                 (cond
                  (control? typ)
                  (self.send-frag-type
                   (unless (fx= typ (:- self.send-frag-type :fixnum))
                     (raise-io-error websocket-send "message type mismatch in fragmented send"
                                     self.send-frag-type typ))
                   0)
                  (else typ)))
                (mask (if self.server? #f (random-bytes 4))))
            (write-frame self.writer data 0 len
                         wire-op
                         (if msg.partial? 0 1)
                         mask)
            (unless control?
              (set! self.send-frag-type (if msg.partial? typ #f))))
          (raise-io-error websocket-send "message exceeds max frame size" len self.max-frame-size))))
    (void))
  interface: WebSocket)

(defmethod {recv websocket}
  (lambda (self)
    (:- (do-with-lock self.recv-mx
          (when (struct-atomic-ref websocket self closed? acquire)
            (raise-io-closed recv "websocket has been closed" self))

          (let* (((values data raw-typ fin) (read-frame self.reader self.max-frame-size self.server?))
                 (partial? (fx= fin 0))
                 (control? (fx>= raw-typ #x8)))
            (when control?
              (unless (memv raw-typ +message-types+)
                (raise-io-error websocket-recv "bad frame type" raw-typ))
              (when partial?
                (raise-io-error websocket-recv "fragmented control frame" raw-typ))
              (when (fx> (u8vector-length data) 125)
                (raise-io-error websocket-recv "control frame payload exceeds 125 bytes"
                                (u8vector-length data))))
            (let ((typ
                   (cond
                    (control? raw-typ)
                    ((fx= raw-typ 0)
                     (let ((ft self.recv-frag-type))
                       (unless ft
                         (raise-io-error websocket-recv "unexpected continuation frame"))
                       (unless partial?
                         (set! self.recv-frag-type #f))
                       (:- ft :fixnum)))
                    ((or (fx= raw-typ +message-text+) (fx= raw-typ +message-binary+))
                     (when self.recv-frag-type
                       (raise-io-error websocket-recv "unexpected data frame during fragmented message"
                                       self.recv-frag-type raw-typ))
                     (when partial?
                       (set! self.recv-frag-type raw-typ))
                     raw-typ)
                    (else
                     (raise-io-error websocket-recv "bad frame type" raw-typ)))))
              (let ((payload
                     (cond
                      ((fx= typ +message-text+)
                       (let* ((tail self.recv-utf8-tail)
                              (combined (if tail
                                          (begin
                                            (set! self.recv-utf8-tail #f)
                                            (u8vector-append (:- tail :u8vector) data))
                                          data))
                              (clen (u8vector-length combined)))
                         (if partial?
                           (let ((end (utf8-complete-prefix-end combined clen)))
                             (when (fx< end clen)
                               (set! self.recv-utf8-tail (subu8vector combined end clen)))
                             (if (fx> end 0) (utf8->string combined 0 end) ""))
                           (utf8->string combined))))
                      ((fx= typ +message-close+)
                       (utf8->string data))
                      (else data))))
                (message typ payload partial?)))))
        Message))
  interface: WebSocket)

;; Base Framing Protocol [RFC 6455]
;;
;;  0                   1                   2                   3
;;  0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1 2 3 4 5 6 7 8 9 0 1
;; +-+-+-+-+-------+-+-------------+-------------------------------+
;; |F|R|R|R| opcode|M| Payload len |    Extended payload length    |
;; |I|S|S|S|  (4)  |A|     (7)     |             (16/64)           |
;; |N|V|V|V|       |S|             |   (if payload len==126/127)   |
;; | |1|2|3|       |K|             |                               |
;; +-+-+-+-+-------+-+-------------+ - - - - - - - - - - - - - - - +
;; |     Extended payload length continued, if payload len == 127  |
;; + - - - - - - - - - - - - - - - +-------------------------------+
;; |                               |Masking-key, if MASK set to 1  |
;; +-------------------------------+-------------------------------+
;; | Masking-key (continued)       |          Payload Data         |
;; +-------------------------------- - - - - - - - - - - - - - - - +
;; :                     Payload Data continued ...                :
;; + - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - +
;; |                     Payload Data continued ...                |
;; +---------------------------------------------------------------+
;;

;; XOR-copy src[src-start .. src-start+count) into dst[0 .. count) with rotating 4-byte mask
;; starting at phase mask-off (0..3), without mutating caller-owned src.
(def (%frame-mask-copy! (dst       :- :u8vector)
                        (src       :- :u8vector)
                        (src-start :- :fixnum)
                        (count     :- :fixnum)
                        (mask      :- :u8vector)
                        (mask-off  :- :fixnum))
  => :void
  (let ()
    (declare (not safe))
    (let ((m0 (##u8vector-ref mask (##fxand mask-off 3)))
          (m1 (##u8vector-ref mask (##fxand (##fx+ mask-off 1) 3)))
          (m2 (##u8vector-ref mask (##fxand (##fx+ mask-off 2) 3)))
          (m3 (##u8vector-ref mask (##fxand (##fx+ mask-off 3) 3)))
          (fast-end (##fxand count -4)))
      (let loop ((j 0) (si src-start))
        (if (##fx< j fast-end)
          (begin
            (##u8vector-set! dst j            (##fxxor (##u8vector-ref src si) m0))
            (##u8vector-set! dst (##fx+ j 1)  (##fxxor (##u8vector-ref src (##fx+ si 1)) m1))
            (##u8vector-set! dst (##fx+ j 2)  (##fxxor (##u8vector-ref src (##fx+ si 2)) m2))
            (##u8vector-set! dst (##fx+ j 3)  (##fxxor (##u8vector-ref src (##fx+ si 3)) m3))
            (loop (##fx+ j 4) (##fx+ si 4)))
          (let tail ((j j) (si si))
            (when (##fx< j count)
              (let ((m (##u8vector-ref mask (##fxand (##fx+ mask-off j) 3))))
                (##u8vector-set! dst j (##fxxor (##u8vector-ref src si) m))
                (tail (##fx+ j 1) (##fx+ si 1)))))))))
  (void))

(def (write-frame (writer : BufferedWriter)
                  (data   : :u8vector)
                  (start  : :fixnum)
                  (end    : :fixnum)
                  (typ    : :fixnum)
                  (fin    : :fixnum)
                  mask)
  => :void
  (let ((dlen (u8vector-length data)))
    (unless (and (fx>= start 0) (fx<= start end) (fx<= end dlen))
      (raise-bad-argument write-frame "valid u8vector slice range" start end dlen)))
  (when mask
    (unless (and (u8vector? mask) (fx>= (u8vector-length mask) 4))
      (raise-bad-argument write-frame "4-byte mask u8vector" mask)))
  (let (head (fxior (if (fx= fin 1) #x80 0) typ))
    (writer.write-u8 head))
  (let ((mask-bit (if mask #x80 0))
        (len (fx- end start)))
    (cond
     ((fx< len 126)
      (writer.write-u8 (fxior mask-bit len)))
     ((fx< len 65536)
      (writer.write-u8 (fxior mask-bit 126))
      (writer.write-u16 len))
     (else
      (writer.write-u8 (fxior mask-bit 127))
      (writer.write-u64 len)))
    (if mask
      (begin
        (writer.write mask 0 4)
        (when (fx> len 0)
          (let* ((chunk-cap (fxmin len default-buffer-size))
                 (scratch (buffer-cache.get chunk-cap)))
            (unwind-protect
              (let ((cap (u8vector-length scratch)))
                (let loop ((pos start) (written 0))
                  (when (fx< pos end)
                    (let ((n (fxmin cap (fx- end pos))))
                      (%frame-mask-copy! scratch data pos n mask (fxand written 3))
                      (writer.write scratch 0 n)
                      (loop (fx+ pos n) (fx+ written n))))))
              (buffer-cache.put! scratch)))))
      (when (fx> len 0)
        (writer.write data start end))))
  (writer.flush))

(def +ws-max-u63+ #x7fffffffffffffff)

(def (read-frame (reader         : BufferedReader)
                 (max-frame-size : :fixnum)
                 (require-mask?  : :boolean := #f))
  => :values
  (def typ #f)
  (def fin #f)
  (def mask #f)
  (def len #f)

  (let (head (reader.read-u8!))
    (unless (fx= (fxand head #x70) 0)
      (raise-io-error websocket-recv "non-zero RSV bits in frame header" head))
    (set! fin (fxarithmetic-shift-right head 7))
    (set! typ (fxand head #x0f)))
  (let (pbyte (reader.read-u8!))
    (let ((mask? (fx= (fxand pbyte #x80) #x80))
          (plen0 (fxand pbyte #x7f)))
      (when (and require-mask? (not mask?))
        (raise-io-error websocket-recv "unmasked client frame"))
      (cond
       ((fx< plen0 126)
        (set! len plen0))
       ((fx= plen0 126)
        (set! len (reader.read-u16)))
       (else
        (let ((u64 (reader.read-u64)))
          (when (> u64 +ws-max-u63+)
            (raise-io-error websocket-recv "invalid 64-bit frame length (MSB set)" u64))
          (set! len u64))))
      (when mask?
        (set! mask (make-u8vector 4))
        (reader.read mask 0 4 4))))

  (when (or (not (fixnum? len)) (fx< len 0) (fx> len max-frame-size))
    (raise-io-error websocket-recv "oversize frame" len max-frame-size))
  (let ((flen (:- len :fixnum)))
    (let (data (make-u8vector flen))
      (when (fx> flen 0)
        (reader.read data 0 flen flen)
        (when mask
          (frame-mask! data 0 flen mask)))
      (values data typ fin))))

(def (frame-mask! (data  : :u8vector)
                  (start : :fixnum)
                  (end   : :fixnum)
                  (mask  : :u8vector))
  => :void
  (let ((dlen (u8vector-length data)))
    (unless (and (fx>= start 0) (fx<= start end) (fx<= end dlen))
      (raise-bad-argument frame-mask! "valid u8vector slice range" start end dlen)))
  (unless (fx>= (u8vector-length mask) 4)
    (raise-bad-argument frame-mask! "4-byte mask u8vector" mask))
  (let ()
    (declare (not safe))
    (let ((m0 (##u8vector-ref mask 0))
          (m1 (##u8vector-ref mask 1))
          (m2 (##u8vector-ref mask 2))
          (m3 (##u8vector-ref mask 3))
          (fast-end (##fx+ start (##fxand (##fx- end start) -4))))
      (let lp ((i start))
        (if (##fx< i fast-end)
          (begin
            (##u8vector-set! data i           (##fxxor (##u8vector-ref data i) m0))
            (##u8vector-set! data (##fx+ i 1) (##fxxor (##u8vector-ref data (##fx+ i 1)) m1))
            (##u8vector-set! data (##fx+ i 2) (##fxxor (##u8vector-ref data (##fx+ i 2)) m2))
            (##u8vector-set! data (##fx+ i 3) (##fxxor (##u8vector-ref data (##fx+ i 3)) m3))
            (lp (##fx+ i 4)))
          (let tail ((i i) (mi 0))
            (when (##fx< i end)
              (##u8vector-set! data i (##fxxor (##u8vector-ref data i) (##u8vector-ref mask mi)))
              (tail (##fx+ i 1) (##fx+ mi 1))))))))
  (void))

(defmethod {protocol websocket}
  &websocket-proto
  interface: WebSocket)

(defmethod {max-frame-size websocket}
  &websocket-max-frame-size
  interface: WebSocket)

;; Closer interface implementation
(defmethod {close websocket}
  (lambda (self)
    (when (##not (struct-atomic-cas! websocket self closed? #f #t sequentially-consistent))
      ;; Phase 1: Close underlying socket FIRST outside send-mx/recv-mx so any
      ;; parked send/recv unblocks immediately without lock inversion (Model 34).
      ;; Phase 2: Acquire each direction mutex before closing reader/writer so
      ;; buffer-cache.put! can never recycle bio.buf while send/recv is active.
      (unwind-protect
        (ignore-errors (self.sock.close))
        (unwind-protect
          (do-with-lock self.recv-mx
            (ignore-errors (self.reader.close)))
          (do-with-lock self.send-mx
            (ignore-errors (self.writer.close)))))))
  interface: Closer)

;;; NetworkTimeout interface implementation passthrough
(implement NetworkTimeout websocket
  (set-input-timeout!
   (lambda (self timeo)
     (self.sock.set-input-timeout! timeo)))
  (set-output-timeout!
   (lambda (self timeo)
     (self.sock.set-output-timeout! timeo))))

;;; Socket interface implementation passthrough
(implement Socket websocket
  (domain
   (lambda (self)
     (self.sock.domain)))
  (address
   (lambda (self)
     (self.sock.address)))
  (peer-address
   (lambda (self)
     (self.sock.peer-address)))
  (getsockopt
   (lambda (self opt)
     (self.sock.getsockopt opt)))
  (setsockopt
   (lambda (self opt arg)
     (self.sock.setsockopt opt arg))))
