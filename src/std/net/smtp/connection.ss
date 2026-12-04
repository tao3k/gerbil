;;; -*- Gerbil -*-
;;; © gerbil contributors
;;; SMTP connection setup and STARTTLS
(import :std/error
        :std/io
        :std/io/bio/buffer
        :std/net/address
        (only-in :std/net/address/parser string->dns-address)
        :std/net/ssl
        :std/time/timeout
        ./interface
        ./session
        ./client
        ./data)
(export smtp-connect (struct-out smtp-connection))

(def (ehlo-starttls-line? (line : :string))
  => :boolean
  (let ((len (string-length line)))
    (and (fx>= len 12)
         (string-ci=? (substring line 4 12) "STARTTLS")
         (let loop ((i 12))
           (or (fx= i len)
               (and (char=? (string-ref line i) #\space)
                    (loop (fx+ i 1))))))))

(defstruct (smtp-connection client-session)
  ((ehlo : :list))
  final: #t)

(defmethod {keywords smtp-connection}
  (lambda (self)
    (map (lambda (line)
           (if (fx> (string-length line) 4)
             (substring line 4 (string-length line))
             ""))
         (cdr self.ehlo)))
  interface: SMTP)

(def (smtp-connect (address :~ (lambda (x) (or (string? x) (Address? x))))
                   timeout: (timeo :~ timeout? := 5)
                   input-timeout: (itimeo :~ timeout? := #f)
                   domain: (domain : :string := (##host-name))
                   tls: (tls :~ (lambda (x) (memq x '(#t #f maybe))) := 'maybe)
                   ssl-context: (context :~ SSL_CTX? :- :foreign
                                         := (default-client-ssl-context)))
  => SMTP
  (smtp-check-line domain)
  (let* ((addr (if (string? address)
                 (if (ormap (lambda (prefix) (string-prefix? prefix address))
                            '("inet4:" "inet6:" "dns:" "unix:"))
                   (string->address address)
                   (string->dns-address address))
                 address))
         (deadline
          (timeout->deadline
           (if (IOTimeout? timeo) timeo (IOTimeout timeo))))
         (input-timeout (if (IOTimeout? itimeo) itimeo (IOTimeout itimeo)))
         (sock #f)
         (reader #f)
         (writer #f)
         (conn #f)
         (handed-off? #f))
    (:- (unwind-protect
          (begin
            (set! sock (tcp-connect (resolve->endpoint addr) deadline))
            (set! reader (open-buffered-reader (StreamSocket-reader sock)))
            (set! writer (open-buffered-writer (StreamSocket-writer sock)))
            (set! conn (make-smtp-connection sock
                                             reader
                                             (smtp-data-writer writer)
                                             #f []))
            (using (conn conn :- smtp-connection)
              (set! conn.this (SMTP conn))
              ;; Enforce overall connect deadline across greeting, EHLO, and STARTTLS.
              (conn.sock.set-input-timeout! deadline)
              (conn.sock.set-output-timeout! deadline)
              (smtp-expect (conn.this.read-lines) "220")
              (set! conn.ehlo (smtp-expect (conn.this.EHLO domain) "250"))
              (let (starttls? (ormap ehlo-starttls-line? (cdr conn.ehlo)))
                (cond
                 ((and tls starttls?)
                  (smtp-expect (conn.this.STARTTLS) "220")
                  (unless (fxzero? (conn.reader.available))
                    (raise-io-error smtp-connect "Unexpected buffered plaintext after STARTTLS"))
                  (let (tls-sock #f)
                    (set! tls-sock (ssl-client-upgrade conn.sock
                                                       timeout: deadline
                                                       context: context
                                                       host: (resolve->host addr)))
                    (session-put-socket! conn tls-sock))
                  (conn.sock.set-input-timeout! deadline)
                  (conn.sock.set-output-timeout! deadline)
                  ;; TLS discards the pre-upgrade capabilities; EHLO starts afresh.
                  (set! conn.ehlo (smtp-expect (conn.this.EHLO domain) "250")))
                 ((eq? tls #t)
                  (raise-io-error smtp-connect "SMTP server does not advertise STARTTLS" address))))
              (conn.sock.set-input-timeout! input-timeout)
              (conn.sock.set-output-timeout! !NoTimeout)
              (set! handed-off? #t)
              conn.this))
          (unless handed-off?
            (if conn
              (session-close! conn)
              (begin
                (when sock (ignore-errors (StreamSocket-close sock)))
                (when reader (ignore-errors (Closer-close reader)))
                (when writer (ignore-errors (Closer-close writer)))))))
        SMTP)))
