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

;; `exact` holds the leading contiguous exact-path (`path:` / `file:`) routes for
;; O(1) lock-free dispatch. `rules` preserves strict first-match declaration order
;; while collapsing every subsequent contiguous run of exact `path:` / `file:` routes
;; into its own immutable `make-hash-table-string` segment so mixed servers retain O(1)
;; exact lookup without hoisting past earlier `rest:` / `dir:` / `StaticRule` rules (Model 68).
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
    (def (put-first! tbl path handler)
      ;; Preserve first-match precedence when duplicate exact paths are declared.
      (unless (hash-key? tbl path)
        (hash-put! tbl path handler)))
    (def (record-leading! path handler)
      (unless exact
        (set! exact (make-hash-table-string)))
      (put-first! exact path handler))
    (def (record-segment! rules seg path handler)
      (let ((tbl (or seg (make-hash-table-string))))
        (put-first! tbl path handler)
        (values rules tbl)))
    (def (flush-segment rules seg)
      (if seg (cons seg rules) rules))
    (let loop ((rest lst :- :list)
               (rules [] :- :list)
               (exact-prefix? #t)
               (cur-seg #f))
      (match rest
        ([(? StaticRule? rule) . rest]
         (loop rest (cons rule (flush-segment rules cur-seg)) #f #f))
        ([path: (? string? path) (? RequestHandler? handler) . rest]
         (if exact-prefix?
           (begin
             (record-leading! path handler)
             (loop rest rules #t #f))
           (let-values (((rules* seg*) (record-segment! rules cur-seg path handler)))
             (loop rest rules* #f seg*))))
        ([rest: (? string? path) (? RequestHandler? handler) . rest]
         (loop rest
               (cons (StaticRule (match-rest path) handler)
                     (flush-segment rules cur-seg))
               #f
               #f))
        ([file: (? string? path) (? string? file-path) . rest]
         (let ((handler (new-file-handler file-path)))
           (if exact-prefix?
             (begin
               (record-leading! path handler)
               (loop rest rules #t #f))
             (let-values (((rules* seg*) (record-segment! rules cur-seg path handler)))
               (loop rest rules* #f seg*)))))
        ([dir: (? string? path) (? string? dir-path) . rest]
         (loop rest
               (cons (StaticRule (match-rest path)
                                 (new-directory-handler path dir-path))
                     (flush-segment rules cur-seg))
               #f
               #f))
        ([]
         (values exact (reverse! (flush-segment rules cur-seg))))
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
               ([entry . rest]
                (if (StaticRule? entry)
                  (using (rule entry :- StaticRule)
                    (if (rule.match? req)
                      rule.handler
                      (loop rest)))
                  (let ((seg-hit (hash-get (:- entry HashTable) req.url.path)))
                    (if seg-hit
                      (:- seg-hit RequestHandler)
                      (loop rest)))))
               (else
                Not-Found-handler)))))))))
