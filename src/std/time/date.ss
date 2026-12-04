;;; -*- Gerbil -*-
;;; © vyzo
;;; date procedures using libc FFI
(import :std/error
        :std/ffi)
(export current-date string->date date->string seconds->date date->seconds Date (rename: tm? Date?)
        Date-sec Date-min Date-hour
        Date-mday Date-mon Date-year
        Date-wday Date-yday Date-isdst)

;; C preamble
(C-ffi-macrology)
(C-include "<errno.h>"
           "<stdint.h>"
           "<string.h>"
           "<time.h>")

(C-declare #<<END-C
static int ffi_gmtime_r (int64_t secs, ___SCMOBJ tm_obj)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (tm_obj) || (size_t)U8_LEN (tm_obj) < sizeof (struct tm)) {
    return 0;
  }
  time_t t = (time_t)secs;
  if ((int64_t)t != secs) {
    return 0;
  }
  struct tm tmp;
  memset (&tmp, 0, sizeof (tmp));
  if (gmtime_r (&t, &tmp) == NULL) {
    return 0;
  }
  memcpy (U8_DATA (tm_obj), &tmp, sizeof (struct tm));
  return 1;
}

static long ffi_strftime (___SCMOBJ buf, long len, const char *fmt, ___SCMOBJ tm_obj)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (buf) || !___U8VECTORP (tm_obj) || !fmt || len <= 0) {
    return 0;
  }
  if ((size_t)len > (size_t)U8_LEN (buf) || (size_t)U8_LEN (tm_obj) < sizeof (struct tm)) {
    return 0;
  }
  struct tm tmp;
  memcpy (&tmp, U8_DATA (tm_obj), sizeof (struct tm));
  return (long)strftime ((char *)U8_DATA (buf), (size_t)len, fmt, &tmp);
}

static long ffi_strptime (const char *str, const char *fmt, ___SCMOBJ tm_obj)
{
  ___SCMOBJ ___temp;
  if (!str || !fmt || !___U8VECTORP (tm_obj) || (size_t)U8_LEN (tm_obj) < sizeof (struct tm)) {
    return -1;
  }
  struct tm tmp;
  memcpy (&tmp, U8_DATA (tm_obj), sizeof (struct tm));
  const char *end = strptime (str, fmt, &tmp);
  if (!end) {
    return -1;
  }
  memcpy (U8_DATA (tm_obj), &tmp, sizeof (struct tm));
  return (long)(end - str);
}

/* Copy struct tm to stack before calling timegm() so concurrent SMP readers of
 * a shared Date never race with timegm()'s in-place normalization writes. */
static int64_t ffi_timegm (___SCMOBJ tm_obj, ___SCMOBJ err_out)
{
  ___SCMOBJ ___temp;
  if (!___U8VECTORP (tm_obj) || (size_t)U8_LEN (tm_obj) < sizeof (struct tm) ||
      !___U8VECTORP (err_out) || (size_t)U8_LEN (err_out) < 1) {
    if (___U8VECTORP (err_out) && (size_t)U8_LEN (err_out) >= 1) {
      U8_DATA (err_out)[0] = 1;
    }
    return 0;
  }
  struct tm tmp;
  memcpy (&tmp, U8_DATA (tm_obj), sizeof (struct tm));
  errno = 0;
  time_t r = timegm (&tmp);
  U8_DATA (err_out)[0] = (r == (time_t)-1 && errno != 0) ? 1 : 0;
  return (int64_t)r;
}
END-C
)

;; struct tm from libc
(def-C-struct tm)

;; Gerbil type alias: Date is tm
(deftype Date tm)

;; field accessors for tm (exported with Date prefix); validate u8vector bounds + copy safely.
(def-C-lambda (___tm-tm_sec (tm : scheme-object)) => int
  "___SCMOBJ ___temp; struct tm _tmp; if (!___U8VECTORP(___ARG1) || (size_t)U8_LEN(___ARG1) < sizeof(_tmp)) { ___result = 0; } else { memcpy(&_tmp, U8_DATA(___ARG1), sizeof(_tmp)); ___result = _tmp.tm_sec; }")

(def-C-lambda (___tm-tm_min (tm : scheme-object)) => int
  "___SCMOBJ ___temp; struct tm _tmp; if (!___U8VECTORP(___ARG1) || (size_t)U8_LEN(___ARG1) < sizeof(_tmp)) { ___result = 0; } else { memcpy(&_tmp, U8_DATA(___ARG1), sizeof(_tmp)); ___result = _tmp.tm_min; }")

(def-C-lambda (___tm-tm_hour (tm : scheme-object)) => int
  "___SCMOBJ ___temp; struct tm _tmp; if (!___U8VECTORP(___ARG1) || (size_t)U8_LEN(___ARG1) < sizeof(_tmp)) { ___result = 0; } else { memcpy(&_tmp, U8_DATA(___ARG1), sizeof(_tmp)); ___result = _tmp.tm_hour; }")

(def-C-lambda (___tm-tm_mday (tm : scheme-object)) => int
  "___SCMOBJ ___temp; struct tm _tmp; if (!___U8VECTORP(___ARG1) || (size_t)U8_LEN(___ARG1) < sizeof(_tmp)) { ___result = 0; } else { memcpy(&_tmp, U8_DATA(___ARG1), sizeof(_tmp)); ___result = _tmp.tm_mday; }")

(def-C-lambda (___tm-tm_mon (tm : scheme-object)) => int
  "___SCMOBJ ___temp; struct tm _tmp; if (!___U8VECTORP(___ARG1) || (size_t)U8_LEN(___ARG1) < sizeof(_tmp)) { ___result = 0; } else { memcpy(&_tmp, U8_DATA(___ARG1), sizeof(_tmp)); ___result = _tmp.tm_mon; }")

(def-C-lambda (___tm-tm_year (tm : scheme-object)) => int
  "___SCMOBJ ___temp; struct tm _tmp; if (!___U8VECTORP(___ARG1) || (size_t)U8_LEN(___ARG1) < sizeof(_tmp)) { ___result = 0; } else { memcpy(&_tmp, U8_DATA(___ARG1), sizeof(_tmp)); ___result = _tmp.tm_year; }")

(def-C-lambda (___tm-tm_wday (tm : scheme-object)) => int
  "___SCMOBJ ___temp; struct tm _tmp; if (!___U8VECTORP(___ARG1) || (size_t)U8_LEN(___ARG1) < sizeof(_tmp)) { ___result = 0; } else { memcpy(&_tmp, U8_DATA(___ARG1), sizeof(_tmp)); ___result = _tmp.tm_wday; }")

(def-C-lambda (___tm-tm_yday (tm : scheme-object)) => int
  "___SCMOBJ ___temp; struct tm _tmp; if (!___U8VECTORP(___ARG1) || (size_t)U8_LEN(___ARG1) < sizeof(_tmp)) { ___result = 0; } else { memcpy(&_tmp, U8_DATA(___ARG1), sizeof(_tmp)); ___result = _tmp.tm_yday; }")

(def-C-lambda (___tm-tm_isdst (tm : scheme-object)) => int
  "___SCMOBJ ___temp; struct tm _tmp; if (!___U8VECTORP(___ARG1) || (size_t)U8_LEN(___ARG1) < sizeof(_tmp)) { ___result = 0; } else { memcpy(&_tmp, U8_DATA(___ARG1), sizeof(_tmp)); ___result = _tmp.tm_isdst; }")

;; Scheme field accessors (use Date type annotation, delegate to tm accessors)
(def (Date-sec (d : Date))
  => :integer
  (___tm-tm_sec d.body))

(def (Date-min (d : Date))
  => :integer
  (___tm-tm_min d.body))

(def (Date-hour (d : Date))
  => :integer
  (___tm-tm_hour d.body))

(def (Date-mday (d : Date))
  => :integer
  (___tm-tm_mday d.body))

(def (Date-mon (d : Date))
  => :integer
  (___tm-tm_mon d.body))

(def (Date-year (d : Date))
  => :integer
  (___tm-tm_year d.body))

(def (Date-wday (d : Date))
  => :integer
  (___tm-tm_wday d.body))

(def (Date-yday (d : Date))
  => :integer
  (___tm-tm_yday d.body))

(def (Date-isdst (d : Date))
  => :integer
  (___tm-tm_isdst d.body))

;; C FFI primitives
;; time(0) -> time_t (int64)
(def-C-lambda (___time) => int64
  "___result = (int64_t)time(0);")

;; gmtime_r(time_t*, struct tm*) -> int (1 on success, 0 on overflow/invalid)
(def-C-lambda (___gmtime-r (t : int64) (tm : scheme-object)) => int
  "ffi_gmtime_r")

;; strftime(char* buf, size_t, char* fmt, struct tm*) -> size_t
(def-C-lambda (___strftime (buf : scheme-object) (len : long) (fmt : UTF-8-string) (tm : scheme-object)) => long
  "ffi_strftime")

;; strptime(const char* str, const char* fmt, struct tm*) -> bytes consumed, or -1 on failure
(def-C-lambda (___strptime (str : UTF-8-string) (fmt : UTF-8-string) (tm : scheme-object)) => long
  "ffi_strptime")

;; timegm(struct tm*) -> time_t (via stack copy; zero mutation of Date.body)
(def-C-lambda (___timegm (tm : scheme-object) (err : scheme-object)) => int64
  "ffi_timegm")

;;; Public API

(def (current-date)
  => Date
  (using (date (tm) : Date)
    (when (fx= (___gmtime-r (___time) date.body) 0)
      (raise-bad-argument current-date "system time out of struct tm range"))
    date))

(def (date->string (d : Date) (fmt : :string := "%Y-%m-%d %H:%M:%S"))
  => :string
  (if (fx= (string-length fmt) 0)
    ""
    ;; Prepend a 1-byte sentinel space so strftime returning 0 unambiguously
    ;; indicates buffer overflow rather than a legitimately empty expansion.
    (let ((prefixed (string-append " " fmt)))
      (let loop ((size 256 :- :fixnum))
        (let* ((buf (make-u8vector size 0))
               (len (___strftime buf size prefixed d.body)))
          (cond
           ((fx> len 0)
            (utf8->string buf 1 len))
           ((fx< size 65536)
            (loop (fx* size 2)))
           (else
            (raise-bad-argument date->string "formatted date exceeds buffer limit" fmt))))))))

(def (string->date (str : :string) (fmt : :string := "%Y-%m-%d %H:%M:%S"))
  => Date
  (using (date (tm) : Date)
    (let* ((byte-len (u8vector-length (string->utf8 str)))
           (consumed (___strptime str fmt date.body)))
      (cond
       ((negative? consumed)
        (raise-bad-argument string->date "date string does not match format" str fmt))
       ((= consumed byte-len)
        date)
       (else
        (raise-bad-argument string->date "unparsed input at end of date string" str fmt))))))

(def (seconds->date (s : :integer))
  => Date
  (using (date (tm) : Date)
    (unless (and (<= -9223372036854775808 s 9223372036854775807)
                 (not (fx= (___gmtime-r s date.body) 0)))
      (raise-bad-argument seconds->date "timestamp out of Date range" s))
    date))

(def (date->seconds (d : Date))
  => :integer
  (let* ((err (make-u8vector 1 0))
         (secs (___timegm d.body err)))
    (unless (fx= (u8vector-ref err 0) 0)
      (raise-bad-argument date->seconds "Date out of time_t range" d))
    secs))
