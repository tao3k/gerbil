;;; Run with gerbil ensemble console inventory.ss.
(import :std/ensemble/server/definition
        (only-in "dev" dev)
        (only-in "site" site))

(displayln "Session " session-did)
(for-each
  (lambda ((server : ServerDefinition))
    (print-console-result (list server.settings.name (inspect server 'services))))
  [dev site])
