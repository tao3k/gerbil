;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Borrowed network metadata and application-owned stream facades
(import :std/interface
        :std/io/interface
        :std/net/address/types
        :std/time/timeout
        ./util
        ../network/interface
        (prefix-in ./interface public/))
(export new-network-facade
        new-connection-facade
        new-stream-facade)

;; Return paths retain the narrow interface: a connection cannot reveal Network
;; control or ownership. Metadata snapshots need not preserve wrapper identity.
(defclass network-facade
  ((backend :- Network)
   (this    :- public/Network))
  final: #t transparent: #f)

(defclass connection-facade
  ((backend :- Connection)
   (network :- public/Network))
  final: #t transparent: #f)

(defclass stream-facade
  ((backend    :- Stream)
   (connection :- public/Connection))
  final: #t transparent: #f)

(def (new-network-facade (backend : Network))
  => public/Network
  (using (self (network-facade backend: backend) :- network-facade)
    (set! self.this (public/Network self))
    self.this))

(def (new-connection-facade (backend : Connection)
                            (network : public/Network))
  => public/Connection
  (public/Connection (connection-facade backend: backend network: network)))

(def (new-stream-facade (backend : Stream)
                        (network : public/Network))
  => public/Stream
  (public/Stream
   (stream-facade backend: backend
                  connection: (new-connection-facade (backend.connection) network))))

(def (network-connections (self : network-facade))
  => :list
  (map (lambda ((connection :- Connection))
         (new-connection-facade connection self.this))
       (self.backend.connections)))

(defdelegate (self : network-facade) self.backend network
  (host () :string)
  (peers () :list)
  (streams () :list)
  (listening () :list))

(implement public/Network network-facade
  (host __network-host)
  (peers __network-peers)
  (connections __network-connections)
  (streams __network-streams)
  (listening __network-listening))

(def (connection-network (self : connection-facade))
  => public/Network
  self.network)

(defdelegate (self : connection-facade) self.backend connection
  (address () Address)
  (peer () :string)
  (peer-address () Address)
  (direction () :fixnum)
  (expire () :integer))

(implement public/Connection connection-facade
  (network __connection-network)
  (address __connection-address)
  (peer __connection-peer)
  (peer-address __connection-peer-address)
  (direction __connection-direction)
  (expire __connection-expire))

(def (stream-connection (self : stream-facade))
  => public/Connection
  self.connection)

(defdelegate (self : stream-facade) self.backend stream
  (id () :integer)
  (direction () :fixnum)
  (protocol () :string)
  (expire () :integer)
  (reader () Reader)
  (writer () Writer)
  (close () :void)
  (set-input-timeout! ((timeout : IOTimeout)) :void)
  (set-output-timeout! ((timeout : IOTimeout)) :void))

(implement
 (Closer
  (stream-facade
   (close __stream-close)))
 (NetworkTimeout
  (stream-facade
   (set-input-timeout! __stream-set-input-timeout!)
   (set-output-timeout! __stream-set-output-timeout!)))
 (public/Stream
  (stream-facade
   (connection __stream-connection)
   (id __stream-id)
   (direction __stream-direction)
   (protocol __stream-protocol)
   (expire __stream-expire)
   (reader __stream-reader)
   (writer __stream-writer))))
