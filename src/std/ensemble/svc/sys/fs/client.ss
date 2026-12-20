;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Borrowed filesystem actor facade
(import :std/actor
        (only-in :std/ensemble/client/interface service-request)
        :std/interface
        :std/ensemble/svc/proto/data
        ./interface
        ./proto)
(export new-fs-client)

(defclass fs-client
  ((peer    : Peer)
   (timeout : :real))
  final: #t)

(def (new-fs-client (peer : Peer)
                    timeout: (timeout : :real := default-reply-timeout))
  => FS
  (FS (fs-client peer: peer timeout: timeout)))

(defcall-actor (call-fs (self     : fs-client)
                       (request  : :t)
                       (protocol : :string := proto:/sys/fs))
  (service-request self.peer request protocol timeout: self.timeout)
  error: "filesystem request failed")

(implement FS fs-client
  (status (lambda (self) (: (call-fs self (!Status) proto:/actor/control) FSStatus)))
  (roots (lambda (self) (: (call-fs self (!Roots)) :list)))
  (stat (lambda (self root path)
          (using (result (call-fs self (!Stat root: root path: path)) :? FSEntry) result)))
  (list (lambda (self root path)
          (: (call-fs self (!List root: root path: path)) :list)))
  (get-file (lambda (self root path encoding: encoding)
              (: (call-fs self (!GetFile root: root path: path encoding: encoding)) FSDownload)))
  (put-file (lambda (self root path size encoding: encoding)
              (: (call-fs self (!PutFile root: root path: path size: size encoding: encoding)) DataTransfer)))
  (touch
   (lambda (self root path)
     (: (call-fs self (!Touch root: root path: path)) :void)))
  (mkdir (lambda (self root path)
           (: (call-fs self (!Mkdir root: root path: path)) :void)))
  (delete (lambda (self root path recursive: recursive)
            (: (call-fs self (!Delete root: root path: path recursive: recursive)) :boolean))))
