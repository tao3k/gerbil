;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Network endpoints advertised within a named routing scope
(import :std/error
        :std/interface
        (only-in :std/list/list delete-duplicates/hash)
        :std/net/address
        (only-in :std/net/address/parser domain-table dns-host-rx)
        :std/serde/interface
        :std/serde/deserialize
        :std/string/stringer
        (only-in :std/text/pregexp pregexp-match))
(export (struct-out ScopedAddress)
        scope-name?
        scope-chain
        resolve-announcement-ports)

;; A DNS-style administrative name. Membership is configured locally.
(def (scope-name? (name : :t))
  => :boolean
  (and (string? name) (pregexp-match dns-host-rx name) #t))

;; Return eligible dial scopes from the leaf through the administrative root.
(def (scope-chain (leaf :~ scope-name? :- :string)
                  (root :~ scope-name? :- :string))
  => :list
  (let (root (string-downcase root))
    (let loop ((scope (string-downcase leaf)))
      (cond
       ((string=? scope root) [scope])
       ((string-index scope #\.)
        => (lambda (dot)
             (cons scope (loop (substring scope (fx1+ dot) (string-length scope))))))
       (else
        (raise-bad-argument scope-chain "root must be the leaf or a whole-label ancestor" leaf root))))))

(defrule (scoped-endpoint? addr)
  (or (InetAddress? addr) (DNSAddress? addr) (UnixAddress? addr)))

(defstruct (ScopedAddress Address)
  ((scope   :~ scope-name?      :- :string)
   (address :~ scoped-endpoint? :- Address))
  transparent: #t
  acyclic: #t
  constructor: :init!
  final: #t)

(defmethod {:init! ScopedAddress}
  (lambda (self (scope   :~ scope-name?      :- :string)
                (address :~ scoped-endpoint? :- Address))
    (set! self.domain 'scope)
    (set! self.scope (string-downcase scope))
    (set! self.address address)))

(defobject-untaint ScopedAddress)

;; Fill port-zero endpoints after binding, when the TCP listener port is known.
(def (resolve-announcement-ports (addresses : :list)
                                 (listening : :list))
  => :list
  (def (needs-port? address)
    (match address
      ((ScopedAddress _ _ inner) (needs-port? inner))
      ((InetAddress _ _ 0) #t)
      ((DNSAddress _ _ 0 _) #t)
      (else #f)))
  (if (ormap needs-port? addresses)
    (let (ports (delete-duplicates/hash
                 (filter-map (lambda (address) (match address ((InetAddress _ _ port) port) (else #f)))
                             listening)))
      (match ports
        ([port]
         (def (resolve address)
           (match address
             ((InetAddress _ ip 0) (InetAddress ip port))
             ((DNSAddress _ host 0 _) (DNSAddress host port))
             ((ScopedAddress _ scope inner)
              (if (needs-port? inner) (ScopedAddress scope (resolve inner)) address))
             (else address)))
         (map resolve addresses))
        (else
         (raise-bad-argument resolve-announcement-ports "port zero requires one distinct bound TCP port" ports))))
    addresses))

(implement Stringer ScopedAddress
  (to-string
   (lambda (self)
     (string-append self.scope "!" (address->string self.address)))))

;; Split once so a Unix socket path can contain literal exclamation marks.
(def (string->scoped-address (body : :string))
  => ScopedAddress
  (let (split (string-index body #\!))
    (unless split
      (raise-bad-argument string->scoped-address "missing scope separator" body))
    (let (endpoint (substring body (fx1+ split) (string-length body)))
      (when (string-prefix? "scope:" endpoint)
        (raise-bad-argument string->scoped-address "nested scope" body))
      (ScopedAddress (substring body 0 split) (string->address endpoint)))))

(hash-put! domain-table "scope" __string->scoped-address)
