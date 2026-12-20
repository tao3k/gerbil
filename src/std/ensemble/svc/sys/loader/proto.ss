;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Loader actor requests
(import (only-in :std/number/misc uint?)
        :std/serde/interface
        :std/serde/deserialize)
(export #t)

(defclass !Upload
  ((name     :  :string)
   (module   :  :string)
   (loader   :  :string)
   (version  :  :string)
   (arch     :  :string)
   (size     :~ uint? :- :integer)
   (encoding :~ (one-of none zlib)))
  final: #t)
(defclass !ListUploads () final: #t)
(defclass !DeleteUpload
  ((name : :string))
  final: #t)
(defclass !LoadModule
  ((name           : :string)
   (check-version? : :boolean := #t))
  final: #t)
(defclass !ListLoadedModules () final: #t)
(defclass !EnsureUploads
  ((names :~ (list-of? string?) :- :list))
  final: #t)
(defclass !ReloadModule
  ((name           : :string)
   (check-version? : :boolean := #t))
  final: #t)

(defobject-untaint !Upload !ListUploads !DeleteUpload !LoadModule !ReloadModule !ListLoadedModules !EnsureUploads)
