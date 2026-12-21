;;; -*- Gerbil -*-
;;; The parts of ast.ss for the js target, which it includes.

;; the reader of .ssi files in the host, in interface-reader.js
(def __interface-reader
  (##inline-host-expression "@foreign2host@(@1@)" (include-js "interface-reader.js")))

(def (__read-interface-file path)
  (and (equal? (path-extension path) ".ssi")
       (file-exists? path)
       (let* ((bytes (read-file-u8vector path))
              ;; the state of this read, or null
              (state (##inline-host-expression
                      "@host2foreign@(@1@.scan(@scm2host@(@2@)))"
                      __interface-reader bytes)))
         (and (##inline-host-expression "@host2scm@(@foreign2host@(@1@) !== null)" state)
              (let (count (##inline-host-expression
                           "@host2scm@(@1@.count(@foreign2host@(@2@)))"
                           __interface-reader state))
                (let lp ((i 0))
                  (if (fx< i count)
                    (let* ((text
                            (##inline-host-expression
                             "@host2scm@(@1@.text(@foreign2host@(@2@), @scm2host@(@3@)))"
                             __interface-reader state i))
                           (kind
                            (##inline-host-expression
                             "@host2scm@(@1@.kind(@foreign2host@(@2@), @scm2host@(@3@)))"
                             __interface-reader state i))
                           (name
                            (##inline-host-expression
                             "@host2scm@(@1@.name(@foreign2host@(@2@), @scm2host@(@3@)))"
                             __interface-reader state i))
                           (value
                            (cond
                             ((fx= kind 1) (string->symbol name))
                             ((fx= kind 2) (string->keyword name))
                             (else ; in a list, as #! at the start is a script line
                              (car (call-with-input-string
                                    (string-append "(" text ")") read))))))
                      (##inline-host-statement
                       "@1@.set(@foreign2host@(@2@), @scm2host@(@3@), @4@);"
                       __interface-reader state i (make-AST value #f))
                      (lp (fx+ i 1)))
                    (##inline-host-expression
                     "@1@.build(@foreign2host@(@2@), @3@, @4@, @5@, @6@)"
                     __interface-reader state (cons #f #f) '() (make-AST #f #f)
                     (make-AST 'quote #f)))))))))
