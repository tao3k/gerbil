;;; -*- Gerbil -*-
;;; The parts of loader.ss for the js target, which it includes.

;; the directory of the library that the linked modules come from
(def __linked-libdir #f
  : (Maybe :string))
(def (set-linked-libdir! (dir : :string))
  (set! __linked-libdir dir))

(def (__load-linked-module path)
  (unless __linked-libdir
    (set! __linked-libdir (path-expand "lib" (gerbil-home))))
  (let (prefix (string-append (path-strip-trailing-directory-separator
                               (path-normalize __linked-libdir))
                              "/"))
    (and (string-prefix? prefix path)
         (let* ((modpath (path-strip-extension
                          (substring path (string-length prefix) (string-length path))))
                (name (string->symbol (string-join (string-split modpath #\/) "__"))))
           (and (##lookup-registered-module name)
                (begin
                  (##load-module name)
                  #t))))))
