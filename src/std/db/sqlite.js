// The functions of sqlite-driver.ss, with the official build of SQLite for WebAssembly, from the
// package @sqlite.org/sqlite-wasm. It is synchronous after load. A pointer is { ptr }.
// This is a function of the files of Gerbil, like fs in node, where it keeps the databases. Only
// the connections of one Gerbil lock a database; other processes can't see that it is in use.
(fs) => {
  let capi, wasm, loading, vfs;

  // The files, for the VFS of SQLite
  const open = new Map();                                  // sqlite3_file -> { fd, path, lock, ... }
  const others = (file) => [...open.values()].filter((other) => other !== file && other.path === file.path);
  const NONE = 0, SHARED = 1, RESERVED = 2, PENDING = 3, EXCLUSIVE = 4;
  const bytesAt = (address, size) => wasm.heap8u().subarray(Number(address), Number(address) + size);
  const attempt = (error, f) => { try { return f() ?? 0; } catch { return error; } };
  const exists = (path) => { try { fs.statSync(path); return true; } catch { return false; } };

  const fileMethods = {
    xClose(id) {
      const file = open.get(id);
      open.delete(id);
      return attempt(capi.SQLITE_IOERR_CLOSE, () => {
        fs.closeSync(file.fd);
        if (file.temporary) fs.unlinkSync(file.path);
      });
    },
    xRead: (id, address, size, offset) => attempt(capi.SQLITE_IOERR_READ, () => {
      const bytes = new Uint8Array(size), { fd } = open.get(id);
      let count = 0;
      for (let n; count < size && (n = fs.readSync(fd, bytes, count, size - count, Number(offset) + count)) > 0;) count += n;
      bytesAt(address, size).set(bytes);                   // zeros after the end
      return count < size ? capi.SQLITE_IOERR_SHORT_READ : 0;
    }),
    xWrite: (id, address, size, offset) => attempt(capi.SQLITE_IOERR_WRITE, () => {
      const bytes = bytesAt(address, size).slice(), { fd } = open.get(id);
      for (let count = 0; count < size;) count += fs.writeSync(fd, bytes, count, size - count, Number(offset) + count);
    }),
    xTruncate: (id, size) => attempt(capi.SQLITE_IOERR_TRUNCATE, () => fs.ftruncateSync(open.get(id).fd, Number(size))),
    xSync: (id) => attempt(capi.SQLITE_IOERR_FSYNC, () => fs.fsyncSync(open.get(id).fd)),
    xFileSize: (id, address) => attempt(capi.SQLITE_IOERR_FSTAT, () => {
      wasm.poke64(address, BigInt(fs.fstatSync(open.get(id).fd).size));
    }),
    // see sqlite3.c for what the locks mean
    xLock(id, lock) {
      const file = open.get(id), highest = Math.max(NONE, ...others(file).map((other) => other.lock));
      if (file.lock >= lock) return 0;
      if (lock === SHARED ? highest >= PENDING : highest >= RESERVED) return capi.SQLITE_BUSY;
      if (lock === EXCLUSIVE && highest >= SHARED) { file.lock = PENDING; return capi.SQLITE_BUSY; }
      file.lock = lock;
      return 0;
    },
    xUnlock(id, lock) {
      const file = open.get(id);
      file.lock = Math.min(file.lock, lock);
      return 0;
    },
    xCheckReservedLock(id, address) {
      const file = open.get(id);
      wasm.poke32(address, [file, ...others(file)].some((other) => other.lock >= RESERVED) ? 1 : 0);
      return 0;
    },
    xFileControl: () => capi.SQLITE_NOTFOUND,
    xSectorSize: () => 4096,
    xDeviceCharacteristics: () => 0,
  };
  const vfsMethods = {
    xOpen: (pVfs, name, id, flags, flagsAddress) => attempt(capi.SQLITE_CANTOPEN, () => {
      const { O_RDONLY, O_RDWR, O_CREAT, O_EXCL } = fs.constants;
      const path = name ? wasm.cstrToJs(name) : `/tmp/sqlite-${Math.random().toString(36).slice(2)}`;
      let fd;
      if (flags & capi.SQLITE_OPEN_READWRITE) {
        try {
          fd = fs.openSync(path, O_RDWR | (flags & capi.SQLITE_OPEN_CREATE ? O_CREAT : 0) |
                                 (flags & capi.SQLITE_OPEN_EXCLUSIVE ? O_EXCL : 0), 0o644);
        } catch (exn) {
          if (!['EACCES', 'EPERM', 'EROFS'].includes(exn.code) || !exists(path)) throw exn;
          flags = flags & ~(capi.SQLITE_OPEN_READWRITE | capi.SQLITE_OPEN_CREATE) | capi.SQLITE_OPEN_READONLY;
        }
      }
      fd ??= fs.openSync(path, O_RDONLY);
      open.set(id, { fd, path, lock: NONE, temporary: (flags & capi.SQLITE_OPEN_DELETEONCLOSE) !== 0 });
      const file = new capi.sqlite3_file(id);
      file.$pMethods = vfs.io.pointer;
      file.dispose();
      if (flagsAddress) wasm.poke32(flagsAddress, flags);
    }),
    xDelete: (pVfs, name) => attempt(capi.SQLITE_IOERR_DELETE, () => {
      const path = wasm.cstrToJs(name);
      if (!exists(path)) return capi.SQLITE_IOERR_DELETE_NOENT;
      fs.unlinkSync(path);
    }),
    xAccess(pVfs, name, flags, address) {
      wasm.poke32(address, exists(wasm.cstrToJs(name)) ? 1 : 0);
      return 0;
    },
    xFullPathname: (pVfs, name, size, address) =>
      wasm.cstrncpy(address, name, size) < size ? 0 : capi.SQLITE_CANTOPEN,
    xCurrentTime(pVfs, address) { wasm.poke(address, 2440587.5 + Date.now() / 864e5, 'double'); return 0; },
    xCurrentTimeInt64(pVfs, address) { wasm.poke(address, 210866760000000 + Date.now(), 'i64'); return 0; },
    xGetLastError: () => 0,
  };
  const install = (sqlite) => {
    ({ capi, wasm } = sqlite);
    let name = 'gerbil';
    while (capi.sqlite3_vfs_find(name)) name += "'";       // of another Gerbil
    const io = new capi.sqlite3_io_methods(), struct = new capi.sqlite3_vfs();
    const standard = new capi.sqlite3_vfs(capi.sqlite3_vfs_find(null));
    io.$iVersion = 1;                                      // without shared memory, so no WAL
    struct.$iVersion = 2;
    struct.$szOsFile = capi.sqlite3_file.structInfo.sizeof;
    struct.$mxPathname = 1024;
    struct.$xRandomness = standard.$xRandomness;
    struct.$xSleep = standard.$xSleep;
    standard.dispose();
    vfs = { name, io, struct };
    sqlite.vfs.installVfs({ io: { struct: io, methods: fileMethods },
                            vfs: { struct, methods: vfsMethods, name } });
  };

  const text = (string) => string ?? false;
  // call f with the address of a pointer, and put the pointer in target
  const output = (target, f) => {
    const stack = wasm.pstack.pointer;
    try {
      const address = wasm.pstack.alloc(8);
      wasm.pokePtr(address, 0);
      const result = f(address);
      target.ptr = wasm.peekPtr(address);
      return result;
    } finally { wasm.pstack.restore(stack); }
  };
  return {
    // => a promise, of false or a message for an error
    load: () => loading ??= import('@sqlite.org/sqlite-wasm')
      .then((module) => module.default())
      .then((sqlite) => { install(sqlite); return false; })
      .catch((exn) => { loading = undefined; return `${exn?.message ?? exn}`; }),
    errstr: (code) => capi.sqlite3_errstr(code),
    errmsg: ({ ptr }) => capi.sqlite3_errmsg(ptr),

    // a failed open leaves its handle, if there is one, for the message; the caller closes it
    open: (target, path, flags) =>
      output(target, (address) => capi.sqlite3_open_v2(path, address, flags, vfs.name)),
    close: ({ ptr }) => capi.sqlite3_close_v2(ptr),
    prepare: (target, { ptr }, sql, flags) =>
      output(target, (address) => capi.sqlite3_prepare_v3(ptr, sql, -1, flags, address, null)),
    finalize: ({ ptr }) => capi.sqlite3_finalize(ptr),
    step: ({ ptr }) => capi.sqlite3_step(ptr),
    reset: ({ ptr }) => capi.sqlite3_reset(ptr),
    readonly: ({ ptr }) => capi.sqlite3_stmt_readonly(ptr) !== 0,
    busy: ({ ptr }) => capi.sqlite3_stmt_busy(ptr) !== 0,

    // a 64 bit integer is a string, as numbers in JavaScript aren't exact
    bindInt64: ({ ptr }, i, digits) => capi.sqlite3_bind_int64(ptr, i, BigInt(digits)),
    bindInt: ({ ptr }, i, n) => capi.sqlite3_bind_int(ptr, i, n),
    bindDouble: ({ ptr }, i, x) => capi.sqlite3_bind_double(ptr, i, x),
    bindNull: ({ ptr }, i) => capi.sqlite3_bind_null(ptr, i),
    bindText: ({ ptr }, i, string) => capi.sqlite3_bind_text(ptr, i, string, -1, capi.SQLITE_TRANSIENT),
    // an empty blob isn't null
    bindBlob: ({ ptr }, i, bytes) => bytes.length === 0 ? capi.sqlite3_bind_zeroblob(ptr, i, 0)
      : capi.sqlite3_bind_blob(ptr, i, bytes, bytes.length, capi.SQLITE_TRANSIENT),
    bindZeroblob: ({ ptr }, i, size) => capi.sqlite3_bind_zeroblob(ptr, i, size),
    parameterCount: ({ ptr }) => capi.sqlite3_bind_parameter_count(ptr),
    clearBindings: ({ ptr }) => capi.sqlite3_clear_bindings(ptr),

    columnCount: ({ ptr }) => capi.sqlite3_column_count(ptr),
    dataCount: ({ ptr }) => capi.sqlite3_data_count(ptr),
    columnName: ({ ptr }, i) => text(capi.sqlite3_column_name(ptr, i)),
    columnDecltype: ({ ptr }, i) => text(capi.sqlite3_column_decltype(ptr, i)),
    columnType: ({ ptr }, i) => capi.sqlite3_column_type(ptr, i),
    columnBytes: ({ ptr }, i) => capi.sqlite3_column_bytes(ptr, i),
    columnBlob({ ptr }, i, bytes) {
      // the size after the blob, so that it counts the blob's bytes; copy at most bytes.length
      const address = Number(capi.sqlite3_column_blob(ptr, i));
      const count = Math.min(capi.sqlite3_column_bytes(ptr, i), bytes.length);
      if (address === 0 || count <= 0) return;
      bytes.set(wasm.heap8u().subarray(address, address + count));
    },
    columnText: ({ ptr }, i) => text(capi.sqlite3_column_text(ptr, i)),
    columnInt: ({ ptr }, i) => capi.sqlite3_column_int(ptr, i),
    columnInt64: ({ ptr }, i) => `${capi.sqlite3_column_int64(ptr, i)}`,
    columnDouble: ({ ptr }, i) => capi.sqlite3_column_double(ptr, i),
  };
}
