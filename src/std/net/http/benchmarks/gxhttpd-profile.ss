;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Loopback-only benchmark worker. POST /__benchmark/stop to finish a profile.
(import :std/error
        :std/interface
        :std/log
        :std/log/format
        :std/net/http/server
        :std/net/http/server/log
        :std/net/http/server/mux/dynamic
        :std/sync/completion)
(export main)

(defstruct profile-mux
  ((files  :- ServerMux)
   (finish :- RequestHandler))
  final: #t)

(implement ServerMux profile-mux
  (request-handler
   (lambda (self req)
     (if (and (string=? req.method "POST")
              (string=? req.url.path "/__benchmark/stop"))
       self.finish
       (self.files.request-handler req)))))

(def (main (root      : :string)
           (directory : :string)
           (formatter : :string := "http"))
  (let* ((done (make-completion 'benchmark))
         (finish
          (new-closure-handler
           (lambda (req (res : ResponseHandler))
             (res.write! OK [] #u8())
             (completion-try-post! done #t))))
         (files (new-dynamic-mux (DynamicConfig root: root enable-servlets: #t)))
         (sink (new-log-rotate-sink
                (LogRotateOpt name: "/net/httpd" file: "request.log" dir: directory
                              write: (case formatter
                                       (("http") write-request-log)
                                       (("general") format-log-line)
                                       (else
                                        (raise-bad-argument main "http or general" formatter)))))))
    (using (server (new-http-server
                    (ServerConfig mux: (ServerMux (profile-mux files finish))
                                  log: sink listen: ["inet4:127.0.0.1:38475"]
                                  backlog: 128 response-buffer: 65536))
                   : Server)
      (server.start!)
      (unwind-protect!
        (completion-wait! done)
        (server.stop!)))))
