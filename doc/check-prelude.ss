;;; © Gerbil contributors
;;; Run from the checkout root with ./run.sh gxi doc/check-prelude.ss
(import :gerbil/expander (only-in :std/string/misc string-trim))

;; Keep the public name and phase, even when the binding is re-exported.
(def (indexed-binding? binding)
  (cond
   ((import-binding? binding) (indexed-binding? (import-binding-e binding)))
   ((alias-binding? binding) #t)
   ((syntax-binding? binding)
    (let (e (syntax-binding-e binding))
      (or (user-expander? e) (import-expander? e)
          (export-expander? e) (import-export-expander? e))))
   (else #f)))

(def (main . args)
  (def pending (make-hash-table-eq))
  (def core (import-module ':gerbil/core #f #t))
  (for-each
   (lambda (out)
     (when (indexed-binding? (core-resolve-module-export out))
       (let ((name (module-export-name out))
             (phase (module-export-phi out)))
         (unless (memv phase (hash-ref pending name []))
           (hash-put! pending name (cons phase (hash-ref pending name [])))))))
   (module-context-export core))
  ;; The index uses one Markdown link per row followed by the phase list.
  (call-with-input-file "src/gerbil/core/macros.md"
    (lambda (port)
      (let loop ((count 0))
        (let (line (read-line port))
          (cond
           ((eof-object? line)
            (unless (zero? (hash-length pending))
              (error "Missing prelude entries" (hash-keys pending)))
            (displayln "Verified " count " prelude names and their export phases"))
           ((string-prefix? "| [`" line)
            (let* ((name (string->symbol (substring line 4 (string-index line #\` 4))))
                   (phases (hash-get pending name))
                   (listed (map (lambda (n) (string->number (string-trim n)))
                                (string-split (list-ref (string-split line #\|) 2) #\,))))
              (unless phases (error "Unknown or duplicate prelude entry" name))
              (unless (and (= (length listed) (length phases))
                           (andmap (cut memv <> listed) phases))
                (error "Wrong export phases" name phases listed))
              (hash-remove! pending name)
              (loop (+ count 1))))
           (else (loop count))))))))
