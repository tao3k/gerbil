;;; -*- Gerbil -*-
;;; © vyzo
;;; string templates
(export write-template)
(import :std/error
        :std/io
        (only-in :std/string/misc reverse!))

;; NB: order of first two argument swapped since v0.18.
;; v0.18 (apply-template template args ...) is now just (write-template #t template args ...)
(def (write-template writer template . args)
  (using (template : :string)
    (with-buffered-writer writer
      (def vars (make-hash-table))

    (let lp ((rest args))
      (match rest
        ([(? keyword? key) val . rest]
         (hash-put! vars (keyword->string key) val)
         (lp rest))
        ([] (void))))

    (let ((len (string-length template)))
      (let lp ((run-start 0) (i 0))
        (if (fx< i len)
          (let ((ch (string-ref template i)))
            (cond
             ((eqv? ch #\\)
              (when (fx> i run-start)
                (writer.write-string-utf8 template run-start i))
              (let ((next (fx+ i 1)))
                (if (fx< next len)
                  (begin
                    (writer.write-char-utf8 (string-ref template next))
                    (let ((after (fx+ next 1)))
                      (lp after after)))
                  (BUG 'apply-template "incomplete character escape" template))))
             ((eqv? ch #\$)
              (when (fx> i run-start)
                (writer.write-string-utf8 template run-start i))
              (let ((next (fx+ i 1)))
                (if (fx< next len)
                  (let ((c2 (string-ref template next)))
                    (cond
                     ((eqv? c2 #\\)
                      (let ((esc (fx+ next 1)))
                        (if (fx< esc len)
                          (begin
                            (writer.write-char-utf8 #\$)
                            (writer.write-char-utf8 (string-ref template esc))
                            (let ((after (fx+ esc 1)))
                              (lp after after)))
                          (BUG 'apply-template "incomplete character escape" template))))
                     ((eqv? c2 #\{)
                      (let find-close ((j (fx+ next 1)))
                        (if (fx< j len)
                          (if (eqv? (string-ref template j) #\})
                            (let ((var (substring template (fx+ next 1) j)))
                              (cond
                               ((hash-get vars var)
                                => (lambda (val)
                                     (writer.write-string-utf8 val)))
                               (else
                                (BUG 'apply-template "undefined template variable" template var)))
                              (let ((after (fx+ j 1)))
                                (lp after after)))
                            (find-close (fx+ j 1)))
                          (BUG 'apply-template "incomplete variable substitution" template))))
                     (else
                      (writer.write-char-utf8 #\$)
                      (writer.write-char-utf8 c2)
                      (let ((after (fx+ next 1)))
                        (lp after after)))))
                  (begin
                    (writer.write-char-utf8 #\$)
                    (void)))))
             (else
              (lp run-start (fx+ i 1)))))
          (when (fx> len run-start)
            (writer.write-string-utf8 template run-start len))))))))
