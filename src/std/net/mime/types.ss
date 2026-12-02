(import ./struct)
(export #t)

(def list-mime-types mime-types-list)
(def list-mime-exensions mime-extensions-list)

(def (get-mime-type name) (lookup-mime-type name))
(def (extension->mime-type ext) (lookup-mime-extension ext))

(def (path-extension->mime-type-name path)
  (alet (ext (path-extension path))
    (let (ext (substring ext 1 (string-length ext)))
      (alet (mt (extension->mime-type ext))
        (&mime-type-name mt)))))

(define-mime-types
  "./mime.types"
  ("text/x-scheme"		"scm" "sps" "sls" "sld")
  ("text/x-scheme.gerbil"	"ss")
  ("application/vnd.ms-outlook"	"msg"))
