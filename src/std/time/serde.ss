;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Time and timeout deserialization contracts
(import :std/serde/interface
        :std/serde/deserialize
        ./time
        ./timeout)

(defobject-untaint Time ExactTime InexactTime IOTimeout)
