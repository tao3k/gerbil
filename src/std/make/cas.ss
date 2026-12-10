;;; -*- Gerbil -*-
;;; © Gerbil Contributors
;;; ContentAddressedStore Facade: re-exports the modular `:std/make/cas/*`
;;; architecture (store, remote, stat-index, and build-stage hooks).

(import :std/make/cas/store
        :std/make/cas/remote
        :std/make/cas/stat-index
        :std/make/cas/hooks
        :std/make/cas/snapshot)
(export
  CasDigestMismatchError CasDigestMismatchError?
  CasMissingBlobError CasMissingBlobError?
  CasManifest CasManifest?
  CasManifest-action-key
  CasManifest-outputs
  CasManifest-meta
  CasHttpRemote CasHttpRemote?
  make-cas-http-remote
  CasHttpRemote-base-url
  CasStore CasStore?
  CasLease CasLease?
  cas-disabled-by-env?
  default-cas-dir
  cas-auto-gc-max-bytes
  cas-maybe-auto-gc!
  open-cas-store
  cas-store-root
  cas-store-remote
  cas-blob-path
  cas-manifest-path
  cas-has-blob?
  cas-put-bytes!
  cas-put-file!
  cas-get-bytes
  cas-entry-inline?
  cas-entry-bytes
  cas-publish-manifest!
  cas-lookup-manifest
  cas-materialize-file!
  cas-materialize-entry!
  cas-materialize-manifest!
  cas-acquire-lease!
  cas-lease-pin!
  cas-release-lease!
  cas-with-lease
  cas-list-manifests
  cas-push-manifest!
  cas-pull-manifest!
  cas-sync-push!
  cas-sync-pull!
  cas-gc!
  cas-stats
  cas-sha256-bytes
  cas-sha256-file
  cas-extract-c-linker-info
  cas-scm-has-c-include?
  cas-scm-has-c-ffi?
  cas-parse-cc-depfile
  cas-default-exe-abi-sig
  cas-make-exe-obj-cache-hook
  cas-stage0-non-hermetic?
  cas-make-stage0-cache-hook
  cas-make-bundle-link-cache-hook
  cas-make-pkg-snapshot-hook
  pkg-snapshot-cas-stats
  pkg-snapshot-reset-stats!
  cas-file-stat-sig
  cas-stat-cache-lookup
  cas-stat-cache-put!
  cas-stat-cache-flush!
  cas-with-module-commit-lock!
  cas-validate-manifest-outputs!
  cas-l1-file-digest-matches?
  cas-record-o1-provenance!
  cas-verify-o1-provenance?)
