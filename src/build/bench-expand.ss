;;; Expand the bootstrap source modules in one process, sharing their imports
;;; as gxc does. Sampling tools can call the same entry point.
(import :gerbil/expander)
(export main)

(def (main . paths)
  (def stats
    (##exec-stats
     (lambda ()
       (parameterize ((current-compilation-target 'C)
                      (current-expander-compiling? #t))
         (for-each
          (lambda (path)
            (import-module (path-expand path)))
          paths)))))
  (displayln "expanded modules " (length paths))
  (for-each
   (lambda (key)
     (displayln key " " (agetq key stats)))
   '(real-time user-time sys-time gc-real-time nb-gcs bytes-allocated)))
