(import :std/test
        :std/error
        :std/net/http/server
        :std/net/address
        :std/log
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
            path: "/chat" (websocket-request-handler ws-echo select-chat)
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
      (let (ws (websocket-connect (string-append "ws://" server-address "/binary")))
        (check (ws.protocol) => #f)
        (let* ((payload '#u8(1 2 3))
               (expected (u8vector-copy payload)))
          (ws.send (BinaryMessage payload))
          (let (reply (ws.recv))
            (check (message-data reply) => expected)
            (check reply.type => +message-binary+))
          (ws.send (CloseMessage "goodbye"))
          (ws.close))))

    (test-case "echo text"
      (let (ws (websocket-connect (string-append "ws://" server-address "/text")))
        (let* ((payload "hello")
               (expected (string->utf8 payload)))
          (ws.send (TextMessage payload))
          (let (reply (ws.recv))
            (check (message-data reply) => expected)
            (check reply.type => +message-text+))
          (ws.send (CloseMessage "goodbye"))
          (ws.close))))

    (test-case "select protocol"
      (let (ws (websocket-connect (string-append "ws://" server-address "/text")
                                  protocol: "proto-a,proto-b"))
        (check (ws.protocol) => "proto-a")
        (ws.send (CloseMessage "goodbye"))
        (ws.close)))

    (test-case "custom protocol selection"
      (let (url (string-append "ws://" server-address "/chat"))
        (let (ws (websocket-connect url protocol: "other,chat"))
          (check (ws.protocol) => "chat")
          (ws.send (CloseMessage "goodbye"))
          (ws.close))
        (check-exception (websocket-connect url protocol: "other") io-error?)))))

(def (select-chat (protocols : (List :string)))
  => (Maybe :string)
  (and (member "chat" protocols) "chat"))

(def (ws-echo (ws : WebSocket))
  (let lp ()
    (let (next (ws.recv))
      (if (eq? next.type +message-close+)
        (ws.close)
        (begin
          (ws.send next)
          (lp))))))
