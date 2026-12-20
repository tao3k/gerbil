;;; -*- Gerbil -*-
;;; © Gerbil contributors
(import :std/error
        :std/misc/ports
        (only-in :std/ensemble/client/util call-with-client-address-book)
        (only-in :std/ensemble/host/interface Resolver Resolver-lookup-hosts)
        :std/ensemble/agent
        :std/ensemble/ucan/did
        :std/ensemble/ucan/util
        (only-in ./agent with-agent)
        (only-in ./alias profile-alias-did)
        ./common)
(export cap-grant cap-require cap-provide grant-recipient grant-subject)

(def (grant-subject opt)
  (let (name (or (hash-get opt 'subject)
                 (raise-bad-argument cap-grant "supply --for SERVER or --for '*'")))
    (cond
     ((equal? name "*") #f)
     ((string-prefix? "did:" name) (normalize-did name))
     (else
      (let-values (((_ directory) (existing-profile opt)))
        (call-with-client-address-book directory
          (lambda ((resolver : Resolver))
            (let* ((local (profile-alias-did directory name))
                   (servers (resolver.lookup-hosts name limit: 2))
                   (matches (if (and local (not (member local servers))) (cons local servers) servers)))
              (match matches
                ([did] did)
                ([] (raise-bad-argument cap-grant "unknown server alias" name))
                (else (raise-bad-argument cap-grant "ambiguous server alias" name)))))))))))

(def (grant-recipient opt)
  (let (name (hash-ref opt 'recipient))
    (if (string-prefix? "did:" name)
      (normalize-did name)
      (let-values (((_ directory) (existing-profile opt)))
        (or (profile-alias-did directory name)
            (raise-bad-argument cap-grant "unknown recipient alias" name))))))

(def (cap-grant opt)
  (let ((did (grant-recipient opt))
        (subject (grant-subject opt))
        (protocols (cons (hash-ref opt 'protocol) (hash-ref opt 'more-protocols))))
    (with-agent opt
      (lambda (socket)
        (with-grant-duration (hash-ref opt 'duration)
          (for-each (lambda (token) (displayln (token->base64 token)))
                    (agent-authorize socket did protocols peer: subject)))))))

(def (cap-import opt kind)
  (let (encoded (cond ((hash-get opt 'file) => (cut call-with-input-file <> read-all-as-lines))
                      (else (read-all-as-lines (current-input-port)))))
    (with-agent opt (cut agent-import-grants! <> encoded kind))))

(def (cap-require opt) (cap-import opt 'require))
(def (cap-provide opt) (cap-import opt 'provide))
