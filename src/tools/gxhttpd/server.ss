;;; -*- Gerbil -*-
;;; © vyzo
(import :std/io
        :std/log
        :std/net/http/server
        :std/net/http/server/log
        :std/net/http/server/mux/dynamic
        :std/os/sockopt
        ./config)
(export run-server!)

(def (run-server! (cfg : Config))
  (let ((options (if cfg.reuse-port
                  (cons [SOL_SOCKET.SO_REUSEPORT . 1] default-listen-sockopts)
                  default-listen-sockopts))
        (sink (new-log-rotate-sink
               (LogRotateOpt name: "/net/httpd" file: "request.log" dir: cfg.log-dir
                             write: write-request-log))))
    (using (server (new-http-server
                    (ServerConfig mux: (new-dynamic-mux cfg.mux)
                                  log: sink listen: cfg.listen sockopts: options
                                  backlog: cfg.backlog
                                  response-buffer: cfg.response-buffer))
                   : Server)
      (server.start!)
      (unwind-protect
        (thread-sleep! +inf.0)
        (server.stop!)))))
