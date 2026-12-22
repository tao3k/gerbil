;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; test for gxdoc
(import :std/test
        :std/io/tempfile
        ./gxdoc)
(export gxdoc-test)

;; as doc/doc-index.ss writes it
(def index
  '(#(("src/std/format/api.md" 5 "### format\nSee the other page.")
      ("src/std/format.md" 7 "### format\n```scheme def\n(format fmt arg ...)\n```\nFormats.")
      ("src/std/io/bio.md" 3 "### open-reader\nOpens a reader.")
      ("src/std/list.md" 4 "### map\nAnother map.")
      ("src/gambit-doc/lists.md" 9 "### map\nApplies a procedure."))
    (|##map| ("gambit-doc/lists" 4 0))
    (format ("std/format/api" 0 1) ("std/format" 1 0))
    (map ("std/list" 3 0) ("gambit-doc/lists" 4 0))
    (open-reader ("std/io/bio" 2 0))
    (printf ("std/format" 1 0))))

(def (with-index thunk)
  (let (file (make-temporary-file-name "gerbil-gxdoc-test-"))
    (call-with-output-file file (cut write index <>))
    (setenv "GERBIL_DOC_INDEX" file)
    (unwind-protect
      (thunk)
      (begin
        (setenv "GERBIL_DOC_INDEX")
        (delete-file file)))))

;; the output for a topic, and whether there is any documentation
(def (doc topic)
  (let* ((found? #f)
         (output (with-output-to-string [] (lambda () (set! found? (show-topic topic))))))
    [found? output]))

(def format-section
  ";; :std/format  (src/std/format.md:7)\n### format\n(format fmt arg ...)\nFormats.\n")
(def map-section
  ";; :gambit-doc/lists  (src/gambit-doc/lists.md:9)\n### map\nApplies a procedure.\n")
(def reader-section
  ";; :std/io/bio  (src/std/io/bio.md:3)\n### open-reader\nOpens a reader.\n")

(def gxdoc-test
  (test-suite "test gxdoc"
    (test-case "gerbil doc"
      (with-index
       (lambda ()
         (check (doc ":std/format#format") => [#t format-section])
         (check (doc "std/format#format") => [#t format-section])
         ;; the module above documents it
         (check (doc ":std/format/api#format")
                => [#t (string-append format-section ";; also in: :std/format/api\n")])
         ;; and here the one below
         (check (doc ":std/io#open-reader") => [#t reader-section])
         ;; the prelude's goes first
         (check (doc "map") => [#t (string-append map-section ";; also in: :std/list\n")])
         (check (doc "##map") => [#t map-section])
         (check (doc ":std/format") => [#t ";; :std/format documents\nformat\nprintf\n"])
         (check (doc ":std/list#format") => [#f "No documentation for :std/list#format\n"])
         (check (doc "nosuch") => [#f "No documentation for nosuch\n"]))))))
