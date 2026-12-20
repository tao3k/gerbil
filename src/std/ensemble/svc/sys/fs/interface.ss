;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Filesystem service configuration and client interface
(import :std/actor/message
        (only-in :std/number/misc uint?)
        :std/serde/interface
        :std/serde/deserialize
        :std/ensemble/svc/proto/data)
(export #t)

(def actor:/sys/fs "/sys/fs/v0")
(def proto:/sys/fs "/sys/fs/v0")

(defrule (fs-limit? x)
  (and (fixnum? x) (fx>= x 0)))
(defrule (fs-ttl? x)
  (and (fixnum? x) (fxpositive? x)))

(defclass FSRootConfig
  ((name      :  :string := "share")
   (directory :? :string := #f)
   (read-only :  :boolean := #f))
  final: #t)

;; A missing directory selects the shared Server directory at initialization.
;; Explicit relative directories are relative to the service's own directory.
(defclass FSConfig
  ((roots         :~ (list-of? FSRootConfig?) :- :list := [(FSRootConfig)])
   (ttl           :~ fs-ttl? :- :fixnum := 300)
   (max-transfers :~ fs-limit? :- :fixnum := 16)
   (max-upload    :~ uint? :- :integer := (expt 2 30))
   (max-entries   :~ fs-limit? :- :fixnum := 10000))
  final: #t)

(defclass FSRoot
  ((name      : :string)
   (read-only : :boolean))
  final: #t)

(defclass FSEntry
  ((name     :  :string)
   (kind     :~ (one-of file directory symlink))
   (size     :~ uint? :- :integer)
   (modified :  :real))
  final: #t)

(defclass FSDownload
  ((entry    : FSEntry)
   (transfer : DataTransfer))
  final: #t)

(defclass FSStatus
  ((roots   :~ (list-of? FSRoot?) :- :list)
   (pending :  :fixnum)
   (active  :  :fixnum))
  final: #t)

(defobject-untaint FSRootConfig FSConfig FSRoot FSEntry FSDownload FSStatus)

(interface FS
  (status)
  => FSStatus
  (roots)
  => :list
  (stat (root : :string) (path : :string))
  => (Maybe FSEntry)
  (list (root : :string) (path : :string := ""))
  => :list
  (get-file (root : :string) (path : :string)
            encoding: (encoding :~ (one-of none zlib) := 'none))
  => FSDownload
  (put-file (root : :string) (path : :string)
            (size :~ uint? :- :integer)
            encoding: (encoding :~ (one-of none zlib) := 'none))
  => DataTransfer
  (touch (root : :string) (path : :string))
  => :void
  (mkdir (root : :string) (path : :string))
  => :void
  (delete (root : :string) (path : :string)
          recursive: (recursive : :boolean := #f))
  => :boolean)
