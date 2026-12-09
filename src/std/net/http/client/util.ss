;;; -*- Gerbil -*-
;;; © vyzo
;;; HTTP client utilities
(export #t)
(import :std/error
        :std/string/stringer
        :std/encoding/base64)

(def (http-basic-auth-header (user : :string)
                             (password : :string))
  => :pair
  (let (credentials
        (base64-encode
         (string->utf8
          (string-append user ":" password))))
    (cons "Authorization" (string-append "Basic " credentials))))

(def (http-digest-auth-header . args)
  => :pair
  (TODO http-digest-auth-header))

(def (%valid-cookie-name? (s : :string))
  => :boolean
  (let ((len (string-length s)))
    (and (fx> len 0)
         (let loop ((i 0 :- :fixnum))
           (if (fx< i len)
             (let ((c (##char->integer (##string-ref s i))))
               (if (or (fx<= c 32) (fx>= c 127)
                       (memq (##string-ref s i)
                             '(#\( #\) #\< #\> #\@ #\, #\; #\: #\\ #\" #\/ #\[ #\] #\? #\= #\{ #\})))
                 #f
                 (loop (fx+ i 1))))
             #t)))))

(def (%valid-cookie-value? (s : :string))
  => :boolean
  (let ((len (string-length s)))
    (let loop ((i 0 :- :fixnum))
      (if (fx< i len)
        (let ((c (##char->integer (##string-ref s i))))
          (if (or (fx<= c 32) (fx>= c 127)
                  (fx= c 34) (fx= c 44) (fx= c 59) (fx= c 92)) ; " , ; \
            #f
            (loop (fx+ i 1))))
        #t))))

(def (http-cookie-header (cookies : :list))
  => :pair
  (cons "Cookie"
        (call-with-output-string
          (lambda (port)
            (let loop ((rest cookies) (first? #t))
              (when (pair? rest)
                (with ([key . value] (car rest))
                  (let ((vstr (to-string value)))
                    (unless (and (string? key) (%valid-cookie-name? key))
                      (raise-bad-argument http-cookie-header "invalid RFC 6265 cookie name" key))
                    (unless (%valid-cookie-value? vstr)
                      (raise-bad-argument http-cookie-header "invalid RFC 6265 cookie value" vstr))
                    (unless first?
                      (write-string "; " port))
                    (write-string key port)
                    (write-char #\= port)
                    (write-string vstr port)))
                (loop (cdr rest) #f)))))))

(def (http-form-data-header)
  => :pair
  '("Content-Type" . "application/x-www-form-urlencoded"))
