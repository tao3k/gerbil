;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; what reads the body of a module with #lang :javascript
(import (only-in :gerbil/expander raise-syntax-error current-module-reader-path)
        :std/error
        ./parser
        ./compiler)
(export read-module-body)

(def (read-module-body port)
  (parameterize ((current-source-path (current-module-reader-path)))
    ;; the line of #lang was read already
    (let (text (string-append "\n" (read-all port)))
      (compile-module
       (try (parse-module text)
            (catch (ParsecError? e)
              (let (location (ParsecError-location e))
                (raise-syntax-error #f (Error-message e)
                                    (at-location location "JavaScript")))))))))

(def (read-all port)
  (let (text (read-line port #f))
    (if (eof-object? text) "" text)))
