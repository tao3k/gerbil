#!/usr/bin/env gxi
;; -*- Gerbil -*-

(import :gerbil/compiler)

;; Model 29 & Model 48 (`inv_CompiledMakeFallbackWhenStale`, `inv_CompiledMakeFreshSound`):
;; use native compiled `:std/make` and `:std/build-config` only when their compiled
;; artifacts and shared bundle exist and are strictly fresh against every core `.ssi`
;; and bootstrap source they depend on. Compare core `.ssi` and bootstrap sources against
;; the compiled `libgerbil-std.o1` bundle and `make.scm` freshness markers (NOT `make.ssi`,
;; whose mtime is intentionally preserved by Model 32's interface early-cutoff when
;; `make.ss`'s interface is unchanged after a core rebuild!).
(def (compiled-make-fresh? srcdir libdir)
  (let* ((make-ssi  (path-expand "std/make.ssi" libdir))
         (make-scm  (path-expand "std/make.scm" libdir))
         (make-0    (path-expand "std/make~0.scm" libdir))
         (make-1    (path-expand "std/make~1.scm" libdir))
         (cfg-ssi   (path-expand "std/build-config.ssi" libdir))
         (cfg-scm   (path-expand "std/build-config.scm" libdir))
         (cfg-0     (path-expand "std/build-config~0.scm" libdir))
         (cfg-1     (path-expand "std/build-config~1.scm" libdir))
         (nurs-ssi  (path-expand "std/sync/nursery.ssi" libdir))
         (nurs-scm  (path-expand "std/sync/nursery.scm" libdir))
         (nurs-0    (path-expand "std/sync/nursery~0.scm" libdir))
         (nurs-1    (path-expand "std/sync/nursery~1.scm" libdir))
         (bundle    (path-expand "libgerbil-std.o1" libdir))
         (std0      (path-expand "libgerbil-std0.o1" libdir))
         (std0-ref  (if (file-exists? std0) std0 bundle))
         (fresh-ref (if (and (file-exists? std0) (file-exists? bundle) (file-newer? std0 bundle))
                      std0 bundle)))
    (and (file-exists? make-ssi)
         (file-exists? make-scm)
         (file-exists? cfg-ssi)
         (file-exists? cfg-scm)
         (file-exists? nurs-ssi)
         (file-exists? nurs-scm)
         (file-exists? bundle)
         (file-exists? std0)
         (not (file-newer? make-ssi fresh-ref))
         (not (file-newer? make-scm fresh-ref))
         (not (and (file-exists? make-0) (file-newer? make-0 std0-ref)))
         (not (and (file-exists? make-1) (file-newer? make-1 bundle)))
         (not (file-newer? cfg-ssi fresh-ref))
         (not (file-newer? cfg-scm fresh-ref))
         (not (and (file-exists? cfg-0) (file-newer? cfg-0 std0-ref)))
         (not (and (file-exists? cfg-1) (file-newer? cfg-1 bundle)))
         (not (file-newer? nurs-ssi fresh-ref))
         (not (file-newer? nurs-scm fresh-ref))
         (not (and (file-exists? nurs-0) (file-newer? nurs-0 std0-ref)))
         (not (and (file-exists? nurs-1) (file-newer? nurs-1 bundle)))
         (not (ormap (lambda (rel)
                       (let (core-ssi (path-expand rel libdir))
                         (and (file-exists? core-ssi)
                              (file-newer? core-ssi bundle))))
                     '("gerbil/core.ssi"
                       "gerbil/runtime.ssi"
                       "gerbil/expander.ssi"
                       "gerbil/compiler.ssi"
                       "gerbil/compiler/base.ssi"
                       "gerbil/compiler/driver.ssi")))
         (not (ormap (lambda (rel)
                       (let (src (path-expand rel srcdir))
                         (and (file-exists? src)
                              (or (file-newer? src fresh-ref)
                                  (file-newer? src make-scm)))))
                     '("make.ss"
                       "build-config.ss"
                       "build-features.ss"
                       "sync/nursery.ss"
                       "sync/completion.ss"
                       "sync/channel.ss"
                       "sync/atomic.ss"
                       "sync/mutex-guard.ss"
                       "sync/threads.ss"))))))

(def (build-stdlib)
  (def srcdir (path-normalize (path-directory (this-source-file))))
  (def libdir (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
  (def fast? (compiled-make-fresh? srcdir libdir))

  (let (gambit-sharp
        (path-expand "lib/_gambit#.scm"
                     (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
    (eval `(begin-foreign (include ,gambit-sharp))))

  ;; Use compiled :std/make from `libdir` BEFORE adding `srcdir` to load-path
  ;; (avoiding ~2.9s source expansion on incremental stdlib builds); fall back
  ;; to source bootstrap when stale or cold.
  (if fast?
    (begin
      (gx#import-module (path-expand "build-std-fast.ss" srcdir) #t #t)
      ((eval 'std/build-std-fast#build)
       srcdir: srcdir libdir: libdir
       debug: (if (getenv "GERBIL_BUILD_DEBUG" #f) #t 'loc)
       target: (string->symbol (getenv "GERBIL_BUILD_TARGET" "C"))))
    (begin
      (add-load-path! srcdir)
      (gx#import-module "build-std.ss" #t #t)
      ((eval 'std/build-std#build)
       srcdir: srcdir libdir: libdir
       debug: (if (getenv "GERBIL_BUILD_DEBUG" #f) #t 'loc)
       target: (string->symbol (getenv "GERBIL_BUILD_TARGET" "C"))))))

(match (cddr (command-line))
  (["--emit-native" path]
   (call-with-compilation-output path build-stdlib))
  (["--compile-native" path]
   (execute-compilation-output path))
  (else (build-stdlib)))
