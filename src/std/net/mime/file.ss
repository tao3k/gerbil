;;; -*- Gerbil -*-
;;; © vyzo
;;; mime file types
(import ./types)
(export mime-file-type)

(def (mime-file-type (path : :string))
  => :string
  (or (path-extension->mime-type-name path)
      "application/octet-stream"))
