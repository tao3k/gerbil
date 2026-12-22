;;; -*- Gerbil -*-
;;; © vyzo and Gerbil contributors
(import :std/cli/getopt
        :std/error
        :std/io
        :std/log
        :std/net/address)
(export main)

(def (main . args)
  (call-with-getopt
   (lambda (options)
     (let ((local (string->address (hash-ref options 'local)))
           (remote (string->address (hash-ref options 'remote))))
       (serve local (resolve->endpoint remote))))
   args
   program: "tcp-proxy"
   help: "Forward TCP connections to a fixed destination"
   (argument 'local help: "listen address, e.g. inet4:127.0.0.1:9000")
   (argument 'remote help: "destination, e.g. inet4:127.0.0.1:8000")))

(def (serve (local : InetAddress) (remote : InetAddress))
  (let (listener (tcp-listen local))
    (try
     (while #t
       (let (client (listener.accept))
         (spawn proxy client remote)))
     (finally (listener.close)))))

(def (proxy (client : StreamSocket) (remote : InetAddress))
  (try
   (let (server (tcp-connect remote))
     (try
      (let (upload (spawn relay client server))
        (relay server client)
        (thread-join! upload))
      (finally (server.close))))
   (catch (e) (log.error "proxy connection failed" exception: (exception->string e)))
   (finally (client.close))))

(def (relay (source : StreamSocket) (destination : StreamSocket))
  (try
   (let (writer (destination.writer))
     (io-copy! (source.reader) writer)
     (writer.close))
   (catch (e)
     ;; Wake the other direction if it is waiting for input.
     (source.close)
     (destination.close)
     (log.error "proxy copy failed" exception: (exception->string e)))))
