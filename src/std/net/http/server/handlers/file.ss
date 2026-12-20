;;; -*- Gerbil -*-
;;; © vyzo
;;; file handlers
(import :std/error
        :std/interface
        :std/io
        :std/io/bio/cache
        :std/net/mime/file
        ../interface
        ../status
        ./empty)
(export new-file-handler
        new-caching-file-handler)

(def cache-threshold 32768)

(defstruct file-handler
  ((path    :- :string)
   (headers :- (AList :string :string))))

(defstruct (caching-file-handler file-handler)
  ((cache :- (Maybe :u8vector))
   (ts    :- :flonum)))

(def (new-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-file-handler path (file-headers path))))

(def (new-caching-file-handler (path : :string))
  => RequestHandler
  (RequestHandler
   (make-caching-file-handler path (file-headers path) #f 0.0)))

(def (file-headers (path : :string))
  => (AList :string :string)
  [(cons "Content-Type" (mime-file-type path))])

(def (file-info-if-present (path : :string))
  (try
   (file-info path)
   (catch (no-such-file-or-directory-exception? _) #f)
   (catch (permission-denied-exception? _) #f)
   (catch (os-exception? _) #f)))

;; TODO handle ranges
(implement RequestHandler
  (file-handler
   (handle-request!
    (lambda (self req res)
      (let (info (file-info-if-present self.path))
        (cond
         ((not info)
          (using (handler Not-Found-handler : RequestHandler)
            (handler.handle-request! req res)))
         ((not (eq? (file-info-type info) 'regular))
          (using (handler Forbidden-handler : RequestHandler)
            (handler.handle-request! req res)))
         ((> (file-info-size info) cache-threshold)
          (using ((reader (open-file-reader self.path)
                          : Reader)
                  (writer (res.begin! OK self.headers)
                          : Writer))
            (let (buffer (buffer-cache.get default-buffer-size))
              (unwind-protect!
                (io-copy! reader writer buffer)
                (buffer-cache.put! buffer)
                (reader.close)
                (writer.close)))))
         (else
          (let (content (read-file-u8vector self.path))
            (res.write! OK self.headers content))))))))
  (caching-file-handler
   (handle-request!
    (lambda (self req res)
      (let (info (file-info-if-present self.path))
        (cond
         ((not info)
          (using (handler Not-Found-handler : RequestHandler)
            (handler.handle-request! req res)))
         ((not (eq? (file-info-type info) 'regular))
          (using (handler Forbidden-handler : RequestHandler)
            (handler.handle-request! req res)))
         ((> (file-info-size info) cache-threshold)
          ;; don't cache
          (when self.cache
            (set! self.cache #f))
          (using ((reader (open-file-reader self.path)
                          : Reader)
                  (writer (res.begin! OK self.headers)
                          : Writer))
            (let (buffer (buffer-cache.get default-buffer-size))
              (unwind-protect!
                (io-copy! reader writer buffer)
                (buffer-cache.put! buffer)
                (reader.close)
                (writer.close)))))
         ((and self.cache
               (< (time->seconds (file-info-last-modification-time info))
                  self.ts))
          (res.write! OK self.headers self.cache))
         (else
          (let (content (read-file-u8vector self.path))
            (set! self.cache content)
            (set! self.ts (##current-time-point))
            (res.write! OK self.headers content)))))))))
