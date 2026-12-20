;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Persistent raw module uploads and administrative loading
(import (only-in :std/number/misc uint?)
        :std/serde/interface
        :std/serde/deserialize
        :std/ensemble/svc/proto/data)
(export #t)

(def actor:/sys/loader "/sys/loader/v0")
(def proto:/sys/loader "/sys/loader/v0")

(defrule (loader-limit? x)
  (and (fixnum? x) (fx>= x 0)))
(defrule (loader-ttl? x)
  (and (fixnum? x) (fxpositive? x)))

(defclass LoaderConfig
  ((ttl           :~ loader-ttl? :- :fixnum := 300)
   (max-transfers :~ loader-limit? :- :fixnum := 16)
   (max-upload    :~ uint? :- :integer := (expt 2 30)))
  final: #t)

;; This metadata is also the portable on-disk manifest. Loaded state is obtained
;; separately from the running process, never persisted as a restart promise.
(defclass ModuleUpload
  ((name    :  :string)
   (module  :  :string)
   (loader  :  :string)
   (version :  :string)
   (arch    :  :string)
   (size    :~ uint? :- :integer))
  final: #t)

(defclass LoadedModule
  ((name   :  :string)
   (state  :~ (one-of builtin loaded loading error))
   (path   :? :string := #f)
   (error  :? :string := #f))
  final: #t)

(defclass LoaderStatus
  ((version : :string)
   (arch    : :string)
   (uploads : :fixnum)
   (pending : :fixnum)
   (active  : :fixnum))
  final: #t)

(defobject-untaint LoaderConfig ModuleUpload LoadedModule LoaderStatus)

(interface Loader
  (upload (name : :string) (module : :string) (loader : :string) (version : :string)
          (arch : :string)
          (size :~ uint? :- :integer)
          encoding: (encoding :~ (one-of none zlib) := 'none))
  => DataTransfer
  (list-uploads)
  => :list
  (delete-upload (name : :string))
  => :boolean
  (load-module (name : :string)
               check-version: (check-version? : :boolean := #t))
  => :void
  (reload-module (name : :string)
                 check-version: (check-version? : :boolean := #t))
  => :void
  (list-loaded-modules)
  => :list)
