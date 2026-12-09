(import :std/test
        :std/error
        :std/io
        :std/net/http/server
        :std/net/address
        :std/log
        :std/sync/barrier
        ./api
        ./socket)
(export websocket-test test-setup! test-cleanup!)

(def server #f)
(def server-address "127.0.0.1:29998")
(def listen-address (string-append "inet4:" server-address))

(def (test-setup!)
  (set! server
    (new-http-server
     (ServerConfig
      mux: (new-static-mux
            path: "/binary" (websocket-request-handler ws-echo car)
            path: "/text" (websocket-request-handler ws-echo))
      log: (stderr-log-sink)
      listen: [listen-address])))
  (using (server : Server)
    (server.start!)))

(def (test-cleanup!)
  (when server
    (using (server : Server)
      (server.stop!))
    (set! server #f)))

(def websocket-test
  (test-suite "websocket"
    (test-case "echo binary"
      (using (ws (websocket-connect (string-append "ws://" server-address "/binary")) : WebSocket)
        (let* ((payload (u8vector 1 2 3 4 5 6 7 8 9))
               (expected (u8vector-copy payload)))
          (ws.send (BinaryMessage payload))
          ;; Client masking MUST NOT mutate caller's BinaryMessage payload in place.
          (check payload => expected)
          (using (reply (ws.recv) : Message)
            (check (message-data reply) => expected)
            (check reply.type => +message-binary+))
          ;; Zero-length frames (empty binary / empty text) must round-trip cleanly.
          (ws.send (BinaryMessage '#u8()))
          (using (empty-bin (ws.recv) : Message)
            (check (message-data empty-bin) => '#u8())
            (check empty-bin.type => +message-binary+))
          (ws.send (TextMessage ""))
          (using (empty-txt (ws.recv) : Message)
            (check (message-data empty-txt) => '#u8())
            (check empty-txt.type => +message-text+))
          (ws.send (CloseMessage "goodbye"))
          (ws.close))))

    (test-case "read-frame 64-bit bignum length and frame-mask! bounds validation"
      ;; 64-bit length >= 2^61 (bignum on 64-bit Gambit) and MSB-set must raise IOError, not UB.
      (let ((r1 (open-buffered-reader '#u8(#x82 #x7f #x20 #x00 #x00 #x00 #x00 #x00 #x00 #x00)))
            (r2 (open-buffered-reader '#u8(#x82 #x7f #x80 #x00 #x00 #x00 #x00 #x00 #x00 #x01))))
        (check-exception (read-frame r1 default-max-frame-size) IOError?)
        (check-exception (read-frame r2 default-max-frame-size) IOError?))
      (check-exception (frame-mask! (make-u8vector 4) -1 4 '#u8(1 2 3 4)) ContractViolation?)
      (check-exception (frame-mask! (make-u8vector 4) 0 5 '#u8(1 2 3 4)) ContractViolation?)
      (check-exception (frame-mask! (make-u8vector 4) 0 4 '#u8(1 2 3)) ContractViolation?)
      ;; M26: RFC 6455 masked server frame rejection, control frame validation, close code wire encoding
      (let ((masked-srv (open-buffered-reader '#u8(#x82 #x81 #x01 #x02 #x03 #x04 #x40)))
            (frag-ping  (open-buffered-reader '#u8(#x09 #x00)))
            (big-ping   (open-buffered-reader '#u8(#x89 #x7e #x00 #x7e))))
        (check-exception (read-frame masked-srv default-max-frame-size #f) IOError?)
        (check-exception (read-frame frag-ping default-max-frame-size #f) IOError?)
        (check-exception (read-frame big-ping default-max-frame-size #f) IOError?))
      (check (%decode-close-payload '#u8()) => "")
      (check (%decode-close-payload '#u8(#x03 #xe8 #x62 #x79 #x65)) => "bye")
      (check (%encode-close-payload (string->utf8 "bye")) => '#u8(#x03 #xe8 #x62 #x79 #x65))
      (check-exception (%decode-close-payload '#u8(#x03)) IOError?)
      (check-exception (%decode-close-payload '#u8(#x03 #xed)) IOError?))

    (test-case "echo text"
      (using (ws (websocket-connect (string-append "ws://" server-address "/text")) : WebSocket)
        (let* ((payload "hello")
               (expected (string->utf8 payload)))
          (ws.send (TextMessage payload))
          (using (reply (ws.recv) : Message)
            (check (message-data reply) => expected)
            (check reply.type => +message-text+))
          (ws.send (CloseMessage "goodbye"))
          (ws.close))))

    (test-case "select protocol"
      (using (ws (websocket-connect (string-append "ws://" server-address "/text")
                                    protocol: "proto-a,proto-b") : WebSocket)
        (check (ws.protocol) => "proto-a")
        (ws.send (CloseMessage "goodbye"))
        (ws.close)))

    (test-case "SMP concurrent websocket close vs recv/send"
      (let* ((vm-cores (##current-vm-processor-count))
             (build-cores (let ((s (getenv "GERBIL_BUILD_CORES" #f)))
                            (let ((v (and s (string->number s))))
                              (if (and (fixnum? v) (fx> v 0)) v 0))))
             (cores (max 4 (if (fx> vm-cores 1) vm-cores build-cores)))
             (nworkers (fx* 2 cores)))
        (let loop ((round 0))
          (when (fx< round 4)
            (using (ws (websocket-connect (string-append "ws://" server-address "/text")) : WebSocket)
              (let* ((bar (make-barrier (fx+ nworkers 1)))
                     (workers
                      (let mk ((i 0) (acc []))
                        (if (fx< i nworkers)
                          (mk (fx+ i 1)
                              (cons
                               (spawn/name `(smp-ws-w ,round ,i)
                                 (lambda ()
                                   (barrier-post! bar)
                                   (barrier-wait! bar)
                                   (with-catch
                                    (lambda (_) 'ok)
                                    (lambda ()
                                      (cond
                                       ((fx= (fxmodulo i 3) 0)
                                        (ws.recv))
                                       ((fx= (fxmodulo i 3) 1)
                                        (ws.send (TextMessage "ping")))
                                       (else
                                        (ws.close)))
                                      'ok))))
                               acc))
                          acc))))
                (barrier-post! bar)
                (barrier-wait! bar)
                (for-each (lambda (th) (check (thread-join! th 5.0) => 'ok)) workers)
                ;; Idempotent close + post-close send/recv cleanly raise io-closed-error?
                (ws.close)
                (check-exception (ws.send (TextMessage "after-close")) io-closed-error?)
                (check-exception (ws.recv) io-closed-error?)))
            (loop (fx+ round 1))))))))

(def (ws-echo ws)
  (using (ws : WebSocket)
    (let lp ()
      (using (next (ws.recv) : Message)
        (if (eq? next.type +message-close+)
          (ws.close)
          (begin
            (ws.send next)
            (lp)))))))