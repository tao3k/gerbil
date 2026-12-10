;;; -*- Gerbil -*-
;;; © vyzo
;;; actor server hostnames
(import :std/ffi)
(export hostname hostid)

(def +hostname+
  (delay-atomic
    (:- (gethostname) :string)))

(def +hostid+
  (delay-atomic
    (let* ((name (hostname))
           (id   (gethostid)))
      (string-append name "+" (number->string id)))))

(def (hostname)
  => :string
  (: (force +hostname+) :string))

(def (hostid)
  => :string
  (: (force +hostid+) :string))

(C-ffi-macrology)
(C-include "<unistd.h>")
(C-declare #<<END-C
static __thread char hostname_buf[1024];
static char* ffi_gethostname() {
  if (gethostname(hostname_buf, sizeof(hostname_buf)) < 0) {
    hostname_buf[0] = 0;
  } else {
    hostname_buf[sizeof(hostname_buf) - 1] = 0;
  }
  return hostname_buf;
}

END-C
)

(def-C-lambda gethostname () char-string "ffi_gethostname")
(def-C-lambda gethostid () long)
