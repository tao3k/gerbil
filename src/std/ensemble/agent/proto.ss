;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; One versioned request and one reply per local stream.
(import :std/error
        :std/io
        :std/encoding/json
        :std/vector/u8vector
        (only-in :std/ensemble/keystore/crypto wipe-keystore-bytes!))
(export call-with-agent-frame
        write-agent-frame
        read-agent-message
        write-agent-message
        check-agent-directory!)

;; Check both ends, including explicit socket paths. POSIX user-name obtains
;; the account for the effective uid. The ancestors must be trusted.
(def (check-agent-directory! (path : :string))
  => :void
  (let* ((dir (path-strip-trailing-directory-separator (path-directory (path-expand path))))
         (info (file-info dir #f)))
    (unless (and (eq? (file-info-type info) 'directory)
                 (= (file-info-owner info) (user-info-uid (user-info (user-name))))
                 (zero? (bitwise-and (file-info-mode info) #o077)))
      (raise-io-error check-agent-directory! "agent requires a private socket directory" dir))))

(def frame-limit 131072)

(def (read-exactly! (input : Reader)
                    (bytes : :u8vector))
  (let (len (u8vector-length bytes))
    (unless (= (input.read bytes 0 len len) len)
      (raise-io-error read-agent-message "truncated agent frame"))))

;; The callback borrows the payload. Wipe it even after a short read.
(def (call-with-agent-frame (socket : StreamSocket)
                            (proc   : :procedure))
  => :t
  (using (input (socket.reader) : Reader)
    (let (header (make-u8vector 4))
      (read-exactly! input header)
      (let (len (&u8vector-uint-ref/be header 0 4))
        (unless (<= 1 len frame-limit)
          (raise-io-error read-agent-message "invalid agent frame size" len))
        (let (bytes (make-u8vector len))
          (unwind-protect!
            (begin (read-exactly! input bytes) (proc bytes))
            (wipe-keystore-bytes! bytes)))))))

(def (write-agent-frame (socket : StreamSocket)
                        (bytes  : :u8vector))
  => :void
  (let ((len (u8vector-length bytes)) (header (make-u8vector 4)))
    (unless (<= 1 len frame-limit)
      (raise-io-error write-agent-frame "invalid agent frame size" len))
    (&u8vector-uint-set!/be header 0 len 4)
    (using (output (socket.writer) : Writer)
      (output.write header)
      (output.write bytes)
      (void))))

(def (read-agent-message (socket : StreamSocket))
  => :list
  (match (call-with-agent-frame socket u8vector->json)
    ([1 . body] body)
    (else (raise-io-error read-agent-message "invalid agent protocol version"))))

(def (write-agent-message (socket : StreamSocket)
                          (body   : :list))
  => :void
  (write-agent-frame socket (json->u8vector (cons 1 body))))
