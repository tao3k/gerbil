;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; mutual TLS with the certificates of an authority: which peers a context accepts
(import :std/ffi
        :std/io
        :std/io/tempfile
        :std/misc/process
        :std/net/address
        :std/net/ssl
        :std/test
        :std/time/timeout)
(export mutual-tls-test test-setup! test-cleanup!)

(def test-directory (make-temporary-file-name "mutual-tls-test-"))
(def (test-file name) (path-expand name test-directory))

(def (openssl . args)
  (invoke "openssl" args stderr-redirection: #t))

(def (make-key name)
  (openssl "genpkey" "-quiet" "-algorithm" "EC" "-pkeyopt" "ec_paramgen_curve:P-256"
           "-out" (test-file (string-append name ".key"))))

;; An authority that signs itself.
(def (make-root name (subject name))
  (make-key name)
  (openssl "req" "-x509" "-new" "-batch" "-days" "30"
           "-key" (test-file (string-append name ".key"))
           "-subj" (string-append "/CN=" subject)
           "-addext" "basicConstraints=critical,CA:TRUE"
           "-out" (test-file (string-append name ".crt"))))

;; A certificate that issuer signs, with the extensions, one on each line.
(def (make-certificate name issuer extensions . options)
  (make-key name)
  (openssl "req" "-new" "-batch" "-key" (test-file (string-append name ".key"))
           "-subj" (string-append "/CN=" name)
           "-out" (test-file (string-append name ".csr")))
  (call-with-output-file (test-file (string-append name ".ext"))
    (cut display extensions <>))
  (apply openssl "ca" "-batch" "-notext"
         "-config" (test-file "ca.conf")
         "-outdir" test-directory
         "-in" (test-file (string-append name ".csr"))
         "-cert" (test-file (string-append issuer ".crt"))
         "-keyfile" (test-file (string-append issuer ".key"))
         "-extfile" (test-file (string-append name ".ext"))
         "-out" (test-file (string-append name ".crt"))
         (if (null? options) ["-days" "30"] options)))

;; name.chain has the certificates of the names, from the one of a peer to the root.
(def (make-chain name . issuers)
  (call-with-output-file (test-file (string-append name ".chain"))
    (lambda (port)
      (for-each (lambda (name)
                  (display (read-file-string (test-file (string-append name ".crt"))) port))
                (cons name issuers)))))

(def (test-setup!)
  (def peer "subjectAltName=DNS:peer.test\n")
  (create-directory test-directory)
  ;; openssl ca supports explicit validity dates even on OpenSSL 3.0.
  (call-with-output-file (test-file "index") void)
  (call-with-output-file (test-file "serial") (cut display "01\n" <>))
  (call-with-output-file (test-file "ca.conf")
    (lambda (port)
      (display (string-append "[ca]\ndefault_ca = test\n[test]\n"
                              "database = " (test-file "index") "\n"
                              "serial = " (test-file "serial") "\n"
                              "default_md = sha256\npolicy = names\n"
                              "[names]\ncommonName = supplied\n")
               port)))
  (for-each make-root '("root" "other-root"))
  (make-certificate "intermediate" "root" "basicConstraints=critical,CA:TRUE\n")
  (make-certificate "peer" "root" peer)
  (make-chain "peer" "root")
  (make-certificate "indirect" "intermediate" peer)
  (make-chain "indirect" "intermediate" "root")
  (make-certificate "stranger" "other-root" peer)
  (make-chain "stranger" "other-root")
  ;; the name of the right authority, but not its key
  (make-root "forged-root" "root")
  (make-certificate "forged" "forged-root" peer)
  (make-chain "forged" "forged-root")
  (make-certificate "expired" "root" peer "-startdate" "20200101000000Z" "-enddate" "20210101000000Z"))

(def (test-cleanup!)
  (when (file-exists? test-directory)
    (delete-file-or-directory test-directory #t)))

;; The context of a peer that trusts root.
(def (context name root (ca-file root))
  (check-pointer mutual-tls-test
    (make-mutual-tls-context
      (test-file (string-append root ".crt"))
      (test-file (string-append ca-file ".crt"))
      #f
      (test-file (string-append name ".chain"))
      (test-file (string-append name ".key")))))

;; The context of a server that only sends its own certificate, and accepts any client.
(def (plain-context name)
  (check-pointer mutual-tls-test
    (make-server-ssl-context (test-file (string-append name ".crt"))
                             (test-file (string-append name ".key")))))

;; The context of a server whose certificate file holds its chain, the
;; intermediates after its own, as an authority issues them.
(def (chain-context name)
  (check-pointer mutual-tls-test
    (make-server-ssl-context (test-file (string-append name ".chain"))
                             (test-file (string-append name ".key")))))

;; Connect two peers: what the client and the server say, accepted or refused. With TLS 1.3
;; the client is done before the server checks its certificate, so each is on its own.
(def (connect client server host: (host "peer.test"))
  (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") server) : ServerSocket)
    (def deadline (timeout->deadline 5))
    (def (outcome connect)
      (try
        (using (sock (connect) : StreamSocket)
          (sock.close)
          'accepted)
        (catch (ssl-error? e) 'refused)))
    (let* ((thread (spawn (lambda () (outcome (lambda () (listener.accept))))))
           (client-outcome
            (outcome (lambda ()
                       (ssl-connect (listener.address) timeout: deadline
                                    context: client host: host))))
           (server-outcome (thread-join! thread 5 'timeout)))
      (listener.close)
      [client-outcome server-outcome])))

(def mutual-tls-test
  (test-suite "TLS contexts with an authority"
    (test-case "the v0.18 name refers to the same constructor"
      (check (eq? make-mutual-tls-context make-actor-tls-context) => #t))
    (test-case "peers of the same authority accept each other"
      (check (connect (context "peer" "root") (context "peer" "root")) => '(accepted accepted)))
    (test-case "the root is trusted independently of the additional CA file"
      (check (connect (context "peer" "root" "other-root") (context "peer" "root" "other-root"))
             => '(accepted accepted)))
    (test-case "a chain with an intermediate certificate"
      (check (connect (context "peer" "root") (context "indirect" "root")) => '(accepted accepted))
      (check (connect (context "indirect" "root") (context "peer" "root")) => '(accepted accepted)))
    (test-case "a server sends its chain: a client that trusts only the root verifies it"
      ;; the certificate alone: the client cannot reach the root
      (check (car (connect (context "peer" "root") (plain-context "indirect"))) => 'refused)
      ;; with the intermediate after it in the file
      (check (car (connect (context "peer" "root") (chain-context "indirect"))) => 'accepted))
    (test-case "a client refuses a server of another authority"
      (check (car (connect (context "peer" "root") (context "stranger" "other-root"))) => 'refused)
      (check (car (connect (context "peer" "root") (context "forged" "root"))) => 'refused)
      ;; without its authority in the chain
      (check (car (connect (context "peer" "root") (plain-context "stranger"))) => 'refused))
    (test-case "a server refuses a client of another authority"
      (check (cadr (connect (context "stranger" "root") (context "peer" "root"))) => 'refused)
      (check (cadr (connect (context "forged" "root") (context "peer" "root"))) => 'refused))
    (test-case "an expired certificate is refused"
      (check (car (connect (context "peer" "root") (plain-context "expired"))) => 'refused))
    (test-case "a client refuses a server with another name"
      (check (car (connect (context "peer" "root") (context "peer" "root") host: "other.test"))
             => 'refused))
    (test-case "a server requires a client certificate"
      (check (cadr (connect (insecure-client-ssl-context) (context "peer" "root"))) => 'refused))
    (test-case "a root that isn't there"
      (check (make-mutual-tls-context (test-file "no-such.crt") (test-file "root.crt") #f
                                      (test-file "peer.chain") (test-file "peer.key"))
             => #f))))
