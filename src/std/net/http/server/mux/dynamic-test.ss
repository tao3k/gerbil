;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import (only-in :gerbil/runtime/thread spawn-thread)
        :std/io
        :std/io/tempfile
        :std/log
        :std/net/address
        :std/net/http/server
        :std/net/url
        :std/sync/channel
        :std/sync/completion
        :std/sync/threads
        :std/time/time
        :std/test
        ./dynamic)
(export dynamic-mux-test)

(def servlet-source #<<GERBIL
(import :std/net/http/server :std/net/http/server/mux/dynamic)
(export handler-init! request-handler)
(def (handler-init! (cfg : DynamicConfig)) (cfg.app))
(def (request-handler) (new-closure-handler void))
GERBIL
)

(def (with-servlet proc)
  (call-with-temporary-directory "dynamic-mux-"
    (lambda (dir)
      (let (file (path-expand "servlet.ss" dir))
        (write-file-string file servlet-source)
        (proc dir file)))))

(def (resolve (mux : ServerMux) path)
  (using (body (open-buffered-reader #u8()) : BufferedReader)
    (unwind-protect!
      (mux.request-handler
       (Request (URL (string-append "http://localhost" path)) "HTTP/1.1" "GET" []
                body (InetAddress localhost4 0) (Logger (stderr-log-sink)) path))
      (body.close))))

(def dynamic-mux-test
  (test-suite "dynamic HTTP mux"
    (test-case "longest configured mount, including the root"
      (with-servlet
       (lambda (dir file)
         (let* ((mux (new-dynamic-mux
                      (DynamicConfig root: dir app: void
                                     handlers: [(cons "/" file) (cons "/app" file)])))
                (root (resolve mux "/"))
                (app (resolve mux "/app")))
           (check (eq? root app) => #f)
           (check (eq? root Not-Found-handler) => #f)
           (check (eq? (resolve mux "/app/articles/one") app) => #t)
           (check (eq? (resolve mux "/apple") root) => #t)
           (check (eq? (resolve mux "/other/path") root) => #t)
           (check (eq? (resolve (new-dynamic-mux (DynamicConfig root: dir)) "/other")
                       Not-Found-handler)
                  => #t)))))
    (test-case "concurrent first requests initialize and publish one servlet handler"
      (with-servlet
       (lambda (dir file)
         (let* ((entered (make-channel))
                (release (make-completion))
                (init! (lambda ()
                         (channel-put entered #t)
                         (completion-wait! release)))
                (mux (new-dynamic-mux (DynamicConfig root: dir enable-servlets: #t app: init!)))
                (lookup (lambda () (resolve mux "/servlet.ss")))
                (first (spawn-thread lookup)))
           (unwind-protect!
             (begin
               (check (channel-get entered 5) => #t)
               (let (second (spawn-thread lookup))
                 ;; Both lookups are in flight before the first initializer returns.
                 (let wait ((deadline (+ (current-time-seconds) 5)))
                   (unless (or (thread-state-waiting? (thread-state second))
                               (>= (current-time-seconds) deadline))
                     (thread-yield!)
                     (wait deadline)))
                 (check (thread-state-waiting? (thread-state second)) => #t)
                 (completion-post! release #t)
                 (check (eq? (thread-join!/error first 5) (thread-join!/error second 5)) => #t)
                 (check (channel-try-get entered) => #f)))
             (completion-try-post! release #t))))))))
