;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/db
        :std/log
        :std/net/http/server
        ./blog)
(export main)

(def (main (address "inet4:127.0.0.1:8080"))
  (let (pool (new-blog-pool))
    (using (server
            (new-http-server
             (ServerConfig listen: [address] log: (console-log-sink)
                           mux: (new-static-mux
                                 file: "/" "www/index.html"
                                 path: "/posts" (request-handler pool))))
            : Server)
      (unwind-protect!
        (begin (server.start!) (thread-sleep! +inf.0))
        (server.stop!)
        (connection-pool-close pool)))))
