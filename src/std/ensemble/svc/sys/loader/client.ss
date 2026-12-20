;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Borrowed Loader actor facade
(import :std/actor
        (only-in :std/ensemble/client/interface service-request)
        :std/interface
        :std/ensemble/svc/proto/data
        ./interface
        ./proto)
(export new-loader-client)

(defclass loader-client
  ((peer    : Peer)
   (timeout : :real))
  final: #t)

(def (new-loader-client (peer : Peer)
                        timeout: (timeout : :real := default-reply-timeout))
  => Loader
  (Loader (loader-client peer: peer timeout: timeout)))

(defcall-actor (call-loader (self    : loader-client)
                           (request : :t))
  (service-request self.peer request proto:/sys/loader timeout: self.timeout)
  error: "loader request failed")

(implement Loader loader-client
  (upload
   (lambda (self name module loader version arch size encoding: encoding)
     (: (call-loader self (!Upload name: name module: module loader: loader version: version
                                   arch: arch size: size encoding: encoding))
        DataTransfer)))
  (list-uploads
   (lambda (self)
     (: (call-loader self (!ListUploads))
        :list)))
  (delete-upload
   (lambda (self name)
     (: (call-loader self (!DeleteUpload name: name))
        :boolean)))
  (load-module
   (lambda (self name check-version: check-version?)
     (: (call-loader self (!LoadModule name: name check-version?: check-version?))
        :void)))
  (list-loaded-modules
   (lambda (self)
     (: (call-loader self (!ListLoadedModules))
        :list)))
  (reload-module
   (lambda (self name check-version: check-version?)
     (: (call-loader self (!ReloadModule name: name check-version?: check-version?))
        :void))))
