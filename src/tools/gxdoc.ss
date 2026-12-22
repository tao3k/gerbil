;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Show the documentation of a binding in the terminal
;;; Usage: gxdoc name | :module#name | :module

(import :std/cli/getopt
        :std/interactive/doc)
(export main show-topic)

(def (main . args)
  (call-with-getopt gxdoc-main args
    program: "gxdoc"
    help: "show the documentation of a binding, or the names that a module documents"
    (argument 'topic
      help: "name, :module#name or :module")))

(def (gxdoc-main opt)
  (unless (show-topic (hash-ref opt 'topic))
    (force-output)
    (exit 1)))

;; Show the documentation of a topic, and return whether there is any.
(def (show-topic (topic : :string))
  => :boolean
  (def (show entries)
    (and (pair? entries)
         (begin
           (display-documentation entries)
           #t)))
  (def (name start) (string->symbol (substring topic start (string-length topic))))
  (or (let (hash (string-index topic #\#))
        ;; a name can start with #, such as ##car
        (if (and hash (> hash 0))
          (show (find-documentation (module-name (substring topic 0 hash)) (name (+ hash 1))))
          (or (show-names (module-name topic))
              (show (find-documentation #f (name 0))))))
      (begin
        (displayln "No documentation for " topic)
        #f)))

;; the documentation has the names of the modules without a colon
(def (module-name topic)
  (if (string-prefix? ":" topic)
    (substring topic 1 (string-length topic))
    topic))

(def (show-names module)
  (let (names (documented-names module))
    (and (pair? names)
         (begin
           (displayln ";; :" module " documents")
           (for-each displayln names)
           #t))))
