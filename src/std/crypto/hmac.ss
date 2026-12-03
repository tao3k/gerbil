;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; libcrypto hmac

(import :std/error
        :std/ffi
        ./libcrypto
        ./error)
(export #t)

;; Compute HMAC over bytes[start:end], raising if OpenSSL cannot produce a digest.
(def (hmac-digest (md     :~ EVP_MD? :- :foreign)
                  (key    : :u8vector)
                  (bytes  : :u8vector)
                  (start  :~ (in-range-inclusive? 0 (u8vector-length bytes))
                          :- :fixnum :=  0)
                  (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                          :- :fixnum := (u8vector-length bytes)))
  => :u8vector
  (let ((size (EVP_MD_size md)))
    (unless (fx> size 0)
      (raise-bad-argument hmac-digest "fixed-size EVP_MD" md))
    (let ((digest (make-u8vector size)))
      (with-libcrypto-error hmac-digest (HMAC md key bytes start end digest))
      digest)))

(defsyntax-case defhmac ()
  ((_ name evp-expr)
   (with-identifiers ((md-handle #'name "%hmac-md-" #'name)
                      (md-size   #'name "%hmac-md-size-" #'name))
     #'(begin
         (def md-handle evp-expr)
         (def md-size (if md-handle (EVP_MD_size md-handle) 0))
         (def (name (key    : :u8vector)
                    (bytes  : :u8vector)
                    (start  :~ (in-range-inclusive? 0 (u8vector-length bytes))
                            :- :fixnum :=  0)
                    (end    :~ (in-range-inclusive? start (u8vector-length bytes))
                            :- :fixnum := (u8vector-length bytes)))
           => :u8vector
           (unless (and md-handle (fx> md-size 0))
             (raise-contract-violation name "digest not available"))
           (let ((digest (make-u8vector md-size)))
             (with-libcrypto-error name (HMAC md-handle key bytes start end digest))
             digest))))))

(defhmac hmac-md5 (EVP_md5))
(defhmac hmac-sha1 (EVP_sha1))
(defhmac hmac-sha256 (EVP_sha256))
(defhmac hmac-sha384 (EVP_sha384))
(defhmac hmac-sha512 (EVP_sha512))
