;;; -*- Gerbil -*-
;;; © vyzo
;;; Key Derivation functions

(import ./error)
(export scrypt scrypt-workers)

;; How many worker threads scrypt may use. 0 runs it on the calling thread, which holds up
;; all the threads of Gerbil until it is done. Each call takes about 128 * N * r * p bytes,
;; so the workers set how many of these there are at once. In js scrypt always runs on the
;; calling thread.
(def scrypt-workers
  (make-parameter 1 (lambda (n)
                      (if (and (nonnegative-fixnum? n) (s32? n)) n
                          (error "Bad number of scrypt workers" n)))))

(cond-expand
  (,(compilation-target? C)
   (import :std/error
           :std/ffi
           :std/os/device
           :std/os/pipe
           :std/time/timeout
           ./libcrypto)

   ;; Derive size bytes with OpenSSL scrypt. Optional maxmem overrides OpenSSL's memory
   ;; limit in bytes; omitting it keeps the library default. With (scrypt-workers) above 0 a
   ;; worker thread does the work, and writes to a pipe when it is done: the calling thread
   ;; waits for that as for any input, and the other threads keep running.
   (def (scrypt (pass : :u8vector)
                (salt : :u8vector)
                (size :~ nonnegative-fixnum?)
                (N    :~ nonnegative-fixnum? := 131072)
                (r    :~ nonnegative-fixnum? := 8)
                (p    :~ nonnegative-fixnum? := 1)
                maxmem: (maxmem :~ (? (or not u64?)) := #f))
     => :u8vector
     (let (workers (scrypt-workers))
       (if (fx= workers 0)
         (scrypt-here pass salt size N r p maxmem)
         (scrypt-on-worker pass salt size N r p maxmem workers))))

   ;; on the calling thread. Passphrase and salt are borrowed. Release the context and
   ;; cleanse partial output on failure.
   (def (scrypt-here pass salt size N r p maxmem)
     (let ((pctx (check-pointer scrypt
                               (EVP_PKEY_CTX_new_id EVP_PKEY_SCRYPT #f)))
           (output #f)
           (success? #f))
       (unwind-protect!
         (begin
           (with-libcrypto-error scrypt (EVP_PKEY_derive_init pctx))
           (with-libcrypto-error scrypt (EVP_PKEY_CTX_set1_pbe_pass pctx pass))
           (with-libcrypto-error scrypt (EVP_PKEY_CTX_set1_scrypt_salt pctx salt))
           (with-libcrypto-error scrypt (EVP_PKEY_CTX_set_scrypt_N pctx N))
           (with-libcrypto-error scrypt (EVP_PKEY_CTX_set_scrypt_r pctx r))
           (with-libcrypto-error scrypt (EVP_PKEY_CTX_set_scrypt_p pctx p))
           (when maxmem
             (with-libcrypto-error scrypt (EVP_PKEY_CTX_set_scrypt_maxmem_bytes pctx maxmem)))
           (let (bytes (make-u8vector size))
             (set! output bytes)
             (let (outlen (with-libcrypto-error scrypt (EVP_PKEY_derive pctx bytes)))
               (when (fx< outlen size)
                 (u8vector-shrink! bytes outlen))
               (set! success? #t)
               bytes)))
         (unwind-protect!
           (when (and output (not success?)) (OPENSSL_cleanse output))
           (foreign-release! pctx)))))

   ;; on one of the worker threads
   (def (scrypt-on-worker pass salt size N r p maxmem workers)
     (let ((values done notify) (pipe 'in))
       ;; The caller owns both ends until a worker accepts notify.
       (let (job #f)
         (unwind-protect!
          (begin
           (set! job (scrypt_start pass salt size N r p (or maxmem 0) notify workers))
           (unless job
             (when (scrypt_pool_inherited?)
               (raise-context-error scrypt "Cannot reuse the worker pool after fork"))
             (raise-libcrypto-error scrypt N r p))
           (let wait ()
             (let (state (scrypt_job_state job))
               (cond
                ((fx= state 0)
                 (device-wait-input! done !NoTimeout)
                 (wait))
                ((fx= state 1)
                 (let* ((output (make-u8vector size))
                        (outlen (scrypt_job_output job output)))
                   (when (fx< outlen size)
                     (u8vector-shrink! output outlen))
                   output))
                (else
                 ;; the error is the one of the worker; it doesn't have the passphrase
                 (raise (LibCryptoError (exception-context scrypt)
                                        (scrypt_job_error job)
                                        N r p)))))))
          (begin
            (if job (foreign-release! job) (__close-fd notify))
            (device-close done)))))))

  (,(compilation-target? js)
   (import ./evp)

   ;; the limit is the default of OpenSSL
   (def (scrypt (pass : :u8vector)
                (salt : :u8vector)
                (size :~ nonnegative-fixnum?)
                (N    :~ nonnegative-fixnum? := 131072)
                (r    :~ nonnegative-fixnum? := 8)
                (p    :~ nonnegative-fixnum? := 1)
                maxmem: (maxmem :~ (? (or not u64?)) := #f))
     => :u8vector
     (let (output (make-u8vector size))
       ;; the error doesn't have the passphrase
       (unless (fx= 1 (SCRYPT pass salt output N r p (or maxmem 1074790400)))
         (raise-libcrypto-error scrypt N r p))
       output))))
