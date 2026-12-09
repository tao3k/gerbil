;;; -*- Gerbil -*-
;;; © vyzo
;;; log file compression
(import :std/error
        (only-in :std/os/signal kill SIGTERM))
(export #t)

(def (compress-gzip (file : :string)) => :string
  (let ((ftype (file-info-type (file-info file #f))))
    (unless (eq? ftype 'regular)
      (raise-io-error compress-gzip "refusing to compress non-regular file"
                      file: file type: ftype)))
  (let ((proc #f)
        (status #f))
    (unwind-protect
      (begin
        (let ()
          (declare (not interrupts-enabled))
          (set! proc (open-process [path: "gzip"
                                    arguments: ["-f" "--" file]
                                    stdin-redirection: #t
                                    stdout-redirection: #t
                                    stderr-redirection: #t])))
        (ignore-errors (close-output-port proc))
        (let loop ()
          (unless (eof-object? (read-char proc))
            (loop)))
        (set! status (process-status proc)))
      (when proc
        (unwind-protect
          (ignore-errors (close-port proc))
          (unless status
            (ignore-errors (kill (process-pid proc) SIGTERM))
            (ignore-errors (process-status proc))))))
    (unless (and (fixnum? status) (fxzero? status))
      (raise-io-error compress-gzip "error compressing log file" file: file status: status))
    (string-append file ".gz")))
