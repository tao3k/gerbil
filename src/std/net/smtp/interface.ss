;;; -*- Gerbil -*-
;;; © gerbil contributors
;;; SMTP session interface
(import :std/io
        :std/net/address
        :std/os/sockopt
        :std/time/timeout)
(export #t)

(interface (SMTP Socket)
  (send-mail (return-path  : :string)
             (forward-path : (U :string (List :string))) . data)
  => (List :string)
  (send-command (cmd : (U :string :u8vector))) => :void
  (read-all) => :u8vector
  (read-lines) => (List :string)
  (keywords) => (List :string)
  (socket) => StreamSocket
  (reader) => BufferedReader
  (writer) => BufferedWriter
  (EHLO (domain-or-address : :string)) => (List :string)
  (HELO (domain : :string)) => (List :string)
  (MAIL (from : :string)) => (List :string)
  (RCPT (to : :string)) => (List :string)
  (DATA) => (List :string)
  (RSET) => (List :string)
  (NOOP (str : :string := "")) => (List :string)
  (QUIT) => (List :string)
  (VRFY (address : :string)) => (List :string)
  (STARTTLS) => (List :string))
