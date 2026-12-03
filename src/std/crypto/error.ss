;;; -*- Gerbil -*-
;;; © vyzo
;;; libcrypto errors
(import :std/error
        ./libcrypto)
(export #t)

(deferror-class LibCryptoError () libcrypto-error?
  (lambda (self ctx errno . irritants)
    (Error:::init! self
                   (or (ERR_reason_error_string errno) "libcrypto: Unknown error")
                   where: ctx
                   irritants:
                   [(string-append
                     (or (ERR_lib_error_string errno) "?") ":"
                     (or (ERR_func_error_string errno) "?"))
                    errno irritants ...])))

(defrule (raise-libcrypto-error where irritants ...)
  (abort!
   (raise
    (LibCryptoError (exception-context where)
                    (ERR_get_error)
                    irritants ...))))

(defsyntax-case with-libcrypto-error (positive? non-negative?)
  ((_ where (prim arg ...) positive?)
   (with-syntax ((($arg ...) (gentemps #'(arg ...))))
     #'(let (($arg arg) ...)
         (let-values (((ok? res)
                       (let ()
                         (declare (not interrupts-enabled)
                                  (mostly-fixnum))
                         (##check-heap-limit)
                         (ERR_clear_error)
                         (let ((result (prim $arg ...)))
                           (if (and (##fixnum? result) (##fx> result 0))
                             (values #t result)
                             (values #f (ERR_get_error)))))))
           (if ok?
             res
             (abort!
              (raise
               (LibCryptoError (exception-context where)
                               res
                               'prim $arg ...))))))))
  ((_ where (prim arg ...) non-negative?)
   (with-syntax ((($arg ...) (gentemps #'(arg ...))))
     #'(let (($arg arg) ...)
         (let-values (((ok? res)
                       (let ()
                         (declare (not interrupts-enabled)
                                  (mostly-fixnum))
                         (##check-heap-limit)
                         (ERR_clear_error)
                         (let ((result (prim $arg ...)))
                           (if (and (##fixnum? result) (##fx>= result 0))
                             (values #t result)
                             (values #f (ERR_get_error)))))))
           (if ok?
             res
             (abort!
              (raise
               (LibCryptoError (exception-context where)
                               res
                               'prim $arg ...))))))))
  ((_ where (prim arg ...) success?)
   (with-syntax ((($arg ...) (gentemps #'(arg ...))))
     #'(let (($arg arg) ...)
         (let-values (((ok? res)
                       (let ()
                         (declare (not interrupts-enabled)
                                  (mostly-fixnum))
                         (##check-heap-limit)
                         (ERR_clear_error)
                         (let ((result (prim $arg ...)))
                           (if (success? result)
                             (values #t result)
                             (values #f (ERR_get_error)))))))
           (if ok?
             res
             (abort!
              (raise
               (LibCryptoError (exception-context where)
                               res
                               'prim $arg ...))))))))
  ((_ where primop)
   #'(with-libcrypto-error where primop positive?)))
