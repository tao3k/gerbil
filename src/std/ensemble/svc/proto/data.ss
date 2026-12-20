;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Capability-scoped one-shot downloads over Host streams
(import :std/error
        :std/interface
        :std/io
        :std/crypto/random
        :std/encoding/base64
        :std/encoding/zlib
        :std/serde/interface
        :std/serde/deserialize
        :std/ensemble/host/interface
        (only-in :std/ensemble/ucan/interface Token DELEGATE))
(export (struct-out DataTransfer)
        (interface-out DataReceiver)
        serve-data!
        open-data-reader
        publish-data!
        new-download-handler
        new-upload-handler
        send-data!)

(defclass DataTransfer
  ((protocol :  :string)
   (token    :  Token)
   (encoding :~ (one-of none zlib) := 'none)
   (live     :  :boolean := #f))
  final: #t)

(defobject-untaint DataTransfer)

;; Host gives exactly one callback ownership: stream, expiration, or removal.
;; A consumed registration never receives a later cleanup notification.
(defclass data-handler
  ((source   :- Reader)
   (encoding :~ (one-of none zlib)))
  final: #t transparent: #f)

;; Ownership of source transfers on entry. Failed publication closes it; successful
;; publication transfers cleanup to the handler, including if never downloaded.
(def (serve-data! (host     : Host)
                  (client   : :string)
                  (source   : Reader)
                  (expire   : :integer)
                  encoding: (encoding :~ (one-of none zlib) := 'none))
  => DataTransfer
  (publish-data! host client (new-download-handler source encoding: encoding)
                 expire encoding: encoding))

;; Handler ownership transfers on entry, including failed registration.
(def (publish-data! (host    : Host)
                    (client  : :string)
                    (handler : StreamHandler)
                    (expire  : :integer)
                    encoding: (encoding :~ (one-of none zlib) := 'none)
                    live: (live : :boolean := #f))
  => DataTransfer
  (let (published? #f)
    (unwind-protect!
      (using ((control (host.network-control) : NetworkControl)
              (context (host.capability-context) : CapabilityContext))
        (let* ((protocol (string-append "/tmp/data/"
                          (base64-encode (random-bytes 32) padding: #f urlsafe: #t)))
               (token (context.grant! DELEGATE client (control.host) protocol expire))
               (transfer (DataTransfer protocol: protocol token: token encoding: encoding live: live)))
          (control.add-stream-handler! protocol handler expire: expire one-shot: #t)
          (set! published? #t)
          transfer))
      (unless published? (handler.on-remove)))))

(def (new-download-handler (source : Reader)
                            encoding: (encoding :~ (one-of none zlib) := 'none))
  => StreamHandler
  (StreamHandler (data-handler source: source encoding: encoding)))

;; The caller owns the returned Reader. Closing it aborts the stream, including
;; when it is wrapped by the inflater. No bytes travel in the actor reply.
(def (open-data-reader (host     : Host)
                       (server   : :string)
                       (transfer : DataTransfer))
  => Reader
  (using ((control (host.network-control) : NetworkControl)
          (stream (control.open-stream! server transfer.protocol transfer.token
                                        expire: transfer.token.expire) : Stream))
    (let (transferred? #f)
      (unwind-protect!
        (begin
          ;; Finite downloads can half-close immediately. Live subscriptions keep
          ;; this direction open so the server can wait for client disconnect.
          (unless transfer.live
            (using (writer (stream.writer) : Writer)
              (writer.close)))
          (begin0
            (case transfer.encoding
              ((none) (stream.reader))
              (else (open-inflate-reader (stream.reader))))
            (set! transferred? #t)))
        (unless transferred? (stream.close))))))

(def (data-handle-stream! (self   : data-handler)
                          (stream : Stream))
  => :void
  (using (writer (case self.encoding
                   ((none) (stream.writer))
                   ((zlib) (open-deflate-writer (stream.writer))))
                 : Writer)
    (let (complete? #f)
      (unwind-protect!
        (begin
          (io-copy! self.source writer)
          ;; Compressor close finalizes compression and closes the stream writer.
          (writer.close)
          (set! complete? #t))
        (unless complete?
          ;; Abort before compressor cleanup, so a failed copy cannot emit a
          ;; successful compressed terminator or graceful FIN.
          (ignore-errors (stream.close))
          (ignore-errors (writer.close)))
        (self.source.close)))))

(def (data-handler-close (self : data-handler))
  => :void
  (self.source.close))

(implement StreamHandler data-handler
  (handle-stream! __data-handle-stream!)
  (on-expire __data-handler-close)
  (on-remove __data-handler-close))


;; The receiver owns its Writer. commit! publishes after that Writer is closed;
;; close releases resources and discards any unpublished data. Both are local APIs.
(interface (DataReceiver Closer)
  (writer)
  => Writer
  (commit!)
  => :void)

(defclass upload-handler
  ((receiver : DataReceiver)
   (size     :~ nonnegative-integer? :- :integer)
   (encoding :~ (one-of none zlib)))
  final: #t)

;; Closing a decoder must release zlib state without aborting the response half.
(defstruct borrowed-data-reader
  ((reader : Reader)))

(implement Closer borrowed-data-reader
  (close (lambda (_) (void))))
(implement Reader borrowed-data-reader
  (read (lambda (self buffer start end need)
          (self.reader.read buffer start end need))))

(def (new-upload-handler (receiver : DataReceiver)
                          (size     :~ nonnegative-integer? :- :integer)
                          encoding: (encoding :~ (one-of none zlib) := 'none))
  => StreamHandler
  (StreamHandler (upload-handler receiver: receiver size: size encoding: encoding)))

(def (upload-handle-stream! (self   : upload-handler)
                            (stream : Stream))
  => :void
  (unwind-protect!
    (call-with-buffered-reader (Reader (borrowed-data-reader (stream.reader)))
      (lambda ((wire : BufferedReader))
        (using (writer (self.receiver.writer) : Writer)
          (call-with-buffered-reader
           (case self.encoding
             ((none) wire)
             ((zlib) (open-inflate-reader (Reader (borrowed-data-reader (Reader wire))) strict: #t)))
           (lambda ((reader : BufferedReader))
             (using (input (delimit-reader (Reader reader) self.size) : Reader)
               (io-copy! input writer)
               (unless (zero? (delimited-remaining input))
                 (raise-io-error upload-handle-stream! "incomplete upload"
                                 remaining: (delimited-remaining input))))
             (unless (eof-object? (reader.peek-u8))
               (raise-io-error upload-handle-stream! "upload size exceeded" expected: self.size))
             ;; Require the sender's FIN as well as the compressed end marker.
             (unless (eof-object? (wire.peek-u8))
               (raise-io-error upload-handle-stream! "trailing upload data"))
             (writer.close)
             (self.receiver.commit!)
             (using (reply (stream.writer) : Writer)
               ;; v1 completion: a single success byte, then FIN. Failure aborts.
               (reply.write #u8(1))
               (reply.close)))))))
    (self.receiver.close)))

(def (upload-handler-close (self : upload-handler))
  => :void
  (self.receiver.close))

(implement StreamHandler upload-handler
  (handle-stream! __upload-handle-stream!)
  (on-expire __upload-handler-close)
  (on-remove __upload-handler-close))

;; Borrow source. Success means the receiver committed, not merely local FIN.
(def (send-data! (host     : Host)
                 (server   : :string)
                 (transfer : DataTransfer)
                 (source   : Reader))
  => :void
  (using ((control (host.network-control) : NetworkControl)
          (stream (control.open-stream! server transfer.protocol transfer.token
                                        expire: transfer.token.expire) : Stream))
    (unwind-protect!
      (using (writer (case transfer.encoding
                       ((none) (stream.writer))
                       ((zlib) (open-deflate-writer (stream.writer)))) : Writer)
        (let (sent? #f)
          (unwind-protect!
            (begin
              (io-copy! source writer)
              (writer.close)
              (set! sent? #t)
              (call-with-buffered-reader (stream.reader)
                (lambda ((reader : BufferedReader))
                  (unless (and (eqv? (reader.read-u8) 1)
                               (eof-object? (reader.peek-u8)))
                    (raise-io-error send-data! "invalid upload completion")))))
            (unless sent?
              (ignore-errors (stream.close))
              (ignore-errors (writer.close))))))
      (stream.close))))
