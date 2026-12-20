;;; -*- Gerbil -*-
;;; © vyzo
(import :std/cli/getopt
        :std/log
        ./env
        ./gxhttpd/config
        ./gxhttpd/opt
        ./gxhttpd/server)
(export main)

(def (main . args)
  (call-with-getopt gxhttpd-main args
    program: "gxhttpd"
    help: "The Gerbil HTTP daemon"
    global-env-flag
    gerbil-path-option
    server-cmd
    config-cmd))

(def (gxhttpd-main cmd opt)
  (setup-local-env! opt)
  (case cmd
    ((server)
     (add-system-sink! (console-log-sink))
     (run-server! (set-httpd-config! opt (get-httpd-config opt))))
    ((config)
     (do-config opt))))
