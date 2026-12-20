;;; -*- Gerbil -*-
;;; Private rendezvous between the execution owner and each child incarnation.
(import :std/error
        :std/io
        :std/format
        :std/time/timeout
        (only-in :std/string/path subpath?)
        :std/net/address
        :std/net/address/serde
        :std/vector/u8vector
        :std/serde/interface
        :std/serde/deserialize
        :std/ensemble/server/interface
        (only-in :std/ensemble/host/interface Host Host-network-control NetworkControl NetworkControl-host)
        (only-in :std/ensemble/keystore/crypto wipe-keystore-bytes! keystore-max-file-size)
        (only-in :std/ensemble/svc/sys/cap/interface Cap Cap-input-anchors Cap-roots)
        ./interface)
(export (struct-out SubserverBootstrap rendezvous)
        container-slot container-rendezvous
        call-with-rendezvous call-with-bootstrap bootstrap-send await-subserver)

(def container-slot "/execution/subserver")
(def container-rendezvous "/execution/bootstrap")

(defclass SubserverBootstrap
  ((program    :  ExecSubserver)
   (directory  :  :string)
   (roots      :  :list)
   (anchors    :  :list)
   (cgroup     :? :string)
   (announce   :~ (maybe (list-of? Address?)) := #f))
  final: #t)

(defobject-untaint SubserverBootstrap)

(defstruct rendezvous
  ((path     : :string)
   (listener : ServerSocket)
   (home     : :string)
   (secret   : :u8vector))
  final: #t transparent: #f)

(def (call-with-rendezvous (program : ExecSubserver)
                           (base : :string)
                           (proc : :procedure))
  => :t
  (let* ((slot (path-expand program.name (path-expand "subservers" base)))
         (home (path-expand "server" slot))
         (directory (make-temporary-file-name "gx-")))
    (create-directory* slot #o700)
    (using ((server (current-server) : Server)
            (name (subpath? slot (server.directory)) : :string)
            (secret (or (server.subserver-passphrase name (not (or program.provisioned (file-exists? home))))
                        (raise-context-error Exec.execute "missing parent keystore passphrase" name))
                    : :u8vector))
      (unwind-protect
        (begin
          (create-directory [path: directory permissions: #o700])
          (unwind-protect
            (let (path (path-expand "ready" directory))
              (using (listener (unix-listen (UnixAddress path)) : ServerSocket)
                (unwind-protect
                  (proc (rendezvous path listener home secret))
                  (listener.close))))
            (clear-temporary-file! directory)))
        (wipe-keystore-bytes! secret)))))

(def (bootstrap-send (socket : StreamSocket) (value : :t))
  => :void
  (call-with-buffered-writer (socket.writer)
    (lambda ((writer : BufferedWriter))
      (write-object writer value)
      (writer.write-newline))))

(def (bootstrap-receive (socket : StreamSocket))
  => :t
  (call-with-buffered-reader (socket.reader) read-object))

;; Keep the unlock bytes out of serialized objects, diagnostics and shared IO buffers.
(def (call-with-bootstrap (socket : StreamSocket) (proc : :procedure))
  => :t
  (using (input (socket.reader) : Reader)
    (let (header (make-u8vector 4))
      (input.read header 0 4 4)
      (let (length (&u8vector-uint-ref/be header 0 4))
        (unless (<= length keystore-max-file-size)
          (raise-io-error ExecSubserver "invalid bootstrap credential length"))
        (let (bytes (make-u8vector length))
          (unwind-protect
            (begin
              (input.read bytes 0 length length)
              (proc (: (bootstrap-receive socket) SubserverBootstrap) bytes))
            (wipe-keystore-bytes! bytes)))))))

(def (await-subserver (endpoint : rendezvous)
                      (program : ExecSubserver)
                      (root :? :string)
                      (first? : :boolean)
                      (announce :~ (maybe (list-of? Address?)) := #f))
  => SubserverInfo
  (endpoint.listener.set-input-timeout! (timeout->deadline (and first? 30)))
  (using ((peer (endpoint.listener.accept) : StreamSocket)
          (server (current-server) : Server)
          (host (server.host) : Host)
          (network (host.network-control) : NetworkControl)
          (cap (server.capabilities) : Cap))
    (unwind-protect
      (begin
        (peer.set-input-timeout! (timeout->deadline 30))
        (peer.set-output-timeout! (timeout->deadline 30))
        (using (output (peer.writer) : Writer)
          (let (header (make-u8vector 4))
            (&u8vector-uint-set!/be header 0 (u8vector-length endpoint.secret) 4)
            (output.write header)
            (output.write endpoint.secret)))
        (bootstrap-send peer
          (SubserverBootstrap program: program
                              directory: (if program.container (path-expand "server" container-slot) endpoint.home)
                              roots: (if program.provisioned [(network.host)] (cap.roots))
                              anchors: (if program.provisioned [] (cap.input-anchors))
                              cgroup: root announce: announce))
        (let (value (bootstrap-receive peer))
          (when (string? value) (raise-context-error Exec.execute "subserver startup failed" value))
          (: value SubserverInfo)))
      (peer.close))))
