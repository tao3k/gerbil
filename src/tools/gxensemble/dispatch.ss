;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/cli/getopt
        :std/dynamic
        ../env
        ./options)
(export run-ensemble
        dispatch-command)

(def (run-ensemble args)
  (call-with-ensemble-options dispatch-command args))

(def (dispatch-command command options)
  ;; Resolve the tool binding before a command's -G or local project adds
  ;; directories to the load path. Only the selected leaf (or subtree) gets here.
  (def (load-entry group name)
    (let* ((module (string-append "gerbil/tools/gxensemble/" (symbol->string group)))
           (entry (dynamic-ref module name)))
      (setup-local-env! options)
      entry))

  (defrule (leaf group name)
    (lambda (opt) ((load-entry 'group 'name) opt)))

  (defrule (command-group group (key => name) ...)
    (let ()
      (defgetopt-dispatch table (key => (leaf group name)) ...)
      table))

  (defgetopt-dispatch commands
    (identity => (command-group identity (new => identity-new) (show => identity-show)))
    (alias => (command-group alias
                (set => alias-set) (lookup => alias-lookup) (list => alias-list) (remove => alias-remove)))
    (addr => (command-group addr (set => addr-set) (lookup => addr-lookup)))
    (cap => (command-group cap (grant => cap-grant) (require => cap-require) (provide => cap-provide)))
    (keystore => (command-group agent
                   (new => keystore-new) (list => keystore-list)
                   (attach => keystore-attach) (export => keystore-export)))
    (agent => (leaf agent foreground-agent))
    (client (inspect => (leaf console client-inspect)) (lookup => (leaf console client-lookup))
            (repl => (leaf console client-repl)) (shell => (leaf console client-shell)))
    (console => (leaf console run-console)))
  (match command
    (['server action]
     ((load-entry 'server 'dispatch-server) action options))
    (['client service operation]
     (getopt-dispatch (load-entry 'remote (make-symbol service "-handlers")) operation options))
    (else (getopt-dispatch commands command options))))
