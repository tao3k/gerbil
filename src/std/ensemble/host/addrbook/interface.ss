;;; -*- Gerbil -*-
;;; © vyzo
;;; ensemble address book interface
(import :std/io/interface/base
        :std/serde/interface
        :std/serde/deserialize
        :std/net/address/types)
(export #t)

;; Whole host registration snapshot. Construction establishes field types only;
;; storage and wire callers must use the codec module's normalization procedures.
(defclass HostRegistration
  ((host      :  :string)
   (addresses :~ (list-of? Address?) :- :list)
   (aliases   :~ (list-of? string?)  :- :list := [])
   (issued-at :? :integer    := #f)
   (expire    :? :integer    := #f))
  final: #t)

(defrule (positive-capacity? value)
  (and (fixnum? value) (fx> value 0)))

(defrule (nonnegative-sint64? value)
  (and (exact-integer? value)
       (<= 0 value #x7fffffffffffffff)))

(defrule (positive-sint64? value)
  (and (nonnegative-sint64? value)
       (not (zero? value))))

;; Address-book policy and resource limits. Instances are immutable by convention
;; once passed to an address book; normalization returns an independent snapshot.
(defclass AddressBookLimits
  ((maximum-lifetime           :~ positive-sint64?     :- :integer := 3600)
   (allowed-future-skew        :~ nonnegative-sint64?  :- :integer := 60)
   (maximum-addresses          :~ positive-capacity?   :- :fixnum  := 16)
   (maximum-aliases            :~ positive-capacity?   :- :fixnum  := 64)
   (maximum-alias-bytes        :~ positive-capacity?   :- :fixnum  := 256)
   (maximum-dns-name-bytes     :~ positive-capacity?   :- :fixnum  := 1024)
   (maximum-did-bytes          :~ positive-capacity?   :- :fixnum  := 1024)
   (maximum-registration-bytes :~ positive-capacity?   :- :fixnum  := 32768)
   (default-name-limit         :~ positive-capacity?   :- :fixnum  := 64)
   (maximum-name-limit         :~ positive-capacity?   :- :fixnum  := 128))
  final: #t)

(defobject-untaint AddressBookLimits)

;; Passive host-registration storage. Implementations own their storage and cleanup
;; work. Inherited close is idempotent; live operations after close raise Closed.
(interface (AddressBook Closer)
  ;; Return live registrations for host, dynamic first and static second.
  (host-addresses (host : :string))
  => :list

  ;; Return live registrations matching alias after category filtering. Effective
  ;; mode shadows static records with any live dynamic record for the same DID,
  ;; before alias matching and LIMIT; it never changes stored configuration.
  (name-hosts (alias         :  :string)
              limit:        (limit         :? :fixnum                         := #f)
              dynamic-only: (dynamic-only? :  :boolean                      := #f)
              effective:    (effective?    :  :boolean                      := #f))
  => :list

  ;; Validate and atomically retain or reject a complete dynamic snapshot.
  (update-host-registration! (registration : HostRegistration))
  => HostRegistration

  ;; Replace static state only. #f or an empty static address set clears it.
  (set-static-host-registration! (host         :  :string)
                                 (registration :? HostRegistration))
  => :void

  ;; Return the immutable-by-convention effective policy snapshot.
  (limits)
  => AddressBookLimits)
