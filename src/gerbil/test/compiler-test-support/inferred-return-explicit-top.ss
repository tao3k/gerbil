;;; -*- Gerbil -*-
;;; (C) Gerbil contributors
;;; An explicit generic result must not prove a concrete return contract.
package: test
(import :test/inferred-return-provider)
(export invalid)
(def (invalid) => :fixnum (explicit-top 1))
