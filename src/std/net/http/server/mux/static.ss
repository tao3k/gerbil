;;; -*- Gerbil -*-
;;; © vyzo
;;; static http mux
(import :std/error
        :std/interface
        ../interface
        ../handlers/empty
        ../handlers/file
        ../handlers/directory)
(export new-static-mux
        (struct-out StaticRule)
        (rename: match-path match-request-path)
        (rename: match-rest match-request-rest))

(defstruct StaticRule
  ((match?  : :procedure)
   (handler : RequestHandler)))

;; `exact` is a pure read-only `make-hash-table-string` holding all contiguous
;; leading exact-path (`path:` / `file:`) routes for O(1) lock-free dispatch;
;; `rules` holds any remaining prefix (`rest:` / `dir:`), custom `StaticRule`,
;; or post-prefix exact rules in strict first-match declaration order.
(defstruct static-mux
  ((exact :- :t)
   (rules :- :list))
  final: #t)

(def (new-static-mux . rules)
  (let-values (((exact fallback-rules) (compile-static-rules rules)))
    (ServerMux
     (make-static-mux exact fallback-rules))))

(def (compile-static-rules (lst : :list))
  (let ((exact #f))
    (def (record-exact! path handler)
      (unless exact
        (set! exact (make-hash-table-string)))
      ;; Preserve first-match precedence when duplicate exact paths are declared.
      (unless (hash-key? exact path)
        (hash-put! exact path handler)))
    (let loop ((rest lst :- :list)
               (rules [] :- :list)
               (exact-prefix? #t))
      (match rest
        ([(? StaticRule? rule) . rest]
         (loop rest (cons rule rules) #f))
        ([path: (? string? path) (? RequestHandler? handler) . rest]
         (if exact-prefix?
           (begin
             (record-exact! path handler)
             (loop rest rules #t))
           (loop rest
                 (cons (StaticRule (match-path path) handler)
                       rules)
                 #f)))
        ([rest: (? string? path) (? RequestHandler? handler) . rest]
         (loop rest
               (cons (StaticRule (match-rest path) handler)
                     rules)
               #f))
        ([file: (? string? path) (? string? file-path) . rest]
         (let ((handler (new-file-handler file-path)))
           (if exact-prefix?
             (begin
               (record-exact! path handler)
               (loop rest rules #t))
             (loop rest
                   (cons (StaticRule (match-path path) handler)
                         rules)
                   #f))))
        ([dir: (? string? path) (? string? dir-path) . rest]
         (loop rest
               (cons (StaticRule (match-rest path)
                                 (new-directory-handler path dir-path))
                     rules)
               #f))
        ([]
         (values exact (reverse! rules)))
        (else
         (raise-bad-argument compile-static-rules "static rule list" lst rest))))))

(def (match-path (path : :string))
  => :procedure
  (lambda ((req :- Request))
    (string=? req.url.path path)))

(def (match-rest (path : :string))
  => :procedure
  (let* ((len (string-length path))
         (path/ (cond
                 ((fx= len 0) "/")
                 ((char=? (string-ref path (fx1- len)) #\/) path)
                 (else (string-append path "/")))))
    (lambda ((req :- Request))
      (let (request-path req.url.path)
        (or (string=? path request-path)
            (string-prefix? path/ request-path))))))

(implement ServerMux static-mux
  (request-handler
   (lambda (self req)
     (using (req :- Request)
       (let* ((exact self.exact)
              (hit (and exact (hash-get exact req.url.path))))
         (if hit
           (:- hit RequestHandler)
           (let loop ((rest self.rules :- :list))
             => RequestHandler
             (match rest
               ([rule . rest]
                (using (rule :- StaticRule)
                  (if (rule.match? req)
                    rule.handler
                    (loop rest))))
               (else
                Not-Found-handler)))))))))
