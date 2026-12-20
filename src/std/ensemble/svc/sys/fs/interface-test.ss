;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Readable FS configuration and slot contracts
(import :std/test
        :std/error
        :std/interface
        :std/format
        ./interface)
(export interface-test)

(def interface-test
  (test-suite "FS configuration"
    (test-case "configuration round trips retain roots and independent limits"
      (using (config (read-object-from-string
                      (format "%s"
                        (FSConfig roots: [(FSRootConfig)
                                          (FSRootConfig name: "archive" directory: "/srv/archive" read-only: #t)]
                                  ttl: 60 max-transfers: 0 max-upload: 0 max-entries: 0))) : FSConfig)
        (check config.ttl => 60)
        (check config.max-transfers => 0)
        (check config.max-upload => 0)
        (check config.max-entries => 0)
        (using ((shared (car config.roots) : FSRootConfig)
                (archive (cadr config.roots) : FSRootConfig))
          (check shared.name => "share")
          (check shared.directory => #f)
          (check archive.directory => "/srv/archive")
          (check archive.read-only => #t)))
      (check-exception (FSConfig ttl: 0) ContractViolation?)
      (check-exception (FSConfig ttl: .5) ContractViolation?)
      (check-exception (FSConfig max-upload: -1) ContractViolation?)
      (check-exception (FSConfig max-transfers: -1) ContractViolation?)
      (check-exception (FSConfig max-entries: .5) ContractViolation?))))
