;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/iter
        :std/net/address
        :std/ensemble/address
        :std/ensemble/client/util
        (only-in :std/ensemble/host/interface Resolver Resolver-add-host!
                 Resolver-lookup-addresses Resolver-lookup-hosts)
        ./common)
(export addr-set addr-lookup display-contact)

(def (with-profile-address-book opt proc)
  (let-values (((profile directory) (existing-profile opt)))
    (using (profile : ClientConfig)
      (when (equal? profile.host-config.address-book-path ":memory:")
        (raise-context-error gxensemble "profile has no persistent address book" profile.name))
      (call-with-client-address-book directory proc))))

(def (addr-set opt)
  (let (addresses (map string->address (cons (hash-ref opt 'address) (hash-ref opt 'more-addresses))))
    (with-profile-address-book opt
      (lambda ((resolver : Resolver))
        (resolver.add-host! (hash-ref opt 'did) addresses aliases: (hash-ref opt 'aliases))))))

(def (display-contact (did : :string) (addresses : :list))
  => :void
  (displayln did)
  (for (address addresses : Address)
    (displayln "  " (address->string address))))

(def (addr-lookup opt)
  (with-profile-address-book opt
    (lambda ((resolver : Resolver))
      (for (did (resolver.lookup-hosts (hash-ref opt 'alias)))
        (display-contact did (resolver.lookup-addresses did))))))
