;;; -*- Gerbil -*-
;;; © vyzo
;;; The Gerbil HTTP Daemon
(import :gerbil/expander
        :std/net/http/server
        (only-in :std/net/http/server/handlers/file http-resolve-realpath)
        :std/sync/rwlock
        :std/iter
        :std/log
        :std/os/sockopt
        ./config)
(export #t)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Server Implementation
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
(def current-http-server-config
  (make-parameter #f))

(def (run-server! (cfg : Config))
  (parameterize ((current-http-server-config cfg))
    (let ((mux (new-mux cfg)))
      (using (srv (new-http-server
                   (ServerConfig
                    mux: mux
                    log: (new-log-rotate-sink (httpd-log-options cfg.log))
                    listen: cfg.listen))
                  : Server)
        (srv.start!)
        (thread-sleep! +inf.0)))))

(def (new-mux cfg)
  (ServerMux (make-dynamic-mux cfg)))

(def (normalize-httpd-root (root : :string))
  => :string
  (let (norm (or (with-catch (lambda (_) #f)
                   (lambda () (http-resolve-realpath root)))
                 (with-catch (lambda (_) (path-expand root))
                   (lambda () (path-normalize root)))))
    (if (string-suffix? "/" norm)
      norm
      (string-append norm "/"))))

(def (resolve-within-root (root-prefix : :string) (file-path : :string))
  (let (resolved (with-catch (lambda (_) #f)
                   (lambda () (http-resolve-realpath file-path))))
    (and (string? resolved)
         (or (string-prefix? root-prefix resolved)
             (and (fx= (fx+ (string-length resolved) 1) (string-length root-prefix))
                  (string-prefix? resolved root-prefix)))
         resolved)))

(def (path-within-root? (root-prefix : :string) (file-path : :string))
  => :boolean
  (and (resolve-within-root root-prefix file-path) #t))

(defstruct dynamic-mux ((root :- :string)
                        (handlers :- HashTable)
                        (servlets :- HashTable)
                        (mx :- :mutex)
                        (cache-lock :- RWLock)
                        (cache :- HashTable)
                        (cache-ttl :- :real)
                        (cache-max-size :- :fixnum))
  constructor: :init! final: #t)

(defstruct cache-entry ((handler :- RequestHandler)
                        (expire :- :flonum)
                        (preserve? :- :procedure))
  final: #t)

(defmethod {:init! dynamic-mux}
  (lambda (self (cfg : Config))
    (set! self.root (normalize-httpd-root cfg.root))
    (set! self.cache-lock (make-rwlock 'mux-cache))
    (set! self.cache (make-hash-table-string))
    (set! self.cache-ttl (inexact cfg.cache-ttl))
    (set! self.cache-max-size cfg.cache-max-size)
    (set! self.handlers (make-hash-table-string))
    (set! self.mx (make-mutex 'mux-loader))
    (when cfg.enable-servlets
      (set! self.servlets (make-hash-table-string)))
    (for ([path . handler-module] cfg.handlers)
      (let* ((ctx (import-module handler-module #f #t))
             (init! (find-runtime-symbol ctx 'handler-init!))
             (request-handler (find-runtime-symbol ctx 'request-handler)))
          (unless request-handler
            (error "handler module does not export handle-request procedure"
              module: handler-module))
          (when init!
            ((: (eval init!) :procedure) cfg))
          (hash-put! self.handlers path
                     (: ((: (eval request-handler) :procedure))
                        RequestHandler))))))

(defmethod {request-handler dynamic-mux}
  (lambda (self req)
    (let* ((path req.url.path)
           (now (##current-time-point))
           (hit (do-with-read-lock self.cache-lock
                  (hash-get self.cache path))))
      (: (cond
          ((and hit (fl< now (&cache-entry-expire hit)))
           (&cache-entry-handler hit))
          ((and hit ((&cache-entry-preserve? hit)))
           (let* ((handler (&cache-entry-handler hit))
                  (refreshed (cache-entry handler
                                          (fl+ now self.cache-ttl)
                                          (&cache-entry-preserve? hit))))
             (do-with-write-lock self.cache-lock
               (when (eq? (hash-get self.cache path) hit)
                 (hash-put! self.cache path refreshed)))
             handler))
          (else
           {self.__get-handler path}))
         RequestHandler)))
  interface: ServerMux)

(defmethod {__get-handler dynamic-mux}
  (lambda (self (path :- :string))
    (defrule (not-found-cache-entry expire)
      (cache-entry Not-Found-handler expire (lambda () #f)))

    (defrule (file-cache-entry file-path expire stat-info handler)
      (let* ((snap-info (or stat-info
                            (with-catch (lambda (_) #f) (lambda () (file-info file-path #t)))))
             (snap-mtime (and snap-info (time->seconds (file-info-last-modification-time snap-info))))
             (snap-size  (and snap-info (file-info-size snap-info)))
             (snap-ino   (and snap-info (file-info-inode snap-info)))
             (snap-dev   (and snap-info (file-info-device snap-info)))
             (preserve?
              (lambda ()
                (and snap-info
                     (with-catch
                      (lambda (_) #f)
                      (lambda ()
                        (and (path-within-root? self.root file-path)
                             (let ((cur (file-info file-path #t)))
                               (and (= (time->seconds (file-info-last-modification-time cur)) snap-mtime)
                                    (= (file-info-size cur) snap-size)
                                    (= (file-info-inode cur) snap-ino)
                                    (= (file-info-device cur) snap-dev))))))))))
        (cache-entry handler expire preserve?)))

    (let* ((now (##current-time-point))
           (wall-now (time->seconds (current-time)))
           (expire (fl+ now self.cache-ttl))
           (entry
            (let (server-path (server-request-path path))
              (cond
               ((not server-path)
                (not-found-cache-entry expire))
               ((find-handler self.handlers server-path)
                => (lambda (handler)
                     (cache-entry handler expire (lambda () #t))))
               (else
                (let* ((rel (if (string-prefix? "/" server-path)
                              (substring server-path 1 (string-length server-path))
                              server-path))
                       (file-path (string-append self.root rel))
                       (resolved (and (file-exists? file-path)
                                      (resolve-within-root self.root file-path))))
                  (if resolved
                    (if (and self.servlets
                             (or (string-ci=? ".ss" (path-extension file-path))
                                 (string-ci=? ".ss" (path-extension resolved))))
                      (file-cache-entry file-path expire (file-info resolved #t)
                                        (find-servlet-handler self.servlets self.mx resolved))
                      (let ((info (file-info resolved #t)))
                        (if (eq? (file-info-type info) 'directory)
                          (let* ((index-html-path (path-expand "index.html" file-path))
                                 (index-resolved (and (file-exists? index-html-path)
                                                      (resolve-within-root self.root index-html-path))))
                            (if index-resolved
                              (let ((idx-info (file-info index-resolved #t)))
                                (file-cache-entry index-html-path expire idx-info
                                                  (serve-file index-resolved idx-info)))
                              (file-cache-entry file-path expire info Forbidden-handler)))
                          (file-cache-entry file-path expire info
                                            (serve-file resolved info)))))
                    (not-found-cache-entry expire))))))))
      (do-with-write-lock self.cache-lock
        (begin
          (when (fx> (hash-length self.cache) self.cache-max-size)
            (set! self.cache (make-hash-table-string)))
          (hash-put! self.cache path entry)))
      (&cache-entry-handler entry))))

(defstruct servlet ((handler   :- RequestHandler)
                    (path      :- :string)
                    (timestamp :- :flonum))
  final: #t)

(def (find-servlet-handler servlet-tab mx file-path)
  (def (load-servlet! file-path reload?)
    (let* ((load-time (time->seconds (current-time)))
           (ctx (import-module file-path reload? #t))
           (init! (find-runtime-symbol ctx 'handler-init!))
           (request-handler (find-runtime-symbol ctx 'request-handler)))
      (unless request-handler
        (error "servlet does not export request-handler" file-path))
      (when init!
        ((eval init!) (current-http-server-config)))
      (let* ((request-handler
              (: ((: (eval request-handler) :procedure))
                 RequestHandler))
             (srv (servlet request-handler file-path load-time)))
        (hash-put! servlet-tab file-path srv)
        srv)))

  (do-with-lock mx
    (cond
     ((hash-get servlet-tab file-path)
      => (lambda (srv)
           (using (srv :- servlet)
             (let (modtime
                   (time->seconds
                    (file-info-last-modification-time
                     (file-info file-path #t))))
               (if (> modtime srv.timestamp)
                 (servlet-handler (load-servlet! file-path #t))
                 srv.handler)))))
     (else
      (servlet-handler (load-servlet! file-path #f))))))

(def (file-handler root path)
  => RequestHandler
  (let (info (file-info path #t))
    (if (eq? (file-info-type info) 'directory)
      (let (index-html-path (path-expand "index.html" path))
        (if (and (file-exists? index-html-path)
                 (path-within-root? root index-html-path))
          (serve-file index-html-path (file-info index-html-path #t))
          Forbidden-handler))
      (serve-file path info))))

(def max-file-cache-size 32768) ; size of i/o buffer for http-response-file

(def (serve-file path info)
  => RequestHandler
  (new-caching-file-handler path))

(def (find-handler tab server-path)
  (let loop ((path server-path))
    (cond
     ((string-empty? path) (hash-get tab "/"))
     ((hash-get tab path))
     ((string-rindex path #\/)
      => (lambda (index) (loop (substring path 0 index))))
     (else (hash-get tab "/")))))

(def (server-request-path path)
  (let (components (string-split path #\/))
    (let loop ((rest components) (r []))
      (match rest
        ([hd . rest]
         (case hd
           (("" ".") (loop rest r))
           (("..")
            (if (null? r)
              #f                        ; invalid, out of root bounds
              (loop rest (cdr r))))
           (else
            (loop rest (cons hd r)))))
        (else
         (if (null? r)
           "/"
           (string-join (cons "" (reverse r)) "/")))))))

(def (find-runtime-symbol ctx id)
  (cond
   ((find-export-binding ctx id)
    => (lambda (bind)
         (unless (runtime-binding? bind)
           (error "export is not a runtime binding" symbol: id))
         (binding-id bind)))
   (else #f)))

(def (find-export-binding ctx id)
  (cond
   ((find (match <>
            ((? module-export? xport)
            (and (eqv? (module-export-phi xport) 0)
                 (eq? (module-export-name xport) id)))
            (else #f))
          (module-context-export ctx))
    => core-resolve-module-export)
   (else #f)))
