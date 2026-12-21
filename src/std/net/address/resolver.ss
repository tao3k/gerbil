;;; -*- Gerbil -*-
;;; © vyzo
;;; address resolution
(import :std/interface
        :std/error
        :std/list/random
        :std/string/stringer
        ./types
        ./stringer)
(export #t)

(deferror-class (ResolverError IOError) ())

(defraise/context (raise-resolver-error where message irritants ...)
  (ResolverError message irritants: [irritants ...]))

(interface EndpointAddressResolver
  (resolve) =>  EndpointAddress)

(interface HostAddressResolver
  (resolve) =>  :string)

(defcall-interface-method EndpointAddressResolver resolve
  (resolve->endpoint addr)
  :- EndpointAddress)

(defcall-interface-method HostAddressResolver resolve
  (resolve->host addr)
  :- :string)

(implement EndpointAddressResolver
  (InetAddress
   (resolve identity))
  (UnixAddress
   (resolve identity))
  (DNSAddress
   (resolve
    (lambda (self)
      (when (null? self.resolved)
        (let* ((ips (lookup-host self.host))
               (resolved
                (map (lambda (ip)
                       (InetAddress (u8vector->ip-address ip) self.port))
                     ips)))
          (when (null? resolved)
            (raise-resolver-error DNSAddress::resolve "no inet addresses" host: self.host))
          (set! self.resolved resolved)))
      (list-random-ref self.resolved)))))

(implement HostAddressResolver
  (InetAddress
   (resolve
    (lambda (self)
      ;; TODO maybe getnameinfo but ip address tls certs are a thing
      (to-string self.net))))
  (DNSAddress
   (resolve
    (lambda (self) self.host))))

;; => the addresses as u8vectors
(cond-expand
  (,(compilation-target? C)
   (def (lookup-host host)
     (try
       (host-info-addresses (host-info host))
       (catch (os-exception? e)
         (raise-resolver-error DNSAddress::resolve "Host lookup failed"
           (os-exception-arguments e) host: host)))))
  (,(compilation-target? js)
   (import (only-in :std/os/socket socket-lookup-host))

   (def (lookup-host host)
     (let (result (if (string? host)
                    (socket-lookup-host host)
                    (host-info host)))  ; raises the type error
       (if (string? result)
         (raise-resolver-error DNSAddress::resolve
           (string-append "Host lookup failed: " result)
           [host] host: host)
         result)))))

(def (u8vector->ip-address (ip : :u8vector))
  => IPAddress
  (case (u8vector-length ip)
    ((4)  (IP4Address ip))
    ((16) (IP6Address ip))
    (else
     (raise-bad-argument u8vector->ip-address "bad address length" ip))))
