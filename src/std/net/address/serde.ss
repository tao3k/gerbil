;;; -*- Gerbil -*-
;;; © vyzo
;;; network address untaint
(import :std/error
        :std/string/utf8
        :std/serde/interface
        :std/serde/deserialize
        ./types
        ./parser)

(defmethod {untaint! NullAddress}
  (lambda (self seen)
    (using (self :- NullAddress)
      (unless (eq? self.domain 'NULL)
        (raise-bad-argument untaint! "invalid NullAddress domain" self.domain)))
    #!void)
  interface: ObjectDeserializer)

(defmethod {untaint! IP4Address}
  (lambda (self seen)
    (using (self :- IP4Address)
      (unless (eq? self.domain 'ip4)
        (raise-bad-argument untaint! "invalid IP4Address domain" self.domain))
      (unless (ip4-u8vector? self.bytes)
        (raise-bad-argument untaint! "invalid IP4Address bytes" self.bytes)))
    #!void)
  interface: ObjectDeserializer)

(defmethod {untaint! IP6Address}
  (lambda (self seen)
    (using (self :- IP6Address)
      (unless (eq? self.domain 'ip6)
        (raise-bad-argument untaint! "invalid IP6Address domain" self.domain))
      (unless (ip6-u8vector? self.bytes)
        (raise-bad-argument untaint! "invalid IP6Address bytes" self.bytes)))
    #!void)
  interface: ObjectDeserializer)

(defmethod {untaint! InetAddress}
  (lambda (self seen)
    (using (self :- InetAddress)
      (unless (or (IP4Address? self.net) (IP6Address? self.net))
        (raise-bad-argument untaint! "invalid InetAddress net" self.net))
      (untaint! self.net seen)
      (let ((expected-domain (if (IP4Address? self.net) 'inet4 'inet6)))
        (unless (eq? self.domain expected-domain)
          (raise-bad-argument untaint! "invalid InetAddress domain" self.domain)))
      (unless (inet-port? self.port)
        (raise-bad-argument untaint! "invalid InetAddress port" self.port)))
    #!void)
  interface: ObjectDeserializer)

(defmethod {untaint! UnixAddress}
  (lambda (self seen)
    (using (self :- UnixAddress)
      (unless (eq? self.domain 'unix)
        (raise-bad-argument untaint! "invalid UnixAddress domain" self.domain))
      (unless (unix-path? self.path)
        (raise-bad-argument untaint! "invalid UnixAddress path" self.path)))
    #!void)
  interface: ObjectDeserializer)

(defmethod {untaint! DNSAddress}
  (lambda (self seen)
    (using (self :- DNSAddress)
      (unless (eq? self.domain 'dns)
        (raise-bad-argument untaint! "invalid DNSAddress domain" self.domain))
      (unless (and (string? self.host) (dns-host-string? self.host))
        (raise-bad-argument untaint! "invalid DNSAddress host" self.host))
      (unless (inet-port? self.port)
        (raise-bad-argument untaint! "invalid DNSAddress port" self.port))
      ;; Never trust serialized DNS resolution cache entries from untrusted input.
      (set! self.resolved []))
    #!void)
  interface: ObjectDeserializer)
