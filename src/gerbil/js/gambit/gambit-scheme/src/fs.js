// A file system in memory, for running gerbil in the browser.
//
// It implements the part of the nodejs fs API that gambit's runtime uses, which
// looks for it in _os_fs. Callbacks are called synchronously; gambit allows it.

const _os_buffer = { Buffer: { from: (arrayBuffer) => new Uint8Array(arrayBuffer) } };

const _os_fs = (function () {
  let nextIno = 1;
  const directory = (mode) => ({ mode, ino: nextIno++ });
  const files = new Map();              // path -> { data: Uint8Array, size, mode, ino }
  const dirs = new Map([['/', directory(0o755)], ['/tmp', directory(0o1777)]]);
  const fds = new Map();                // fd -> { file, pos, append }
  const constants = { O_RDONLY: 0, O_WRONLY: 1, O_RDWR: 2, O_CREAT: 0o100, O_EXCL: 0o200,
                      O_TRUNC: 0o1000, O_APPEND: 0o2000 };
  const umask = 0o022;
  let nextFd = 3;

  // node's fs or undefined: the files there can be read here too, but not changed
  const disk = typeof _os_disk === 'undefined' ? undefined : _os_disk;

  function fail(code, path) {
    const err = new Error(code + ': ' + path);
    err.code = code;
    return err;
  }

  function normalize(path) {
    const parts = [];
    for (const part of path.split('/')) {
      if (part === '..') parts.pop();
      else if (part !== '' && part !== '.') parts.push(part);
    }
    return '/' + parts.join('/');
  }

  const dirname = (path) => path.slice(0, path.lastIndexOf('/')) || '/';

  function findFile(path) {
    const file = files.get(path);
    if (file || !disk?.statSync(path, { throwIfNoEntry: false })?.isFile()) return file;
    const data = disk.readFileSync(path);
    return { data, size: data.length };
  }

  const isDirectory = (path) =>
    dirs.has(path) || !!disk?.statSync(path, { throwIfNoEntry: false })?.isDirectory();

  // Unix sockets are always on the disk
  function diskSocket(path) {
    const stat = files.has(path) ? undefined : disk?.statSync(path, { throwIfNoEntry: false });
    return stat?.isSocket() ? stat : undefined;
  }

  // create a file and its parent directories
  function addFile(path, contents) {
    path = normalize(path);
    for (let dir = dirname(path); !dirs.has(dir); dir = dirname(dir)) dirs.set(dir, directory(0o755));
    const data = new TextEncoder().encode(contents);
    const { mode = 0o644, ino = nextIno++ } = files.get(path) ?? {};
    files.set(path, { data, size: data.length, mode, ino });
  }

  function statSync(path) {
    path = normalize(path);
    const socket = diskSocket(path);
    if (socket) return socket;
    const file = findFile(path);
    if (!file && !isDirectory(path)) throw fail('ENOENT', path);
    const no = () => false;
    const { mode = file ? 0o644 : 0o755, ino = 0 } = file ?? dirs.get(path) ?? {};
    return {
      dev: 0, ino, mode, nlink: 1, uid: 0, gid: 0,
      size: file ? file.size : 0,
      isFile: () => !!file, isDirectory: () => !file,
      isCharacterDevice: no, isBlockDevice: no, isFIFO: no, isSymbolicLink: no, isSocket: no
    };
  }

  // the number for flags like 'wx+'
  function flagBits(flags = 'r') {
    if (typeof flags === 'number') return flags;
    const { O_RDWR, O_WRONLY, O_CREAT, O_EXCL, O_TRUNC, O_APPEND } = constants;
    const access = flags.includes('+') ? O_RDWR : flags[0] === 'r' ? 0 : O_WRONLY;
    const create = { w: O_CREAT | O_TRUNC, a: O_CREAT | O_APPEND }[flags[0]] ?? 0;
    return access | create | (flags.includes('x') ? O_EXCL : 0);
  }

  function openSync(path, flags, mode) {
    path = normalize(path);
    flags = flagBits(flags ?? undefined);
    let file = findFile(path);
    if (isDirectory(path)) {
      // only to sync or to lock it
      if (flags & (constants.O_WRONLY | constants.O_RDWR | constants.O_CREAT)) throw fail('EISDIR', path);
      const fd = nextFd++;
      fds.set(fd, { file: { data: new Uint8Array(0), size: 0, directory: path }, pos: 0, append: false });
      return fd;
    }
    if (file && flags & constants.O_CREAT && flags & constants.O_EXCL) throw fail('EEXIST', path);
    if (!file && !(flags & constants.O_CREAT && isDirectory(dirname(path)))) {
      throw fail('ENOENT', path);
    }
    if (!file) file = { data: new Uint8Array(256), size: 0, mode: (mode ?? 0o666) & ~umask, ino: nextIno++ };
    else if (flags & constants.O_TRUNC) resize(file, 0);
    if (flags & (constants.O_WRONLY | constants.O_RDWR)) files.set(path, file);
    const fd = nextFd++;
    fds.set(fd, { file, pos: 0, append: !!(flags & constants.O_APPEND) });
    return fd;
  }

  function findFd(fd) {
    const entry = fds.get(fd);
    if (!entry) throw fail('EBADF', fd);
    return entry;
  }

  function readSync(fd, buffer, offset, length, position) {
    const entry = findFd(fd);
    const { file } = entry;
    if (file.directory) throw fail('EISDIR', file.directory);
    const pos = Math.min(position ?? entry.pos, file.size);
    const end = Math.min(pos + length, file.size);
    buffer.set(file.data.subarray(pos, end), offset);
    if (position == null) entry.pos = end;
    return end - pos;
  }

  function resize(file, size) {
    if (size > file.data.length) {
      const data = new Uint8Array(2 * size);
      data.set(file.data);
      file.data = data;
    }
    if (size < file.size) file.data.fill(0, size, file.size);
    file.size = size;
  }

  function write(fd, buffer, offset, length, position, callback) {
    call(callback, () => {
      const entry = findFd(fd);
      const { file } = entry;
      const pos = entry.append ? file.size : position ?? entry.pos;
      const end = pos + length;
      if (end > file.size) resize(file, end);
      file.data.set(buffer.subarray(offset, offset + length), pos);
      if (position == null) entry.pos = end;
      return length;
    });
  }

  // through write, which can be replaced to get the output of a program
  function writeSync(fd, buffer, offset, length, position) {
    let result;
    this.write(fd, buffer, offset, length, position, (error, written) => {
      if (error) throw error;
      result = written;
    });
    return result;
  }

  function closeSync(fd) {
    findFd(fd).file.locks?.delete(fd);
    fds.delete(fd);
  }

  // Not in node: flock(2), without waiting. Nobody else can see these files, so this is enough.
  function flockSync(fd, operation) {
    const { file } = findFd(fd), LOCK_EX = 2, LOCK_UN = 8, mode = operation & 3;
    const locks = file.locks ??= new Map();              // fd -> mode
    if (operation & LOCK_UN) { locks.delete(fd); return; }
    for (const [other, held] of locks) {
      if (other !== fd && (mode === LOCK_EX || held === LOCK_EX)) throw fail('EAGAIN', fd);
    }
    locks.set(fd, mode);
  }

  const fsyncSync = (fd) => { findFd(fd); };
  const ftruncateSync = (fd, size = 0) => resize(findFd(fd).file, size);
  const fstatSync = (fd) => {
    const { file } = findFd(fd);
    return { size: file.size, isFile: () => !file.directory, isDirectory: () => !!file.directory };
  };

  function call(callback, run) {
    let result;
    try { result = run(); } catch (error) { return callback(error); }
    callback(null, result);
  }
  const open = (path, flags, mode, callback) => call(callback, () => openSync(path, flags, mode));
  const read = (fd, buffer, offset, length, position, callback) =>
    call(callback, () => readSync(fd, buffer, offset, length, position));
  const close = (fd, callback) => call(callback, () => closeSync(fd));

  function children(path) {
    path = normalize(path);
    if (!isDirectory(path)) throw fail(findFile(path) ? 'ENOTDIR' : 'ENOENT', path);
    const prefix = path === '/' ? '/' : path + '/';
    const names = [...files.keys(), ...dirs.keys()]
      .filter((p) => p !== '/' && p.startsWith(prefix) && !p.slice(prefix.length).includes('/'))
      .map((p) => p.slice(prefix.length));
    if (!dirs.has(path) || disk?.existsSync(path)) names.push(...disk.readdirSync(path));
    return [...new Set(names)];
  }

  // node also takes the mode in an object of options
  function mkdirSync(path, mode = 0o777) {
    if (typeof mode === 'object') mode = mode?.mode ?? 0o777;
    path = normalize(path);
    if (files.has(path) || dirs.has(path)) throw fail('EEXIST', path);
    if (!dirs.has(dirname(path))) throw fail('ENOENT', path);
    dirs.set(path, directory(mode & ~umask));
  }

  function chmodSync(path, mode) {
    path = normalize(path);
    const entry = files.get(path) ?? dirs.get(path);
    if (!entry) throw fail('ENOENT', path);
    entry.mode = mode;
  }

  function rmdirSync(path) {
    if (children(path).length > 0) throw fail('ENOTEMPTY', path);
    dirs.delete(normalize(path));
  }

  function unlinkSync(path) {
    path = normalize(path);
    if (diskSocket(path)) disk.unlinkSync(path);
    else if (!files.delete(path)) throw fail('ENOENT', path);
  }

  function renameSync(from, to) {
    from = normalize(from);
    to = normalize(to);
    const file = files.get(from);
    if (!file && !dirs.has(from)) throw fail('ENOENT', from);
    if (!dirs.has(dirname(to))) throw fail('ENOENT', to);
    if (from === to) return;
    if (file) {
      if (dirs.has(to)) throw fail('EISDIR', to);
      files.delete(from);
      files.set(to, file);
      return;
    }
    if (to.startsWith(from + '/')) throw fail('EINVAL', to);
    if (files.has(to)) throw fail('ENOTDIR', to);
    if (dirs.has(to) && children(to).length > 0) throw fail('ENOTEMPTY', to);
    for (const entries of [files, dirs]) {
      for (const [path, entry] of [...entries]) {
        if (path !== from && !path.startsWith(from + '/')) continue;
        entries.delete(path);
        entries.set(to + path.slice(from.length), entry);
      }
    }
  }

  function realpathSync(path) {
    if (!existsSync(path)) throw fail('ENOENT', path);
    return normalize(path);
  }

  // these are for the editor
  const existsSync = (path) => !!findFile(normalize(path)) || isDirectory(normalize(path));
  const writeFileSync = addFile;
  function readFileSync(path) {
    const file = findFile(normalize(path));
    if (!file) throw fail('ENOENT', path);
    return new TextDecoder().decode(file.data.subarray(0, file.size));
  }

  return { addFile, realpathSync, existsSync, readFileSync, writeFileSync,
           statSync, lstatSync: statSync, open, read, write, close, constants,
           openSync, readSync, writeSync, closeSync, fsyncSync, ftruncateSync, fstatSync,
           readdirSync: children, mkdirSync, rmdirSync, unlinkSync, renameSync, chmodSync,
           flockSync };
})();
