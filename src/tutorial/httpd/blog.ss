;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/db
        :std/db/postgresql
        :std/io
        :std/net/http/server)
(export request-handler new-blog-pool call-with-blog-db)

(def (new-blog-pool)
  => ConnectionPool
  (make-connection-pool
   (lambda ()
     (Driver
      (new-cached-db
       (postgresql-connect host: (getenv "PGHOST" "127.0.0.1")
                           port: (string->number (getenv "PGPORT" "55432"))
                           user: "blog" db: "blog"
                           passwd: (call-with-input-file (getenv "BLOG_PASSWORD_FILE") read-line)))))
   4))

;; A failed database operation can leave a connection unusable. Discard it and
;; let the next checkout open a replacement. An INSERT is never replayed.
(def (call-with-blog-db (pool : ConnectionPool) (proc : :procedure))
  (let ((conn (connection-pool-get pool)) (reusable? #f))
    (unwind-protect
      (begin0 (proc (DB conn)) (set! reusable? #t))
      (if reusable?
        (connection-pool-put pool conn)
        (connection-pool-release pool conn)))))

(def text-headers '(("Content-Type" . "text/plain; charset=utf-8")))

(def (show-posts pool (res : ResponseHandler))
  (let (posts (call-with-blog-db pool
               (lambda ((db : DB))
                 (db.query "SELECT body FROM posts ORDER BY id DESC LIMIT 20" []))))
    (res.write! OK text-headers (string->utf8 (string-join posts "\n\n")))))

(def (add-post pool (req : Request) (res : ResponseHandler))
  ;; The HTTP parser has already checked the decimal Content-Length.
  (let* ((header (aget "Content-Length" req.headers))
         (size (and header (string->number header))))
    (cond
     ((not size) (res.write! Length-Required [] #u8()))
     ((zero? size) (res.write! Bad-Request [] #u8()))
     ((> size 4096) (res.write! Request-Entity-Too-Large [] #u8()))
     (else
      (let (body (make-u8vector size))
        (req.body.read body 0 size size)
        (let (post (with-catch (lambda (_) #f) (cut utf8->string body)))
          (if (and post (not (string-index post #\nul)))
            (begin
              (call-with-blog-db pool
               (lambda ((db : DB))
                 (db.exec! "INSERT INTO posts (body) VALUES ($1)" [post])))
              (res.write! Created text-headers (string->utf8 "Published\n")))
            (res.write! Bad-Request [] #u8()))))))))

(def (request-handler (pool : ConnectionPool := (new-blog-pool)))
  => RequestHandler
  (new-closure-handler
   (lambda ((req : Request) (res : ResponseHandler))
     (cond
      ((not (equal? req.url.path "/posts")) (res.write! Not-Found [] #u8()))
      (else
       (case req.method
         (("GET") (show-posts pool res))
         (("POST") (add-post pool req res))
         (else (res.write! Method-Not-Allowed '(("Allow" . "GET, POST")) #u8()))))))))
