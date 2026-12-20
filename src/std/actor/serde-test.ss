;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; tests for std/actor/serde

(import :std/test
        :std/error
        :std/io
        (only-in :std/serde/marshal
                 marshal)
        ./message
        ./proto
        ./serde)
(export serde-test)

(def serde-test
  (test-suite "test :std/actor/serde"
    (test-case "error codes and protocols survive both envelope decoders"
      (for-each
       (lambda (decode)
         (for-each
          (lambda (fields)
            (def code (car fields))
            (def protocol (cadr fields))
            (def envelope
              (Envelope source: (Handle "origin" "client")
                        dest: (Handle "destination" "worker")
                        message: (!Error "failure" code protocol) protocol: "/reply"))
            (def reply (Envelope-message (decode (marshal-envelope envelope))))
            (check (!Error? reply) => #t)
            (check (!Error-message reply) => "failure")
            (check (!Error-code reply) => code)
            (check (!Error-protocol reply) => protocol)
            (slot-set! (Envelope-message envelope) 'protocol 42)
            (check-exception (decode (marshal-envelope envelope)) ContractViolation?)
            (slot-set! (Envelope-message envelope) 'protocol protocol)
            (slot-set! (Envelope-message envelope) 'code "invalid")
            (check-exception (decode (marshal-envelope envelope)) ContractViolation?))
          [[#f #f] [0 "/test/a"] [7 "/test/b"]]))
       (list unmarshal-envelope
             (lambda (bytes) (deserialize-envelope (open-buffered-reader bytes))))))

    (test-case "envelope sources require both Peer and Source"
      (def group (ActorGroup "workers"))
      (check (Peer? group) => #t)
      (check (Source? group) => #f)
      (for-each
       (lambda (source)
         (check (Peer? source) => #t)
         (check (Source? source) => #t)
         (check (Envelope-source
                 (Envelope source: source dest: group message: 'request protocol: "/test"))
                => source))
       [(LocalActor (current-thread)) (Handle "origin" "client")])
      (for-each
       (lambda (source)
         (check-exception
          (Envelope source: source dest: group message: 'request protocol: "/test")
          ContractViolation?))
       [group (Peer) (Source)]))

    (test-case "envelope with default continuation, expiration and auth"
      (def envelope
        (unmarshal-envelope
         (marshal-envelope
          (Envelope source: (Handle "origin" "client")
                    dest: (ActorGroup "workers")
                    message: 'request protocol: "/test/request"))))
      (check (Handle-host (Envelope-source envelope)) => "origin")
      (check (Handle-actor (Envelope-source envelope)) => "client")
      (check (ActorGroup-name (Envelope-dest envelope)) => "workers")
      (check (Envelope-message envelope) => 'request)
      (check (Envelope-protocol envelope) => "/test/request")
      (check (Envelope-continue envelope) => #f)
      (check (Envelope-expire envelope) => #f)
      (check (Envelope-auth envelope) => #f))

    (test-case "request and reply protocols and opaque authorization hints"
      (for-each
        (lambda (decode)
          (for-each
            (lambda (grant)
              (def request
                (decode
                 (marshal-envelope
                  (Envelope source: (Handle "origin" "client")
                            dest: (ActorGroup "workers")
                            message: '(request 42) protocol: "/test/request"
                            expire: 2000000000
                            continue: (Continue protocol: "/test/reply" auth: grant)
                            auth: (Auth auth: '(opaque request-token)
                                        nonce: #u8(1 2))))))
              (def continuation (Envelope-continue request))
              (def auth (Envelope-auth request))
              (def reply
                (decode
                 (marshal-envelope
                  (Envelope source: (Handle "worker-host" "worker")
                            dest: (Envelope-source request)
                            message: '(reply 42) protocol: (Continue-protocol continuation)
                            expire: (Envelope-expire request)
                            continue: (Continue protocol: "/test/final" auth: grant)
                            auth: (Auth auth: (Continue-auth continuation))))))
              (def reply-auth (Envelope-auth reply))
              (check (Handle-host (Envelope-source request)) => "origin")
              (check (Handle-actor (Envelope-source request)) => "client")
              (check (ActorGroup-name (Envelope-dest request)) => "workers")
              (check (Envelope-message request) => '(request 42))
              (check (Envelope-protocol request) => "/test/request")
              (check (Envelope-expire request) => 2000000000)
              (check (Continue-protocol continuation) => "/test/reply")
              (check (Continue-auth continuation) => grant)
              (check (Auth-auth auth) => '(opaque request-token))
              (check (Auth-nonce auth) => #u8(1 2))
              (check (Handle-host (Envelope-source reply)) => "worker-host")
              (check (Handle-actor (Envelope-source reply)) => "worker")
              (check (Handle-host (Envelope-dest reply)) => "origin")
              (check (Handle-actor (Envelope-dest reply)) => "client")
              (check (Envelope-message reply) => '(reply 42))
              (check (Envelope-protocol reply) => "/test/reply")
              (check (Envelope-expire reply) => 2000000000)
              (check (Continue-protocol (Envelope-continue reply)) => "/test/final")
              (check (Continue-auth (Envelope-continue reply)) => grant)
              (check (Auth-auth reply-auth) => grant)
              (check (Auth-nonce reply-auth) => #f))
            '(#f (opaque reply-anchor))))
        (list unmarshal-envelope
              (lambda (bytes)
                (deserialize-envelope (open-buffered-reader bytes))))))

    (test-case "both decoders reject malformed envelope fields and non-envelope roots"
      (for-each
        (lambda (decode)
          ;; Deliberately bypass construction contracts in this fixture to produce
          ;; invalid serialized fields. Decoding must enforce the current schema.
          (for-each
            (lambda (field)
              (def continuation (Continue protocol: "/reply"))
              (def auth (Auth))
              (def envelope
                (Envelope source: (Handle "a" "x") dest: (Handle "b" "y")
                          message: 'request protocol: "/request"
                          continue: continuation auth: auth))
              (case field
                ((source) (slot-set! envelope 'source (ActorGroup "workers")))
                ((protocol) (slot-set! continuation 'protocol 42))
                ((expire) (slot-set! envelope 'expire "not an expiration"))
                ((nonce) (slot-set! auth field "not bytes")))
              (check-exception (decode (marshal-envelope envelope)) ContractViolation?))
            '(source protocol expire nonce))
          (check-exception (decode (marshal 'not-an-envelope)) ContractViolation?))
        (list unmarshal-envelope
              (lambda (bytes) (deserialize-envelope (open-buffered-reader bytes))))))

    (test-case "reply protocol contract and default auth"
      (check (Continue-auth (Continue protocol: "/test/reply")) => #f)
      (check (Auth-auth (Auth)) => #f)
      (check-exception (Continue protocol: 42) ContractViolation?))))
