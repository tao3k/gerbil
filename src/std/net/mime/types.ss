(import ./struct)
(export #t)

(def (list-mime-types)
  => (AList :string mime-type)
  (hash->list mime-types))

(def (list-mime-exensions)
  => (AList :string mime-type)
  (hash->list mime-extensions))

(def (get-mime-type (name : :string))
  => (Maybe mime-type)
  (mime-types.ref name #f))

(def (extension->mime-type (ext : :string))
  => (Maybe mime-type)
  (mime-extensions.ref ext #f))

(def (path-extension->mime-type-name (path : :string))
  => (Maybe :string)
  (let (ext (path-extension path))
    (and (string-prefix? "." ext)
         (alet (mt (extension->mime-type (substring ext 1 (string-length ext))))
           mt.name))))

(define-mime-types
  "./mime.types"
  ("text/x-scheme"		"scm" "sps" "sls" "sld")
  ("text/x-scheme.gerbil"	"ss")
  ("application/vnd.ms-outlook"	"msg"))
