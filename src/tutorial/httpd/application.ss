;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/db
        :std/ensemble/svc/app/httpd
        :std/net/http/server
        ./blog)
(export new-journal-params journal-mux)

;; Each process constructs its own mux. The socket becomes ready only after
;; PostgreSQL can serve the same read that we expose to HTTP clients.
(def (journal-mux)
  => ServerMux
  (let ((pool (new-blog-pool)) (deadline (+ (##current-time-point) 20)))
    (let wait ()
      (try (call-with-blog-db pool (lambda ((db : DB)) (db.query "SELECT id FROM posts LIMIT 0" [])))
           (catch (e)
             (when (>= (##current-time-point) deadline) (raise e))
             (thread-sleep! .25)
             (wait))))
    (new-static-mux file: "/" "www/index.html" path: "/posts" (request-handler pool))))

(def (new-journal-params config)
  (with ([state port] config)
    (new-httpd-worker-params
     "/app/httpd/v0" "journal-web" "tutorial/httpd/application#journal-mux"
     "inet4:0.0.0.0:18080" 4
     environment: [(string-append "BLOG_PASSWORD_FILE=" (path-expand "blog.password" state))
                   (string-append "PGPORT=" port)]
     dependencies: ["journal-db"])))
