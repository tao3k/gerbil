;;; -*- Gerbil -*-
;;; © vyzo
;;; zlib ffi and io interfaces
(export open-inflate-reader
        open-deflate-writer
        open-deflate-gz-writer
        compress
        compress-gz
        uncompress)
(import :std/ffi
        :std/error
        :std/interface
        :std/io
        :std/io/bio/cache
        :std/io/bio/buffer)

(defstruct zlib-stream
  ((zstream :- :foreign)
   (buffer  :- :u8vector)
   (lo      :- :fixnum)
   (hi      :- :fixnum)
   (closed? :- :boolean)
   (mx      :- :mutex))
  transparent: #f)

(defstruct (zlib-writer zlib-stream)
  ((writer   :- Writer)
   (buffered :- BufferedWriter)
   (flush    :- :fixnum)))

(defstruct (zlib-buffered-writer zlib-stream)
  ((writer :- BufferedWriter)))

(defstruct (zlib-reader zlib-stream)
  ((reader :- Reader)
   (eof?   :- :boolean)))

(deferror-class ZLibError () zlib-error?)
(defraise/context (raise-zlib-error where message irritants ...)
  (ZLibError message irritants: [irritants ...]))

(defsyntax-case with-zlib-error ()
  ((_ (prim zs arg ...) ok ...)
   (with-syntax ((($arg ...) (gentemps #'(arg ...))))
     #'(let (($arg arg) ...)
         (let (result (prim zs $arg ...))
           (if (or (fx= result ok) ...)
             result
             (raise-zlib-error prim (or (z_stream_msg zs) (z_error_msg result)) result 'prim zs $arg ...)))))))

(def (__open-deflate (zstream :- :foreign)
                     (writer  :- Writer)
                     (buffer-size :- :fixnum)
                     (flush :- :fixnum))
  => Writer
  (let (buffer (buffer-cache.get buffer-size))
    (Writer
     (zlib-writer zstream buffer 0 (u8vector-length buffer) #f
                  (make-mutex 'zlib-writer)
                  writer
                  (try-BufferedWriter writer)
                  flush))))

(def (__open-inflate (zstream :- :foreign)
                     (reader  :- Reader)
                     (buffer-size :- :fixnum))
  => Reader
  (let (buffer (buffer-cache.get buffer-size))
    (Reader
     (zlib-reader zstream buffer 0 0 #f
                  (make-mutex 'zlib-reader)
                  reader
                  #f))))

(def (open-deflate-writer (writer      : Writer)
                          (buffer-size : :fixnum := default-buffer-size)
                          gzip:        (gzip?       : :boolean := #f)
                          compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION)
                          flush:       (flush?      : :boolean := #f))
  => Writer
  (unless (fx> buffer-size 0)
    (raise-bad-argument open-deflate-writer "positive fixnum buffer-size" buffer-size))
  (let ((zstream (check-pointer open-deflate-writer (make_z_stream)))
        (inited? #f)
        (ok? #f))
    (:- (unwind-protect
          (begin
            (if gzip?
              (with-zlib-error (deflateInit_gz zstream compression) Z_OK)
              (with-zlib-error (deflateInit zstream compression) Z_OK))
            (set! inited? #t)
            (let ((res (__open-deflate zstream writer buffer-size
                                       (if flush? Z_SYNC_FLUSH Z_NO_FLUSH))))
              (set! ok? #t)
              res))
          (unless ok?
            (unwind-protect
              (when inited?
                (report-errors (with-zlib-error (deflateEnd zstream) Z_OK)))
              (foreign-release! zstream))))
        Writer)))

(def (open-deflate-gz-writer (writer      : Writer)
                             (buffer-size : :fixnum := default-buffer-size)
                             compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION)
                             flush:       (flush?      : :boolean := #f))
  => Writer
  (open-deflate-writer writer buffer-size
                       gzip: #t
                       compression: compression
                       flush: flush?))

(def (open-inflate-reader (reader : Reader)
                          (buffer-size : :fixnum := default-buffer-size))
  => Reader
  (unless (fx> buffer-size 0)
    (raise-bad-argument open-inflate-reader "positive fixnum buffer-size" buffer-size))
  (let ((zstream (check-pointer open-inflate-reader (make_z_stream)))
        (inited? #f)
        (ok? #f))
    (:- (unwind-protect
          (begin
            (with-zlib-error (inflateInit zstream) Z_OK)
            (set! inited? #t)
            (let ((res (__open-inflate zstream reader buffer-size)))
              (set! ok? #t)
              res))
          (unless ok?
            (unwind-protect
              (when inited?
                (report-errors (with-zlib-error (inflateEnd zstream) Z_OK)))
              (foreign-release! zstream))))
        Reader)))

(def (compress (data : :u8vector)
               gzip:        (gzip? : :boolean := #f)
               compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION))
  => :u8vector
  (let ((output-buffer (open-buffered-writer #f (fxmax 64 (u8vector-length data))))
        (detached? #f)
        (writer-owned? #f))
    (unwind-protect
      (using (writer (let ((w (open-deflate-writer output-buffer
                                                   gzip: gzip?
                                                   compression: compression)))
                       (set! writer-owned? #t)
                       w)
                     : Writer)
        (unwind-protect
          (begin
            (writer.write data)
            (buffer-detach! writer)
            (set! detached? #t))
          (unless detached?
            (writer.close))))
      (unless writer-owned?
        (Closer-close (Closer output-buffer))))
    (get-memory-output-u8vector output-buffer)))

;; same compression algorithm as compress (LZ77) but different
;; wrapping.  evolutionary gzip came to existence coz compress
;; was patented, long time ago.
(def (compress-gz (data : :u8vector)
                  compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION))
  => :u8vector
  (compress data gzip: #t compression: compression))

(def (uncompress (data : :u8vector))
  => :u8vector
  (let* ((input-buffer (open-buffered-reader data))
         (reader (open-inflate-reader input-buffer)))
    (using (reader reader : Reader)
      (unwind-protect
        (read-all-from-reader reader)
        (reader.close)))))

(def (zlib-release-locked! (self :- zlib-stream) end-proc)
  (let ((zs self.zstream)
        (buf self.buffer))
    (set! self.zstream #f)
    (set! self.buffer #f)
    (unwind-protect
      (when zs
        (unwind-protect
          (report-errors (with-zlib-error (end-proc zs) Z_OK))
          (foreign-release! zs)))
      (when buf
        (buffer-cache.put! buf)))))

(defsyntax-case check-closed!()
  ((_ where self)
   (with-identifier (self.closed? #'self #'self ".closed?")
     #'(when self.closed?
         (raise-io-closed where "zlib stream have been closed")))))

(def (zlib-read (self   : zlib-reader)
                (output : :u8vector)
                (start  : :fixnum)
                (end    : :fixnum)
                (need   : :fixnum))
  (unless (and (fx<= 0 start) (fx<= start end) (fx<= end (u8vector-length output)))
    (raise-bad-argument zlib-read "0 <= start <= end <= u8vector-length"
                        start end (u8vector-length output)))
  (: (do-with-lock self.mx
       (check-closed! zlib-read self)
       (if self.eof?
         (if (fx> need 0)
           (raise-premature-end-of-input zlib-read)
           0)
         (let/cc return
           (let loop ((start start :- :fixnum)
                      (need  need  :- :fixnum)
                      (count 0     :- :fixnum))
             (unless (fx< start end)
               (return count))
             ;; fetch data if needed
             (when (fx= self.lo self.hi)
               (set! self.lo 0)
               (set! self.hi 0)
               (let (rd (self.reader.read self.buffer))
                 (if (fx= rd 0)
                   (raise-premature-end-of-input zlib-read)
                   (set! self.hi rd))))
             ;; decode some; derive consumed/emitted counts from avail_in/avail_out
             ;; so 32-bit total_in/total_out counters never wrap after 4 GiB.
             (let* ((want   (fx- end start))
                    (have   (fx- self.hi self.lo))
                    (result (with-zlib-error
                             (inflate self.zstream
                                      output start want
                                      self.buffer self.lo have
                                      Z_SYNC_FLUSH)
                             Z_OK Z_STREAM_END))
                    (remain (z_stream_avail_in self.zstream))
                    (read   (fx- have remain))
                    (wrote  (fx- want (z_stream_avail_out self.zstream))))
               (set! self.lo (fx+ self.lo read))
               (cond
                ((fx= result Z_OK)
                 (let ((next-start (fx+ start wrote))
                       (next-need  (fx- need wrote))
                       (next-count (fx+ count wrote)))
                   (cond
                    ;; Never return 0 on Z_OK when inflate only consumed header/metadata
                    ;; bytes without producing output yet, and never return short of need.
                    ((or (fx= next-count 0) (fx> next-need 0))
                     (loop next-start next-need next-count))
                    ((fx= remain 0)
                     next-count)
                    (else
                     (loop next-start 0 next-count)))))
                ((fx= result Z_STREAM_END)
                 (set! self.eof? #t)
                 (let ((need  (fx- need wrote))
                       (count (fx+ count wrote)))
                   (if (fx> need 0)
                     (raise-premature-end-of-input zlib-read)
                     count)))
                (else
                 (BUG "unexpected inflate result" result))))))))
     :fixnum))

(def (zlib-write (self  : zlib-writer)
                 (input : :u8vector)
                 (start : :fixnum)
                 (end   : :fixnum))
  (unless (and (fx<= 0 start) (fx<= start end) (fx<= end (u8vector-length input)))
    (raise-bad-argument zlib-write "0 <= start <= end <= u8vector-length"
                        start end (u8vector-length input)))
  (: (do-with-lock self.mx
       (check-closed! zlib-write self)
       (let/cc return
         (let loop ((start start :- :fixnum)
                    (count 0     :- :fixnum)
                    (drain? #f   :- :boolean))
           (unless (or drain? (fx< start end))
             (return count))
           ;; encode some using avail_in/avail_out deltas
           (let* ((want   (fx- end start))
                  (result (if drain?
                            (with-zlib-error
                             (deflate self.zstream
                               self.buffer 0 self.hi
                               input start want
                               self.flush)
                             Z_OK Z_BUF_ERROR)
                            (with-zlib-error
                             (deflate self.zstream
                               self.buffer 0 self.hi
                               input start want
                               self.flush)
                             Z_OK)))
                  (read   (fx- want (z_stream_avail_in self.zstream)))
                  (remain (z_stream_avail_out self.zstream))
                  (wrote  (fx- self.hi remain)))
             (cond
              ((fx= result Z_BUF_ERROR)
               count)
              ((fx= result Z_OK)
               (when (fx> wrote 0)
                 (self.writer.write self.buffer 0 wrote))
               (let ((next-start (fx+ start read))
                     (next-count (fx+ count read)))
                 (if (or (fx= remain 0) (fx< next-start end))
                   (loop next-start next-count (fx= remain 0))
                   next-count)))
              (else
               (BUG "unexpected deflate result" result)))))))
     :fixnum))

(def (zlib-write-finish (self : zlib-writer))
  (let again ()
    (let* ((result (with-zlib-error
                    (deflate self.zstream
                      self.buffer 0 self.hi
                      '#u8() 0 0
                      Z_FINISH)
                    Z_OK Z_STREAM_END))
           (wrote  (fx- self.hi (z_stream_avail_out self.zstream))))
      (when (fx> wrote 0)
        (self.writer.write self.buffer 0 wrote))
      (unless (fx= result Z_STREAM_END)
        (again))))
  (when self.buffered
    (self.buffered.flush)))

(implement
  (Closer
   (zlib-reader
    (close
     (lambda (self)
       ;; Close underlying reader first (idempotent) to unblock any parked read
       ;; before acquiring self.mx to release zstream and buffer-cache once.
       (ignore-errors (self.reader.close))
       (do-with-lock self.mx
         (unless self.closed?
           (set! self.closed? #t)
           (zlib-release-locked! self inflateEnd))))))
   (zlib-writer
    (close
     (lambda (self)
       (let ((claimed? #f))
         (unwind-protect
           (do-with-lock self.mx
             (unless self.closed?
               (set! self.closed? #t)
               (set! claimed? #t)
               (unwind-protect
                 (zlib-write-finish self)
                 (zlib-release-locked! self deflateEnd))))
           (when claimed?
             (ignore-errors (self.writer.close)))))))))
  (Reader
   (zlib-reader
    (read __zlib-read)))
  (Writer
   (zlib-writer
    (write __zlib-write)))
  (DetachableBuffer
   (zlib-writer
    (detach!
     (lambda (self)
       (do-with-lock self.mx
         (unless self.closed?
           (set! self.closed? #t)
           (unwind-protect
             (zlib-write-finish self)
             (zlib-release-locked! self deflateEnd)))))))))

(C-ffi-macrology)
(C-include "<stdlib.h>"
           "<string.h>"
           "<zlib.h>")

(C-declare #<<END-C
struct ffi_z_stream {
 z_stream zs;
 int mode; /* 0 = uninitialized/ended, 1 = deflate, 2 = inflate */
};

static z_stream *ffi_zlib_make_z_stream ()
{
 struct ffi_z_stream *w = (struct ffi_z_stream *)malloc (sizeof (struct ffi_z_stream));
 if (w) {
  memset (w, 0, sizeof (struct ffi_z_stream));
  return &w->zs;
 }
 return NULL;
}

static ___SCMOBJ ffi_zlib_release_z_stream (void *ptr)
{
 if (ptr) {
  struct ffi_z_stream *w = (struct ffi_z_stream *)ptr;
  int mode = w->mode;
  w->mode = 0;
  if (mode == 1) {
   deflateEnd (&w->zs);
  } else if (mode == 2) {
   inflateEnd (&w->zs);
  }
  free (w);
 }
 return ___FIX (___NO_ERR);
}

static int ffi_zlib_inflate_init (z_stream *zs)
{
 int r = inflateInit2 (zs, MAX_WBITS + 32);
 if (r == Z_OK) {
  ((struct ffi_z_stream *)zs)->mode = 2;
 }
 return r;
}

static int ffi_zlib_inflate_end (z_stream *zs)
{
 struct ffi_z_stream *w = (struct ffi_z_stream *)zs;
 if (w->mode != 2) {
  return Z_OK;
 }
 w->mode = 0;
 return inflateEnd (zs);
}

static int ffi_zlib_deflate_init (z_stream *zs, int level)
{
 int r = deflateInit (zs, level);
 if (r == Z_OK) {
  ((struct ffi_z_stream *)zs)->mode = 1;
 }
 return r;
}

static int ffi_zlib_deflate_init_gz (z_stream *zs, int level)
{
 int r = deflateInit2 (zs, level, Z_DEFLATED, MAX_WBITS + 16, MAX_MEM_LEVEL, Z_DEFAULT_STRATEGY);
 if (r == Z_OK) {
  ((struct ffi_z_stream *)zs)->mode = 1;
 }
 return r;
}

static int ffi_zlib_deflate_end (z_stream *zs)
{
 struct ffi_z_stream *w = (struct ffi_z_stream *)zs;
 if (w->mode != 1) {
  return Z_OK;
 }
 w->mode = 0;
 return deflateEnd (zs);
}

static int ffi_zlib_inflate (z_stream *zs, ___SCMOBJ dest, int dstart, int dcount, ___SCMOBJ src, int start, int count, int flush)
{
 ___SCMOBJ ___temp;
 if (!___U8VECTORP (dest) || !___U8VECTORP (src)) {
  return Z_STREAM_ERROR;
 }
 size_t dlen = (size_t)U8_LEN (dest);
 size_t slen = (size_t)U8_LEN (src);
 if (dstart < 0 || dcount < 0 || (size_t)dstart > dlen || (size_t)dcount > dlen - (size_t)dstart ||
     start < 0 || count < 0 || (size_t)start > slen || (size_t)count > slen - (size_t)start) {
  return Z_STREAM_ERROR;
 }
 zs->next_out = U8_DATA (dest) + dstart;
 zs->avail_out = (uInt)dcount;
 zs->next_in = U8_DATA (src) + start;
 zs->avail_in = (uInt)count;
 return inflate (zs, flush);
}

static int ffi_zlib_deflate (z_stream* zs, ___SCMOBJ dest, int dstart, int dcount, ___SCMOBJ src, int start, int count, int flush)
{
 ___SCMOBJ ___temp;
 if (!___U8VECTORP (dest) || !___U8VECTORP (src)) {
  return Z_STREAM_ERROR;
 }
 size_t dlen = (size_t)U8_LEN (dest);
 size_t slen = (size_t)U8_LEN (src);
 if (dstart < 0 || dcount < 0 || (size_t)dstart > dlen || (size_t)dcount > dlen - (size_t)dstart ||
     start < 0 || count < 0 || (size_t)start > slen || (size_t)count > slen - (size_t)start) {
  return Z_STREAM_ERROR;
 }
 zs->next_out = U8_DATA (dest) + dstart;
 zs->avail_out = (uInt)dcount;
 zs->next_in = U8_DATA (src) + start;
 zs->avail_in = (uInt)count;
 return deflate (zs, flush);
}
END-C
)

(def-C-const*
  Z_OK
  Z_STREAM_ERROR
  Z_BUF_ERROR
  Z_STREAM_END
  Z_NEED_DICT
  Z_NO_COMPRESSION
  Z_BEST_SPEED
  Z_BEST_COMPRESSION
  Z_DEFAULT_COMPRESSION
  Z_FINISH
  Z_NO_FLUSH
  Z_SYNC_FLUSH
  Z_BLOCK
  Z_TREES)

(def-C-type/pointer z_stream release: "ffi_zlib_release_z_stream")

(def-C-lambda make_z_stream () z_stream*
  "ffi_zlib_make_z_stream")

(def-C-lambda z_stream_total_in (z_stream*) unsigned-long
  "___return (___arg1->total_in);")
(def-C-lambda z_stream_total_out (z_stream*) unsigned-long
  "___return (___arg1->total_out);")
(def-C-lambda z_stream_avail_in (z_stream*) unsigned-long
  "___return (___arg1->avail_in);")
(def-C-lambda z_stream_avail_out (z_stream*) unsigned-long
  "___return (___arg1->avail_out);")
(def-C-lambda z_stream_msg (z_stream*) char-string
  "___return (___arg1->msg);")
(def-C-lambda z_error_msg (int) char-string
  "const char *m = zError(___arg1); ___return ((char *)(m ? m : \"zlib error\"));")

(def-C-lambda inflateInit (z_stream*) int
  "ffi_zlib_inflate_init")
(def-C-lambda inflate (z_stream* scheme-object int int scheme-object int int int) int
  "ffi_zlib_inflate")
(def-C-lambda inflateEnd (z_stream*) int
  "ffi_zlib_inflate_end")
(def-C-lambda deflateInit (z_stream* int) int
  "ffi_zlib_deflate_init")
(def-C-lambda deflateInit_gz (z_stream* int) int
  "ffi_zlib_deflate_init_gz")
(def-C-lambda deflate (z_stream* scheme-object int int scheme-object int int int) int
  "ffi_zlib_deflate")
(def-C-lambda deflateEnd (z_stream*) int
  "ffi_zlib_deflate_end")
(def-C-lambda deflateBound (z_stream* unsigned-long) unsigned-long
  "deflateBound")
