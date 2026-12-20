;;; -*- Gerbil -*-
package: test
(import (only-in :test/parametric-provider verified-entry))
(export direct)

(def (direct x) (verified-entry x))
