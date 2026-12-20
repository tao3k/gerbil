;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/test
        ./struct
        ./types
        ./file)
(export mime-test)

(def mime-test
  (test-suite "MIME types"
    (test-case "Both indexes refer to the registered type"
      (let (mt (get-mime-type (string-copy "text/x-scheme.gerbil")))
        (check (mime-type? mt) => #t)
        (check (eq? (extension->mime-type (string-copy "ss")) mt) => #t)
        (check (eq? (aget "ss" (list-mime-exensions)) mt) => #t)
        (check (eq? (aget "text/x-scheme.gerbil" (list-mime-types)) mt) => #t))
      (check (path-extension->mime-type-name "/tmp/file.ss") => "text/x-scheme.gerbil")
      (check (mime-file-type "file.jpg") => "image/jpeg"))

    (test-case "Unknown or missing extensions"
      (check (get-mime-type "unknown/gerbil") => #f)
      (check (extension->mime-type "unknown-extension") => #f)
      (for-each
       (lambda (path)
         (check (path-extension->mime-type-name path) => #f)
         (check (mime-file-type path) => "application/octet-stream"))
       '("README" "file." "file.unknown-extension")))))
