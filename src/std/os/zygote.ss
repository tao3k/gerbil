;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; Native POSIX Copy-on-Write Test Zygote Primitives (:std/os/zygote)
;;;
;;; Implements the kernel-checked primitives behind `gxtest_cow_zygote_and_resident_pool.qnt`:
;;;   - `zygote-os-thread-count` / `zygote-single-threaded?` (Darwin Mach `task_threads`
;;;     and Linux `/proc/self/status`);
;;;   - `zygote-fork-safe` (fail-closed single-thread verification immediately before `fork()`);
;;;   - Raw `AF_UNIX` + `poll(2)` IPC avoiding Gambit `kqueue` devices in the Zygote parent;
;;;   - Single-syscall `stat(2)` signature validation (`zygote-stat-signature`,
;;;     `zygote-watch-table-stale?`) preventing stale execution across edits/rebuilds.

(import :std/ffi)
(export
  zygote-supported?
  zygote-os-thread-count
  zygote-single-threaded?
  zygote-fork-safe
  zygote-lock-open
  zygote-unix-listen
  zygote-unix-accept
  zygote-unix-connect
  zygote-poll-two
  zygote-fd-read-line
  zygote-fd-write-all
  zygote-fd-close
  zygote-child-prepare-io!
  zygote-child-exit!
  zygote-waitpid-any
  zygote-kill-pid!
  zygote-stat-signature
  zygote-watch-table-stale?
  zygote-setsid-detach!
  zygote-getuid)

(C-ffi-macrology)
(C-include-file "zygote-native.h")

(def-C-lambda ffi-zygote-supported () int "gerbil_zygote_supported")
(def-C-lambda zygote-os-thread-count () int "gerbil_zygote_os_thread_count")
(def-C-lambda zygote-fork-safe () int "gerbil_zygote_fork_safe")
(def-C-lambda zygote-lock-open (UTF-8-string) int "gerbil_zygote_lock_open")
(def-C-lambda zygote-unix-listen (UTF-8-string) int "gerbil_zygote_unix_listen")
(def-C-lambda zygote-unix-accept (int) int "gerbil_zygote_unix_accept")
(def-C-lambda zygote-unix-connect (UTF-8-string) int "gerbil_zygote_unix_connect")
(def-C-lambda zygote-poll-two (int int int) int "gerbil_zygote_poll_two")
(def-C-lambda zygote-fd-close (int) void "gerbil_zygote_fd_close")
(def-C-lambda zygote-child-prepare-io! (UTF-8-string UTF-8-string int int int) int "gerbil_zygote_child_prepare_io")
(def-C-lambda zygote-child-exit! (int) void "gerbil_zygote_child_exit")
(def-C-lambda zygote-kill-pid! (int int) int "gerbil_zygote_kill_pid")
(def-C-lambda zygote-setsid-detach! () int "gerbil_zygote_setsid_detach")
(def-C-lambda zygote-getuid () int "gerbil_zygote_getuid")

(def-C-lambda ffi-zygote-fd-write-all (int nonnull-UTF-8-string) int
  "___return(gerbil_zygote_fd_write_all(___arg1, ___arg2, strlen(___arg2)));")

(def-C-lambda ffi-zygote-fd-read-line (int int) scheme-object
  "int st = 0;
   char *s = gerbil_zygote_fd_read_line(___arg1, ___arg2, &st);
   if (s == NULL) {
     if (st == 0) ___return(___EOF);
     if (st == -2) ___return(___FIX(-2));
     ___return(___FAL);
   }
   ___SCMOBJ out = ___FAL;
   ___SCMOBJ err = ___EXT(___NONNULLCHARSTRING_to_SCMOBJ)(___ps, s, &out, ___RETURN_POS);
   free(s);
   if (err != ___FIX(___NO_ERR)) ___return(___FAL);
   ___EXT(___release_scmobj)(out);
   ___return(out);")

(def-C-lambda zygote-waitpid-any () scheme-object
  "int ex = 0, sig = 0;
   int p = gerbil_zygote_waitpid_any(&ex, &sig);
   if (p <= 0) ___return(___FAL);
   ___SCMOBJ v = ___EXT(___alloc_scmobj)(___ps, ___sVECTOR, 3 * sizeof(___SCMOBJ));
   if (___FIXNUMP(v)) ___return(___FAL);
   ___VECTORSET(v, ___FIX(0), ___FIX(p));
   ___VECTORSET(v, ___FIX(1), ___FIX(ex));
   ___VECTORSET(v, ___FIX(2), ___FIX(sig));
   ___EXT(___release_scmobj)(v);
   ___return(v);")

(def-C-lambda zygote-stat-signature (UTF-8-string) scheme-object
  "long long sec = 0, nsec = 0, sz = 0, ino = 0;
   if (gerbil_zygote_stat_sig(___arg1, &sec, &nsec, &sz, &ino) != 0)
     ___return(___FAL);
   ___SCMOBJ v = ___EXT(___alloc_scmobj)(___ps, ___sVECTOR, 4 * sizeof(___SCMOBJ));
   if (___FIXNUMP(v)) ___return(___FAL);
   ___SCMOBJ o0 = ___FAL, o1 = ___FAL, o2 = ___FAL, o3 = ___FAL;
   if (___EXT(___LONGLONG_to_SCMOBJ)(___ps, sec, &o0, ___RETURN_POS) != ___FIX(___NO_ERR) ||
       ___EXT(___LONGLONG_to_SCMOBJ)(___ps, nsec, &o1, ___RETURN_POS) != ___FIX(___NO_ERR) ||
       ___EXT(___LONGLONG_to_SCMOBJ)(___ps, sz, &o2, ___RETURN_POS) != ___FIX(___NO_ERR) ||
       ___EXT(___LONGLONG_to_SCMOBJ)(___ps, ino, &o3, ___RETURN_POS) != ___FIX(___NO_ERR)) {
     if (o0 != ___FAL) ___EXT(___release_scmobj)(o0);
     if (o1 != ___FAL) ___EXT(___release_scmobj)(o1);
     if (o2 != ___FAL) ___EXT(___release_scmobj)(o2);
     if (o3 != ___FAL) ___EXT(___release_scmobj)(o3);
     ___EXT(___release_scmobj)(v);
     ___return(___FAL);
   }
   ___VECTORSET(v, ___FIX(0), o0);
   ___VECTORSET(v, ___FIX(1), o1);
   ___VECTORSET(v, ___FIX(2), o2);
   ___VECTORSET(v, ___FIX(3), o3);
   ___EXT(___release_scmobj)(o0);
   ___EXT(___release_scmobj)(o1);
   ___EXT(___release_scmobj)(o2);
   ___EXT(___release_scmobj)(o3);
   ___EXT(___release_scmobj)(v);
   ___return(v);")

(def (zygote-supported?)
  => :boolean
  (and (fx= (ffi-zygote-supported) 1)
       (fx> (zygote-os-thread-count) 0)))

(def (zygote-single-threaded?)
  => :boolean
  (fx= (zygote-os-thread-count) 1))

(def (zygote-fd-read-line (fd : :fixnum) (timeout-ms : :fixnum := 5000))
  (ffi-zygote-fd-read-line fd timeout-ms))

(def (zygote-fd-write-all (fd : :fixnum) (str : :string))
  => :boolean
  (fx= (ffi-zygote-fd-write-all fd str) 0))

;; Validate every `(path . saved-sig-vec)` entry in `watch-table` against live `stat(2)`.
;; Returns `#t` if ANY watched file was modified, replaced, or deleted (`inv_StatValidatedZeroStaleCode`).
(def (zygote-watch-table-stale? watch-table)
  => :boolean
  (let ((stale? #f))
    (hash-for-each
      (lambda (path saved-sig)
        (unless stale?
          (let ((cur (zygote-stat-signature path)))
            (unless (equal? cur saved-sig)
              (set! stale? #t)))))
      watch-table)
    stale?))
