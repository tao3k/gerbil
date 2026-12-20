;;; -*- Gerbil -*-
;;; © gerbil contributors
;;; S3 response bodies: bucket names, object keys and error codes read from
;;; typed XML. Internal to the client; not re-exported by :std/net/s3.

(import :std/error
        :std/text/markup/xml/types
        :std/text/markup/xml/reader)
(export s3-response-root
        s3-bucket-names
        s3-object-keys
        s3-response-error-code)

;;; S3 responses use either namespace; the client accepts both.
(def s3-namespace-uri "http://s3.amazonaws.com/doc/2006-03-01/")
(def s3-doc-namespace-uri "http://doc.s3.amazonaws.com/2006-03-01")

;;; The document element of a response body, decoded as UTF-8 unless its XML
;;; declaration names another encoding.
(def (s3-response-root (content : :u8vector))
  => XMLElement
  (let (doc (read-xml content keep-space?: #t))
    doc.root))

(def (s3-name? (name  : XMLName)
               (local : :string))
  => :boolean
  (and (string=? name.local local)
       (or (string=? name.uri s3-namespace-uri)
           (string=? name.uri s3-doc-namespace-uri))))

(def (unqualified-name? (name  : XMLName)
                        (local : :string))
  => :boolean
  (and (string=? name.local local)
       (string-empty? name.uri)))

;;; The first element among nodes and their descendants, in document order,
;;; whose name satisfies (name? name local), or #f.
(def (find-element (nodes :^ (List XML))
                   (name? :  (Fn (XMLName :string) :t))
                   (local :  :string))
  => (Maybe XMLElement)
  (let find ((nodes nodes))
    (match nodes
      ([node . rest]
       (if (XMLElement? node)
         (if (name? (XMLElement-name node) local)
           node
           (or (find (XMLElement-children node))
               (find rest)))
         (find rest)))
      (else #f))))

;;; The text of el's first child, the value the SXML client read with cadr;
;;; an element without text is a malformed response.
(def (element-text (el : XMLElement))
  => :string
  (match el.children
    ([(? XMLText? text) . _]
     (XMLText-data text))
    (else
     (raise-io-error element-text "S3 response element without text"
                     el.name.local))))

;;; Every Bucket in the first Buckets element must have a Name.
(def (s3-bucket-names (root : XMLElement))
  => (List :string)
  (let (buckets (find-element [root] s3-name? "Buckets"))
    (filter-map
     (lambda (node)
       (and (XMLElement? node)
            (s3-name? (XMLElement-name node) "Bucket")
            (cond
             ((find-element (XMLElement-children node) s3-name? "Name") => element-text)
             (else (raise-io-error s3-bucket-names "S3 Bucket without a Name")))))
     (if buckets buckets.children []))))

;;; Stop descending at each Key and restore document order once.
(def (s3-object-keys (root : XMLElement))
  => (List :string)
  (reverse!
   (let collect ((nodes [root]) (keys []))
     (match nodes
       ([node . rest]
        (if (XMLElement? node)
          (if (s3-name? (XMLElement-name node) "Key")
            (collect rest (cons (element-text node) keys))
            (collect rest (collect (XMLElement-children node) keys)))
          (collect rest keys)))
       (else keys)))))

;;; The Code of the response's Error element, or "Unknown" when it has none;
;;; #f without an Error element. Unqualified Error and Code elements come
;;; first, then those in an S3 namespace.
(def (s3-response-error-code (root : XMLElement))
  => (Maybe :string)
  (let (err (or (find-element [root] unqualified-name? "Error")
                (find-element [root] s3-name? "Error")))
    (and err
         (let* ((children (XMLElement-children err))
                (code (or (find-element children unqualified-name? "Code")
                          (find-element children s3-name? "Code"))))
           (if code
             (element-text code)
             "Unknown")))))
