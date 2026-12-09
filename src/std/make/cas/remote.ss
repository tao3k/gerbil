;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Zero-Trust Shared / HTTP Remote CAS Synchronization
;;; Lazy-loads `:std/net/http/client` on first HTTP operation (zero `:std/io` startup cost).

(import :std/encoding/hex
        :std/error
        :std/sync/atomic
        :std/sync/nursery
        :std/make/cas/store)
(export
  CasHttpRemote CasHttpRemote?
  make-cas-http-remote
  CasHttpRemote-base-url
  cas-list-manifests
  cas-push-manifest!
  cas-pull-manifest!
  cas-sync-push!
  cas-sync-pull!)

;; Zero-trust HTTP/1.1 REST Remote CAS endpoint:
;;   HEAD/GET/PUT <base-url>/cas/blobs/<digest>
;;   HEAD/GET/PUT <base-url>/cas/manifests/<action-key>
;;   GET          <base-url>/cas/manifests
(defstruct CasHttpRemote (base-url headers)
  final: #t)

(def (cas-http-url? s)
  (and (string? s)
       (or (string-prefix? "http://" s)
           (string-prefix? "https://" s))))

(def (cas-strip-trailing-slash s)
  (let ((n (string-length s)))
    (if (and (fx> n 0) (char=? (string-ref s (fx- n 1)) #\/))
      (substring s 0 (fx- n 1))
      s)))

(def (make-cas-http-remote (base-url : :string)
                           headers: (headers '())
                           auth-token: (auth-token #f))
  (unless (cas-http-url? base-url)
    (raise-bad-argument make-cas-http-remote "http:// or https:// URL" base-url))
  (let ((hdrs (if (and (string? auth-token) (fx> (string-length auth-token) 0))
                (cons (cons "Authorization" (string-append "Bearer " auth-token)) headers)
                headers)))
    (CasHttpRemote (cas-strip-trailing-slash base-url) hdrs)))


;;;----------------------------------------------------------------------------
;;; Zero-Trust Shared / Remote Binary Cache Synchronization
;;;   - inv_RemotePushBlobsBeforeManifest:       All blobs verified & committed BEFORE manifest write
;;;   - inv_RemotePullVerifiesEveryBlobDigest:   Every pulled blob re-hashes SHA-256 before local commit
;;;   - inv_RemotePullAtomicManifestLast:        Local manifest published ONLY after all blobs succeed
;;;   - inv_RemoteGcRespectsLocalMaterialization: Local store holds independent atomic blob copies

(def (cas-list-manifests (store :- CasStore))
  (let ((acc '()))
    (for-each
     (lambda (m)
       (let ((fname (vector-ref m 1)))
         (when (and (> (string-length fname) 5)
                    (string=? (substring fname (- (string-length fname) 5) (string-length fname)) ".sexp"))
           (let ((akey (substring fname 0 (- (string-length fname) 5))))
             (when (cas-valid-hex-key? akey)
               (set! acc (cons akey acc)))))))
     (cas-collect-files-under (CasStore-manifests-dir store)))
    (list-sort string<? acc)))

(def (cas-copy-verified-blob! (src :- CasStore)
                              (dst :- CasStore)
                              (dig : :string)
                              executable?: (exec? #f)
                              lease: (lease #f))
  (if (cas-has-blob? dst dig)
    #f
    (let* ((bytes (cas-get-bytes src dig verify?: #t))
           (actual (cas-put-bytes! dst bytes executable?: exec? lease: lease)))
      (unless (string=? actual dig)
        (raise-cas-digest-mismatch 'cas-copy-verified-blob! dig actual))
      #t)))

(def (cas-transfer-manifest! (src :- CasStore)
                             (dst :- CasStore)
                             (action-key : :string)
                             lease: (dst-lease #f))
  (if (cas-lookup-manifest-local dst action-key lease: dst-lease)
    (values #f 0)
    (cas-with-lease
     src
     (lambda (src-lease)
       (let ((man (cas-lookup-manifest-local src action-key lease: src-lease)))
         (if (not man)
           (values #f 0)
           (let ((copied 0))
;; Phase 1: Verify SHA-256 & commit EVERY blob to dst BEFORE manifest!
             (for-each
              (lambda (entry)
                (unless (cas-entry-inline? entry)
                  (let ((dig (vector-ref entry 1))
                        (exec? (vector-ref entry 3)))
                    (when (cas-copy-verified-blob! src dst dig executable?: exec? lease: dst-lease)
                      (set! copied (fx+ copied 1))))))
              (CasManifest-outputs man))
;; Phase 2: Atomically publish manifest LAST (write-through?: #f)!
             (cas-publish-manifest! dst action-key
                                    (CasManifest-outputs man)
                                    meta: (CasManifest-meta man)
                                    lease: dst-lease
                                    write-through?: #f)
             (values #t copied))))))))

(def (cas-ensure-store store-or-dir)
  (if (CasStore? store-or-dir)
    store-or-dir
    (open-cas-store store-or-dir)))

(def (cas-ensure-remote remote-or-dir (auth-token #f))
  (cond
   ((CasHttpRemote? remote-or-dir) remote-or-dir)
   ((cas-http-url? remote-or-dir) (make-cas-http-remote remote-or-dir auth-token: auth-token))
   (else (cas-ensure-store remote-or-dir))))

;;;----------------------------------------------------------------------------
;;; Zero-Trust HTTP/1.1 REST Remote CAS Client
;;;   - inv_HttpPushBlobsBeforeManifest:          HEAD/PUT all blobs BEFORE PUT manifest
;;;   - inv_HttpPullVerifiesSha256NoPoison:       Re-hash SHA-256 locally on every GET blob
;;;   - inv_LocalNoDanglingManifestAfterHttpPull: Publish local manifest ONLY after all blobs verified

;; (`inv_LocalCasNeverLoadsHttp`, `inv_HttpLazyInitAtMostOnce`):
;; Load `:std/net/http/client` strictly on first `CasHttpRemote` operation via
;; native Gerbil `load-module`, serialized by `+cas-http-client-mx+` so local-only
;; CAS startup pays zero HTTP/TLS/`:std/io` import cost and concurrent remote sync
;; workers initialize the dispatch table at most once.
(def +cas-http-client-mx+ (make-mutex 'std/make/cas/http-client))
(def +cas-http-client-ops+ #f)

(def (cas-ensure-http-client!)
  (with-lock +cas-http-client-mx+
    (lambda ()
      (or +cas-http-client-ops+
          (begin
            (load-module "std/net/http/client")
            (let ((ops
                   (vector
                    (##global-var-ref (##make-global-var 'std/net/http/client/methods#http-get))
                    (##global-var-ref (##make-global-var 'std/net/http/client/methods#http-head))
                    (##global-var-ref (##make-global-var 'std/net/http/client/methods#http-put))
                    (##global-var-ref (##make-global-var 'std/net/http/client/request#Request-status))
                    (##global-var-ref (##make-global-var 'std/net/http/client/request#Request-content))
                    (##global-var-ref (##make-global-var 'std/net/http/client/request#Request-close)))))
              (set! +cas-http-client-ops+ ops)
              ops))))))

(def (cas-http-get url headers: (headers '()))
  ((vector-ref (cas-ensure-http-client!) 0) url headers: headers))

(def (cas-http-head url headers: (headers '()))
  ((vector-ref (cas-ensure-http-client!) 1) url headers: headers))

(def (cas-http-put url headers: (headers '()) body: (body #f))
  ((vector-ref (cas-ensure-http-client!) 2) url headers: headers body: body))

(def (cas-http-request-status req)
  ((vector-ref (cas-ensure-http-client!) 3) req))

(def (cas-http-request-content req)
  ((vector-ref (cas-ensure-http-client!) 4) req))

(def (cas-http-request-close req)
  ((vector-ref (cas-ensure-http-client!) 5) req))

(def (cas-http-ok-write-status? st)
  (or (fx= st 200) (fx= st 201) (fx= st 204)))

(def (cas-http-head-present? (rem :- CasHttpRemote) url)
  (let ((req (cas-http-head url headers: (CasHttpRemote-headers rem))))
    (unwind-protect
      (fx= (cas-http-request-status req) 200)
      (cas-http-request-close req))))

(def (cas-http-put-blob! (rem :- CasHttpRemote) (local :- CasStore) (dig : :string))
  (let ((url (string-append (CasHttpRemote-base-url rem) "/cas/blobs/" dig)))
    (if (cas-http-head-present? rem url)
      #f
      (let* ((bytes (cas-get-bytes local dig verify?: #t))
             (hdrs (cons '("Content-Type" . "application/octet-stream")
                         (CasHttpRemote-headers rem)))
             (req (cas-http-put url headers: hdrs body: bytes)))
        (unwind-protect
          (let ((st (cas-http-request-status req)))
            (unless (cas-http-ok-write-status? st)
              (error "HTTP CAS blob PUT failed" url st))
            #t)
          (cas-http-request-close req))))))

(def (cas-http-push-manifest! (local :- CasStore) (rem :- CasHttpRemote) (action-key : :string))
  (let ((man-url (string-append (CasHttpRemote-base-url rem) "/cas/manifests/" action-key)))
    (if (cas-http-head-present? rem man-url)
      (values #f 0)
      (cas-with-lease
       local
       (lambda (llease)
         (let ((man (cas-lookup-manifest-local local action-key lease: llease)))
           (if (not man)
             (values #f 0)
             (let ((uploaded 0))
;; Phase 1 (inv_HttpPushBlobsBeforeManifest):
               ;; Upload & verify EVERY output blob BEFORE publishing manifest!
               (for-each
                (lambda (entry)
                  (unless (cas-entry-inline? entry)
                    (let ((dig (vector-ref entry 1)))
                      (when (cas-http-put-blob! rem local dig)
                        (set! uploaded (fx+ uploaded 1))))))
                (CasManifest-outputs man))
               ;; Phase 2: PUT manifest LAST!
               (let* ((payload (string->utf8
                                (call-with-output-string
                                 (lambda (p)
                                   (write (list +cas-manifest-magic+
                                                action-key
                                                (CasManifest-outputs man)
                                                (CasManifest-meta man))
                                          p)
                                   (newline p)))))
                      (hdrs (cons '("Content-Type" . "application/octet-stream")
                                  (CasHttpRemote-headers rem)))
                      (req (cas-http-put man-url headers: hdrs body: payload)))
                 (unwind-protect
                   (let ((st (cas-http-request-status req)))
                     (unless (cas-http-ok-write-status? st)
                       (error "HTTP CAS manifest PUT failed" man-url st))
                     (values #t uploaded))
                   (cas-http-request-close req)))))))))))

(def (cas-http-pull-manifest! (local :- CasStore)
                              (rem :- CasHttpRemote)
                              (action-key : :string)
                              lease: (dst-lease #f))
  (if (cas-lookup-manifest-local local action-key lease: dst-lease)
    (values #f 0)
    (let* ((man-url (string-append (CasHttpRemote-base-url rem) "/cas/manifests/" action-key))
           (req (cas-http-get man-url headers: (CasHttpRemote-headers rem)))
           (st (cas-http-request-status req)))
      (cond
       ((fx= st 404)
        (cas-http-request-close req)
        (values #f 0))
       ((not (fx= st 200))
        (cas-http-request-close req)
        (error "HTTP CAS manifest GET failed" man-url st))
       (else
        (let* ((body (cas-http-request-content req))
               (data (call-with-input-string (utf8->string body) read)))
          (if (not (and (pair? data)
                        (eq? (car data) +cas-manifest-magic+)
                        (fx= (length data) 4)))
            (values #f 0)
            (let ((entries (caddr data))
                  (meta (cadddr data))
                  (downloaded 0))
;; Phase 1 (inv_HttpPullVerifiesSha256NoPoison):
              ;; Fetch & locally SHA-256-verify EVERY blob BEFORE publishing local manifest!
              (for-each
               (lambda (entry)
                 (if (cas-entry-inline? entry)
                   ;; Verify inline blob SHA-256 locally right away (zero-trust!)
                   (let* ((dig (vector-ref entry 1))
                          (actual (hex-encode (cas-sha256-bytes (vector-ref entry 4)))))
                     (unless (string=? actual dig)
                       (raise-cas-digest-mismatch 'cas-http-pull-manifest! dig actual)))
                   (let ((dig (vector-ref entry 1))
                         (exec? (vector-ref entry 3)))
                     (if (cas-has-blob? local dig)
                       (when dst-lease (cas-lease-pin! local dst-lease dig))
                       (let* ((burl (string-append (CasHttpRemote-base-url rem) "/cas/blobs/" dig))
                              (breq (cas-http-get burl headers: (CasHttpRemote-headers rem)))
                              (bst (cas-http-request-status breq)))
                         (unless (fx= bst 200)
                           (cas-http-request-close breq)
                           (raise-cas-missing-blob 'cas-http-pull-manifest! dig))
                         (let ((bytes (cas-http-request-content breq)))
                           ;; Re-hashes SHA-256 locally: raises CasDigestMismatchError on ANY tamper!
                           (cas-put-bytes! local bytes
                                           expected-digest: dig
                                           executable?: exec?
                                           lease: dst-lease)
                           (set! downloaded (fx+ downloaded 1))))))))
               entries)
;; Phase 2 (inv_LocalNoDanglingManifestAfterHttpPull):
              ;; Atomically publish local manifest LAST (write-through?: #f)!
              (cas-publish-manifest! local action-key entries
                                     meta: meta
                                     lease: dst-lease
                                     write-through?: #f)
              (values #t downloaded)))))))))

(def (cas-http-list-manifests (rem :- CasHttpRemote))
  (let* ((url (string-append (CasHttpRemote-base-url rem) "/cas/manifests"))
         (req (cas-http-get url headers: (CasHttpRemote-headers rem)))
         (st (cas-http-request-status req)))
    (unless (fx= st 200)
      (cas-http-request-close req)
      (error "HTTP CAS manifest list GET failed" url st))
    (let* ((body (cas-http-request-content req))
           (data (call-with-input-string (utf8->string body) read)))
      (if (list? data)
        (filter cas-valid-hex-key? data)
        '()))))

(def (cas-push-manifest! (local :- CasStore) remote-or-dir (action-key : :string))
  (let ((remote (cas-ensure-remote remote-or-dir)))
    (if (CasHttpRemote? remote)
      (cas-http-push-manifest! local remote action-key)
      (cas-with-lease
       remote
       (lambda (rlease)
         (cas-transfer-manifest! local remote action-key lease: rlease))))))

(def (cas-pull-manifest! (local :- CasStore) remote-or-dir (action-key : :string) lease: (lease #f))
  (let ((remote (cas-ensure-remote remote-or-dir)))
    (if (CasHttpRemote? remote)
      (if lease
        (cas-http-pull-manifest! local remote action-key lease: lease)
        (cas-with-lease
         local
         (lambda (llease)
           (cas-http-pull-manifest! local remote action-key lease: llease))))
      (if lease
        (cas-transfer-manifest! remote local action-key lease: lease)
        (cas-with-lease
         local
         (lambda (llease)
           (cas-transfer-manifest! remote local action-key lease: llease)))))))

;; (`inv_ParallelPushBlobsBeforeManifest`, `inv_ParallelPullVerifiesBeforeCommit`):
;; Bounded-concurrency parallel bulk sync over `:std/sync/nursery` + lock-free atomic cursor.
(def (cas-for-each-parallel keys concurrency proc)
  (let* ((vec (list->vector keys))
         (n (vector-length vec))
         (workers (min (max 1 concurrency) n)))
    (cond
     ((fx= n 0) (void))
     ((fx= workers 1)
      (let lp ((i 0))
        (when (fx< i n)
          (proc (vector-ref vec i))
          (lp (fx+ i 1)))))
     (else
      (let ((cursor (make-atomic-fxbox 0)))
        (with-nursery
         (lambda (nur)
           (let lp ((w 0))
             (when (fx< w workers)
               (nursery-spawn/name nur 'cas-sync-worker
                 (lambda ()
                   (let loop ()
                     (let ((idx (atomic-fxbox-fetch-add! cursor 1 (memory-order relaxed))))
                       (when (fx< idx n)
                         (proc (vector-ref vec idx))
                         (loop))))))
               (lp (fx+ w 1)))))
         name: 'cas-parallel-sync))))))

(def (cas-sync-push! (local :- CasStore) remote-or-dir
                     concurrency: (concurrency 8)
                     auth-token: (auth-token #f))
  (let ((remote (cas-ensure-remote remote-or-dir auth-token))
        (keys (cas-list-manifests local))
        (pushed-box (make-atomic-fxbox 0))
        (skipped-box (make-atomic-fxbox 0))
        (blobs-box (make-atomic-fxbox 0)))
    (if (CasHttpRemote? remote)
      (cas-for-each-parallel
       keys concurrency
       (lambda (akey)
         (let-values (((did? nblobs) (cas-http-push-manifest! local remote akey)))
           (if did?
             (begin
               (atomic-fxbox-fetch-add! pushed-box 1 (memory-order relaxed))
               (atomic-fxbox-fetch-add! blobs-box nblobs (memory-order relaxed)))
             (atomic-fxbox-fetch-add! skipped-box 1 (memory-order relaxed))))))
      (cas-with-lease
       remote
       (lambda (rlease)
         (cas-for-each-parallel
          keys concurrency
          (lambda (akey)
            (let-values (((did? nblobs) (cas-transfer-manifest! local remote akey lease: rlease)))
              (if did?
                (begin
                  (atomic-fxbox-fetch-add! pushed-box 1 (memory-order relaxed))
                  (atomic-fxbox-fetch-add! blobs-box nblobs (memory-order relaxed)))
                (atomic-fxbox-fetch-add! skipped-box 1 (memory-order relaxed)))))))))
    (list pushed: (atomic-fxbox-ref pushed-box (memory-order acquire))
          skipped: (atomic-fxbox-ref skipped-box (memory-order acquire))
          blobs-transferred: (atomic-fxbox-ref blobs-box (memory-order acquire)))))

(def (cas-sync-pull! (local :- CasStore) remote-or-dir
                     concurrency: (concurrency 8)
                     auth-token: (auth-token #f))
  (let ((remote (cas-ensure-remote remote-or-dir auth-token))
        (pushed-box (make-atomic-fxbox 0))
        (skipped-box (make-atomic-fxbox 0))
        (blobs-box (make-atomic-fxbox 0)))
    (cas-with-lease
     local
     (lambda (llease)
       (let ((keys (if (CasHttpRemote? remote)
                     (cas-http-list-manifests remote)
                     (cas-list-manifests remote))))
         (cas-for-each-parallel
          keys concurrency
          (lambda (akey)
            (let-values (((did? nblobs)
                          (if (CasHttpRemote? remote)
                            (cas-http-pull-manifest! local remote akey lease: llease)
                            (cas-transfer-manifest! remote local akey lease: llease))))
              (if did?
                (begin
                  (atomic-fxbox-fetch-add! pushed-box 1 (memory-order relaxed))
                  (atomic-fxbox-fetch-add! blobs-box nblobs (memory-order relaxed)))
                (atomic-fxbox-fetch-add! skipped-box 1 (memory-order relaxed)))))))))
    (list pulled: (atomic-fxbox-ref pushed-box (memory-order acquire))
          skipped: (atomic-fxbox-ref skipped-box (memory-order acquire))
          blobs-transferred: (atomic-fxbox-ref blobs-box (memory-order acquire)))))


;; Register remote hooks with `:std/make/cas/store` for transparent read/write-through.
(cas-register-remote-hooks!
  CasHttpRemote?
  cas-http-url?
  make-cas-http-remote
  cas-push-manifest!
  cas-pull-manifest!)
