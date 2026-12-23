;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Public address book API
(import :std/error
        :std/interface
        (only-in :std/io/interface Closer)
        ./interface
        ./codec
        ./db)
(export (import: ./interface)
        new-address-book
        new-client-address-book
        RegistrationConflict
        RegistrationConflict?
        CorruptAddressBook
        CorruptAddressBook?
        normalize-address-book-limits
        normalize-host-did
        normalize-host-registration
        encode-host-address
        decode-host-address
        host-registration-encoded-size
        host-registration-semantic=?)

;; A named console can consult its operator's contacts. Personal matches take
;; precedence on each lookup. Every write goes to the personal book; the profile book
;; is opened read-only, and its owner maintains it.
(defstruct client-address-book
  ((personal : AddressBook)
   (profile  : AddressBook)))

(def (new-client-address-book (path : :string) (profile :? :string)
                              (limits : AddressBookLimits) (interval : :real))
  => AddressBook
  (using (personal (new-address-book path limits cleanup-interval: interval) : AddressBook)
    (if profile
      (with-catch (lambda (e) (personal.close) (raise e))
        (lambda ()
          (unless (file-exists? profile)
            (raise-bad-argument new-client-address-book "existing profile address book" profile))
          (AddressBook
           (make-client-address-book personal (new-address-book profile limits read-only: #t)))))
      personal)))

(implement Closer client-address-book
  (close
   (lambda (self)
     (unwind-protect! (self.personal.close) (self.profile.close)))))

(implement AddressBook client-address-book
  (limits
   (lambda (self) (self.personal.limits)))
  (host-addresses
   (lambda (self did)
     (let (records (self.personal.host-addresses did))
       (if (null? records) (self.profile.host-addresses did) records))))
  (name-hosts
   (lambda (self name limit: limit dynamic-only: dynamic? effective: effective?)
     (let (records (self.personal.name-hosts name limit: limit dynamic-only: dynamic? effective: effective?))
       (if (and (null? records) (not dynamic?))
         (self.profile.name-hosts name limit: limit effective: effective?)
         records))))
  (update-host-registration!
   (lambda (self record) (self.personal.update-host-registration! record)))
  (set-static-host-registration!
   (lambda (self did record) (self.personal.set-static-host-registration! did record))))
