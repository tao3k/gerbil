;;; -*- Gerbil -*-
;;; © vyzo
;;; libssl FFI
(def SSL_ERROR_WANT_READ  #\r)
(def SSL_ERROR_WANT_WRITE #\w)

(def (make-client-ssl-context (min-protocol-version TLS1_2_VERSION))
  (make-client-ssl-context/v min-protocol-version))

(def (make-server-ssl-context cert-path key-path
                              (min-protocol-version TLS1_2_VERSION))
  (make-server-ssl-context/v cert-path key-path min-protocol-version))

(cond-expand
  (,(compilation-target? C)
(export (except-out #t EVP_PKEY? def-ssl-call
                    __ssl-connect __ssl-accept __ssl-read __ssl-write
                    __ssl-shutdown __ssl-set-host __ssl-set-fd))
(import :std/ffi
        (runtime: :std/crypto/libcrypto))

(C-ffi-macrology)
(C-include "<arpa/inet.h>"
           "<openssl/ssl.h>"
           "<openssl/conf.h>"
           "<openssl/err.h>"
           "<openssl/bio.h>"
           "<openssl/x509v3.h>")

;; SYSCALL does not preserve errno in the existing result representation, so it
;; cannot safely be classified as a retryable peer failure. statem.c appends
;; INTERNAL_ERROR after buffer allocation failures. ERR_GET_REASON retains the
;; common/fatal flags present in these constants; do not strip flags on one side
;; or classify every fatal protocol error as local. Leave the error queue intact.
(def-C-lambda (SSL_error_is_local (code : int) (last : unsigned-long))
  => bool
  "___return(___arg1 == SSL_ERROR_SYSCALL ||
             ERR_GET_REASON(___arg2) == ERR_R_MALLOC_FAILURE ||
             ERR_GET_REASON(___arg2) == ERR_R_INTERNAL_ERROR);")

(C-declare #<<END-C
static int ffi_sk_GENERAL_NAME_num(const STACK_OF(GENERAL_NAME) *sk)
{
  return OPENSSL_sk_num((const OPENSSL_STACK *)sk);
}

static GENERAL_NAME *ffi_sk_GENERAL_NAME_value(const STACK_OF(GENERAL_NAME) *sk, int idx)
{
  return (GENERAL_NAME *)OPENSSL_sk_value((const OPENSSL_STACK *)sk, idx);
}

static int ffi_ssl_gerbil_data_index;

static ___SCMOBJ ffi_release_SSL_CTX (void *ptr)
{
 SSL_CTX_free((SSL_CTX*) ptr);
 return ___FIX (___NO_ERR);
}

static ___SCMOBJ ffi_release_SSL (void *ptr)
{
 SSL_free((SSL*) ptr);
 return ___FIX (___NO_ERR);
}

static ___SCMOBJ ffi_release_X509 (void *ptr)
{
 X509_free((X509*) ptr);
 return ___FIX (___NO_ERR);
}

static ___SCMOBJ ffi_ssl_error(SSL *ssl, int r, ___SCMOBJ detail)
{
 int err = SSL_get_error(ssl, r);
 unsigned long last = ERR_peek_last_error();
 switch (err) {
  case SSL_ERROR_WANT_READ:
   return ___CHR(114);
  case SSL_ERROR_WANT_WRITE:
   return ___CHR(119);
  case SSL_ERROR_ZERO_RETURN:
   return ___FIX(0);
  default: {
   ___S64 *fields = ___CAST(___S64*, ___BODY_AS(detail, ___tS64VECTOR));
   fields[0] = r;
   fields[1] = err;
   fields[2] = last;
   return ___FAL;
  }
 }
}

static SSL* ffi_ssl_new(SSL_CTX *ctx)
{
 SSL *ssl = SSL_new(ctx);
 if (!ssl) {
  return NULL;
 }

 void *ctxdata = SSL_CTX_get_app_data(ctx);
 if (ctxdata) {
   SSL_set_ex_data(ssl, ffi_ssl_gerbil_data_index, ctxdata);
 }

 return ssl;
}

/* Scheme threads share the OS thread's error queue. Clear it before each I/O
 * operation, keeping the operation and its error capture in the same C call. */
static ___SCMOBJ ffi_ssl_connect(SSL *ssl, ___SCMOBJ detail)
{
 ERR_clear_error();
 int r = SSL_connect(ssl);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

static ___SCMOBJ ffi_ssl_accept(SSL *ssl, ___SCMOBJ detail)
{
 ERR_clear_error();
 int r = SSL_accept(ssl);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

static ___SCMOBJ ffi_ssl_read(SSL *ssl, ___SCMOBJ buf, int start, int end, ___SCMOBJ detail)
{
 ERR_clear_error();
 int r = SSL_read(ssl, U8_DATA (buf) + start, end - start);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

static ___SCMOBJ ffi_ssl_write(SSL *ssl, ___SCMOBJ buf, int start, int end, ___SCMOBJ detail)
{
 ERR_clear_error();
 int r = SSL_write(ssl, U8_DATA (buf) + start, end - start);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

static ___SCMOBJ ffi_ssl_shutdown(SSL *ssl, ___SCMOBJ detail)
{
 ERR_clear_error();
 int r = SSL_shutdown(ssl);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
}

static ___SCMOBJ ffi_ssl_set_host(SSL *ssl, char* hostname, ___SCMOBJ detail)
{
 unsigned char ip[sizeof(struct in6_addr)];
 size_t iplen = 0;
 if (hostname && inet_pton(AF_INET, hostname, ip) == 1) {
  iplen = sizeof(struct in_addr);
 } else if (hostname && inet_pton(AF_INET6, hostname, ip) == 1) {
  iplen = sizeof(struct in6_addr);
 }

 /* Replace both reference identifiers. Only DNS names are sent as SNI. */
 const char *dns = iplen ? NULL : hostname;
 X509_VERIFY_PARAM *param = SSL_get0_param(ssl);
 int r = X509_VERIFY_PARAM_set1_ip(param, iplen ? ip : NULL, iplen)
      && X509_VERIFY_PARAM_set1_host(param, dns, 0)
      && SSL_set_tlsext_host_name(ssl, dns);
 if (r <= 0) {
  return ffi_ssl_error(ssl, r, detail);
 }

 return ___FIX(r);
}

static ___SCMOBJ ffi_ssl_set_fd(SSL *ssl, int fd, ___SCMOBJ detail)
{
 int r = SSL_set_fd(ssl, fd);
 if (r > 0) {
  return ___FIX(r);
 }

 return ffi_ssl_error(ssl, r, detail);
 }

static SSL_CTX *ffi_client_ssl_ctx(int min_protocol_version)
{
 SSL_CTX *ctx = SSL_CTX_new(TLS_client_method());
 if (!ctx) {
  return NULL;
 }

 int r = SSL_CTX_set_min_proto_version(ctx, min_protocol_version);
 if (r <= 0) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
 }

 SSL_CTX_set_default_verify_paths(ctx);
 SSL_CTX_set_verify(ctx, SSL_VERIFY_PEER, NULL);
 return ctx;
}

static int ffi_ssl_verify_insecure(int preverify, X509_STORE_CTX *ctx)
{
 return 1;
}

static SSL_CTX *ffi_insecure_ssl_ctx()
{
 SSL_CTX *ctx = SSL_CTX_new(TLS_method());
 if (!ctx) {
  return NULL;
 }

 SSL_CTX_set_verify(ctx, SSL_VERIFY_NONE, ffi_ssl_verify_insecure);
 return ctx;
}

static SSL_CTX *ffi_server_ssl_ctx(const char *cert_path, const char *privk_path, int min_protocol_version)
{
 SSL_CTX *ctx = SSL_CTX_new(TLS_server_method());
 if (!ctx) {
  return NULL;
 }

 int r = SSL_CTX_set_min_proto_version(ctx, min_protocol_version);
  if (r <= 0) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
 }


 r = SSL_CTX_use_certificate_file(ctx, cert_path, SSL_FILETYPE_PEM);
 if (r <= 0) {
  SSL_CTX_free(ctx);
  ERR_print_errors_fp(stderr);
  return NULL;
  }

 r = SSL_CTX_use_PrivateKey_file(ctx, privk_path, SSL_FILETYPE_PEM);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
  }

 SSL_CTX_set_verify(ctx, SSL_VERIFY_NONE, NULL);
 return ctx;
}

static int ffi_ssl_verify_actor(int preverify, X509_STORE_CTX *ctx)
{
 if (preverify) {
  return 1;
 }

 // this dance is REQUIRED because openssl won't accept a self-signed root CA otherwise.
 SSL *ssl = X509_STORE_CTX_get_ex_data(ctx, SSL_get_ex_data_X509_STORE_CTX_idx());
 STACK_OF(X509) *catrust = SSL_get_ex_data(ssl, ffi_ssl_gerbil_data_index);
 if (!catrust) {
  return 0;
 }

 X509_STORE_CTX_set0_trusted_stack(ctx, catrust);
 return X509_verify_cert(ctx);
}


__thread char openssl_x509_name_buf[16384];
static char *ffi_X509_get_common_name(X509 *cert)
{
 const X509_NAME *name = X509_get_subject_name(cert);
 int index = name ? X509_NAME_get_index_by_NID(name, NID_commonName, -1) : -1;
 if (index < 0) {
  return NULL;
 }

 const X509_NAME_ENTRY *entry = X509_NAME_get_entry(name, index);
 unsigned char *utf8 = NULL;
 int len = ASN1_STRING_to_UTF8(&utf8, X509_NAME_ENTRY_get_data(entry));
 char *result = NULL;
 if (len > 0 && (size_t)len < sizeof(openssl_x509_name_buf) && !memchr(utf8, 0, len)) {
  memcpy(openssl_x509_name_buf, utf8, len);
  openssl_x509_name_buf[len] = 0;
  result = openssl_x509_name_buf;
 }
 OPENSSL_free(utf8);
 return result;
}

static char *ffi_X509_get_san_uris(X509 *cert)
{
 size_t cursor = 0;
 GENERAL_NAMES *san_names = X509_get_ext_d2i(cert, NID_subject_alt_name, NULL, NULL);
 if (!san_names) {
  return NULL;
 }

 int count = ffi_sk_GENERAL_NAME_num(san_names);
 for (int i = 0; i < count; i++) {
  const GENERAL_NAME *name = ffi_sk_GENERAL_NAME_value(san_names, i);
  if (name->type == GEN_URI) {
   const ASN1_IA5STRING *uri = name->d.uniformResourceIdentifier;
#if OPENSSL_VERSION_NUMBER >= 0x40100000L
   size_t len = ASN1_STRING_get_length(uri);
#else
   size_t len = ASN1_STRING_length(uri);
#endif
   if (len > sizeof(openssl_x509_name_buf) - cursor - 2) {
    break;
   }
   memcpy(openssl_x509_name_buf + cursor, ASN1_STRING_get0_data(uri), len);
   cursor += len;
   openssl_x509_name_buf[cursor++] = ',';
  }
 }
 GENERAL_NAMES_free(san_names);
 if (!cursor) {
  return NULL;
 }

 openssl_x509_name_buf[cursor] = 0;
 return openssl_x509_name_buf;
}

static X509 *ffi_X509_read(const char *path)
{
 BIO *bp = BIO_new(BIO_s_file());
 if (!bp) {
  return NULL;
 }

 int r = BIO_read_filename(bp, path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  return NULL;
 }

 X509 *x509 = PEM_read_bio_X509(bp, NULL, 0, NULL);
 if (!x509) {
  ERR_print_errors_fp(stderr);
  BIO_free(bp);
  return NULL;
 }

 BIO_free(bp);
 return x509;
}

static SSL_CTX *ffi_actor_tls_ctx(const char *caroot, const char *ca_file, const char *ca_path, const char *cert_chain_path, const char *privk_path)
{
 int r;

 SSL_CTX *ctx = SSL_CTX_new(TLS_method());
 if (!ctx) {
  return NULL;
 }

 // this dance is REQUIRED because openssl won't accept a self-signed root CA otherwise.
 X509 *caroot_cert = ffi_X509_read(caroot);
 if (caroot_cert) {
  STACK_OF(X509) *catrust = sk_X509_new_null();
  sk_X509_push(catrust, caroot_cert);

  r = SSL_CTX_set_min_proto_version(ctx, TLS1_2_VERSION);
  if (r <= 0) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
 }

  r = SSL_CTX_set_app_data(ctx, catrust);
  if (r <= 0) {
   ERR_print_errors_fp(stderr);
   SSL_CTX_free(ctx);
   return NULL;
  }
 }

 r = SSL_CTX_set_session_id_context(ctx, "gerbil", 6);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_use_certificate_chain_file(ctx, cert_chain_path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_use_PrivateKey_file(ctx, privk_path, SSL_FILETYPE_PEM);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_load_verify_locations(ctx, ca_file, ca_path);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 r = SSL_CTX_build_cert_chain(ctx, SSL_BUILD_CHAIN_FLAG_CHECK);
 if (r <= 0) {
  ERR_print_errors_fp(stderr);
  SSL_CTX_free(ctx);
  return NULL;
 }

 SSL_CTX_set_client_CA_list(ctx, SSL_load_client_CA_file(ca_file));
 SSL_CTX_set_verify(ctx, SSL_VERIFY_PEER|SSL_VERIFY_FAIL_IF_NO_PEER_CERT|0, ffi_ssl_verify_actor);
 return ctx;
}

static int ffi_ssl_verify_self_signed(int preverify, X509_STORE_CTX *ctx)
{
 if (preverify) {
  return 1;
 }

 X509 *cert = X509_STORE_CTX_get_current_cert(ctx);

 int err = X509_STORE_CTX_get_error(ctx);
 int depth = X509_STORE_CTX_get_error_depth(ctx);
 if (err == X509_V_ERR_DEPTH_ZERO_SELF_SIGNED_CERT && depth == 0) {
  if (X509_self_signed(cert, 1) == 1) {
   X509_STORE_CTX_set_error(ctx, X509_V_OK);
   return 1;
  }
 }

 return 0;
}

static SSL_CTX *ffi_self_signed_tls_ctx(EVP_PKEY *pkey, char *hostname)
{
 int r;
 X509 *x509 = NULL;
 X509_NAME *name = NULL;
 GENERAL_NAMES *names = NULL;
 GENERAL_NAME *dns = NULL;

 SSL_CTX *ctx = SSL_CTX_new(TLS_method());
 if (!ctx) {
  return NULL;
 }

 r = SSL_CTX_use_PrivateKey(ctx, pkey);
 if (r <= 0) {
  goto error;
 }

 r = SSL_CTX_set_min_proto_version(ctx, TLS1_3_VERSION);
 if (r <= 0) {
  goto error;
 }

 x509 = X509_new();
 if (!x509) {
  goto error;
 }

 /* Publish the DID-derived DNS name for TLS hostname verification. */
 names = sk_GENERAL_NAME_new_null();
 dns = a2i_GENERAL_NAME(NULL, NULL, NULL, GEN_DNS, hostname, 0);
 if (!names || !dns || !sk_GENERAL_NAME_push(names, dns)) {
  goto error;
 }
 dns = NULL; /* names owns the entry */
 if (X509_set_version(x509, 2) != 1 ||
     X509_add1_ext_i2d(x509, NID_subject_alt_name, names, 0, 0) != 1 ||
     X509_set_pubkey(x509, pkey) != 1 ||
     !X509_gmtime_adj(X509_get_notBefore(x509), 0) ||
     !X509_time_adj_ex(X509_get_notAfter(x509), 36500, 0, NULL)) {
  goto error;
 }

 name = X509_NAME_new();
 if (!name ||
     X509_NAME_add_entry_by_txt(name, "CN", MBSTRING_ASC,
                               (unsigned char *)hostname, -1, -1, 0) != 1 ||
     X509_NAME_add_entry_by_txt(name, "C", MBSTRING_ASC,
                               (unsigned char *)"UN", -1, -1, 0) != 1 ||
     X509_NAME_add_entry_by_txt(name, "O", MBSTRING_ASC,
                               (unsigned char *)"Mighty Gerbils", -1, -1, 0) != 1 ||
     X509_NAME_add_entry_by_txt(name, "L", MBSTRING_ASC,
                               (unsigned char *)"Internet", -1, -1, 0) != 1 ||
     X509_set_subject_name(x509, name) != 1 ||
     X509_set_issuer_name(x509, name) != 1 ||
     X509_sign(x509, pkey, NULL) <= 0) {
  goto error;
 }

 r = SSL_CTX_use_certificate(ctx, x509);
 if (r <= 0) {
  goto error;
 }

 SSL_CTX_set_verify(ctx, SSL_VERIFY_PEER|SSL_VERIFY_FAIL_IF_NO_PEER_CERT|0, ffi_ssl_verify_self_signed);

 X509_NAME_free(name);
 GENERAL_NAMES_free(names);
 X509_free(x509);
 return ctx;

error:
 GENERAL_NAME_free(dns);
 X509_NAME_free(name);
 GENERAL_NAMES_free(names);
 ERR_print_errors_fp(stderr);
 SSL_CTX_free(ctx);
 if (x509) {
  X509_free(x509);
 }
 return NULL;
}


#ifndef ___GERBIL_FFI_RELEASE_PKEY
static ___SCMOBJ ffi_release_EVP_PKEY (void *ptr)
{
  EVP_PKEY_free ((EVP_PKEY*)ptr);
  return ___FIX (___NO_ERR);
}
#endif

END-C
)

(C-initialize #<<END-C
ffi_ssl_gerbil_data_index = SSL_get_ex_new_index(0, "gerbil data", NULL, NULL, NULL);
END-C
)

(def-C-const*
  TLS1_VERSION
  TLS1_1_VERSION
  TLS1_2_VERSION
  TLS1_3_VERSION)

(def-C-type/pointer SSL_METHOD)
(def-C-type/pointer SSL_CTX release: "ffi_release_SSL_CTX")
(def-C-type/pointer SSL     release: "ffi_release_SSL")
(def-C-type/pointer X509    release: "ffi_release_X509")

(def-C-lambda SSL_new (SSL_CTX*) SSL* "ffi_ssl_new")

(def (make-ssl-diagnostic-buffer)
  => :s64vector
  (make-s64vector 3 0))

;; The socket owns a three-word diagnostic buffer. Snapshot a failure before
;; the next TLS operation can overwrite it; successful I/O allocates nothing here.
(defrule (def-ssl-call (name (arg type) ...) raw impl)
  (begin
    (def-C-lambda raw (type ... scheme-object) scheme-object impl)
    (def (name arg ... (detail :- :s64vector))
      (declare (not interrupts-enabled))
      (or (raw arg ... detail)
          [(s64vector-ref detail 0) (s64vector-ref detail 1) (s64vector-ref detail 2)]))))

(def-ssl-call (SSL_connect (ssl SSL*))
  __ssl-connect "ffi_ssl_connect")
(def-ssl-call (SSL_accept (ssl SSL*))
  __ssl-accept "ffi_ssl_accept")
(def-ssl-call (SSL_read (ssl SSL*) (buf scheme-object) (start int) (end int))
  __ssl-read "ffi_ssl_read")
(def-ssl-call (SSL_write (ssl SSL*) (buf scheme-object) (start int) (end int))
  __ssl-write "ffi_ssl_write")
(def-ssl-call (SSL_shutdown (ssl SSL*))
  __ssl-shutdown "ffi_ssl_shutdown")
(def-ssl-call (SSL_set_host (ssl SSL*) (host char-string))
  __ssl-set-host "ffi_ssl_set_host")
(def-ssl-call (SSL_set_fd (ssl SSL*) (fd int))
  __ssl-set-fd "ffi_ssl_set_fd")
(def-C-lambda SSL_get_peer_certificate (SSL*) X509*)

(def-C-lambda make-client-ssl-context/v (int) SSL_CTX* "ffi_client_ssl_ctx")
(def-C-lambda make-insecure-client-ssl-context () SSL_CTX* "ffi_insecure_ssl_ctx")
(def-C-lambda make-server-ssl-context/v (char-string char-string int) SSL_CTX* "ffi_server_ssl_ctx")
(def-C-lambda make-actor-tls-context (char-string char-string char-string char-string char-string) SSL_CTX* "ffi_actor_tls_ctx")

;; aliased from libcrypto
(def-C-type/pointer EVP_PKEY release: "ffi_release_EVP_PKEY")

(def-C-lambda make-self-signed-tls-context (EVP_PKEY* char-string) SSL_CTX* "ffi_self_signed_tls_ctx")

(def-C-lambda X509_get_pubkey (X509*) EVP_PKEY*)
(def-C-lambda X509_get_common_name (X509*) UTF-8-string "ffi_X509_get_common_name")
(def-C-lambda X509_get_san_uris (X509*) char-string "ffi_X509_get_san_uris")
(def-C-lambda X509_read (char-string) X509* "ffi_X509_read"))

  (,(compilation-target? js)
   (export #t)
   (import (only-in :std/os/socket sockets)
           (only-in :std/misc/ports read-all-as-u8vector))

   (def TLS1_VERSION #x301)
   (def TLS1_1_VERSION #x302)
   (def TLS1_2_VERSION #x303)
   (def TLS1_3_VERSION #x304)

   (def tls
     (##inline-host-expression
      "@host2foreign@(@foreign2host@(@1@)(@foreign2host@(@2@)))"
      (include-js "libssl.js") sockets))

   (defrules defpredicates ()
     ((_ (proc property) ...)
      (begin
        (def (proc obj)
          (##inline-host-expression
           "@host2scm@(@1@ instanceof @Foreign@ && @foreign2host@(@1@)?.[@scm2host@(@2@)] !== undefined)"
           obj property))
        ...)))
   (defpredicates
     (SSL_CTX? "context")
     (SSL? "ssl")
     (X509? "validTo"))

   ;; the contents of a file, or of a list of files
   (def (read-files path)
     (if (list? path)
       (map read-files path)
       (call-with-input-file path (cut read-all-as-u8vector <>))))
   ;; => #f for an error, with the message in stderr, like the functions in C
   (defrule (with-files ((name path) ...) body ...)
     (with-catch
      (lambda (exn)
        (display-exception exn (current-error-port))
        #f)
      (lambda ()
        (let ((name (read-files path)) ...)
          body ...))))

   ;; Contexts. These return #f for an error.
   (def (make-client-ssl-context/v version)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).client(@scm2host@(@2@), true))"
      tls version))
   (def (make-insecure-client-ssl-context)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).client(undefined, false))"
      tls))
   (def (make-server-ssl-context/v cert-path key-path version)
     (with-files ((cert cert-path) (key key-path))
       (##inline-host-expression
        "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).server(@2@.@elems@, @3@.@elems@, @scm2host@(@4@)))"
        tls cert key version)))
   (def (make-actor-tls-context caroot ca-file ca-path cert-chain-path key-path)
     (with-files ((root caroot)
                  (cert cert-chain-path)
                  (key key-path)
                  (more (append (if ca-file [ca-file] [])
                                (if ca-path
                                  (map (cut path-expand <> ca-path) (directory-files ca-path))
                                  []))))
       (let (ca (u8vector-concatenate [root more ...]))
         (##inline-host-expression
          "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).actor(@2@.@elems@, @3@.@elems@, @4@.@elems@))"
          tls ca cert key))))
   (def (make-self-signed-tls-context key hostname)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).selfSigned(@foreign2host@(@2@), @scm2host@(@3@)))"
      tls key hostname))

   ;; => a number above 0, SSL_ERROR_WANT_READ, or [result code message] for an error
   (def (tls-result result)
     (cond
      ((vector? result) (vector->list result))
      ((eqv? result -1) SSL_ERROR_WANT_READ)
      (else result)))

   ;; The calls take the socket's diagnostic buffer, as in C, but fill nothing in:
   ;; an error comes back as [result code message] itself.
   (def (make-ssl-diagnostic-buffer)
     (make-s64vector 3 0))

   (def (SSL_new context)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).make(@foreign2host@(@2@)))"
      tls context))
   (def (SSL_set_fd ssl fd (detail #f))
     (##inline-host-expression
      "(@foreign2host@(@1@).fd = @scm2host@(@2@), @host2scm@(1))" ssl fd))
   (def (SSL_set_host ssl host (detail #f))
     (##inline-host-expression
      "(@foreign2host@(@1@).host = @scm2host@(@2@), @host2scm@(1))" ssl host))
   (def (SSL_connect ssl (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).connect(@foreign2host@(@2@)))"
       tls ssl)))
   (def (SSL_accept ssl (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).accept(@foreign2host@(@2@)))"
       tls ssl)))
   (def (SSL_read ssl output start end (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).read(@foreign2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@)))"
       tls ssl output start end)))
   (def (SSL_write ssl input start end (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).write(@foreign2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@)))"
       tls ssl input start end)))
   (def (SSL_shutdown ssl (detail #f))
     (tls-result (##inline-host-expression
       "@host2scm@(@foreign2host@(@1@).shutdown(@foreign2host@(@2@)))"
       tls ssl)))

   ;; like SSL_ERROR_SYSCALL in C
   (def (SSL_error_is_local code last)
     (eqv? code 5))
   (def (ERR_error_string last)
     (if (string? last) last (number->string last)))

   ;; Certificates
   (def (SSL_get_peer_certificate ssl)
     (##inline-host-expression
      "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).certificate(@foreign2host@(@2@)))"
      tls ssl))
   (def (X509_read path)
     (with-files ((bytes path))
       (##inline-host-expression
        "((x) => x ? @host2foreign@(x) : @host2scm@(false))(@foreign2host@(@1@).readCertificate(@2@.@elems@))"
        tls bytes)))
   (def (X509_get_common_name cert)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).commonName(@foreign2host@(@2@)) ?? false)"
      tls cert))
   (def (X509_get_san_uris cert)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).uris(@foreign2host@(@2@)) ?? false)"
      tls cert))
   ;; a key for crypto/evp. Only Ed25519 keys have their bytes.
   (def (X509_get_pubkey cert)
     (##inline-host-expression
      "@host2foreign@({ public: @foreign2host@(@1@).publicKey(@foreign2host@(@2@)) })"
      tls cert))))
