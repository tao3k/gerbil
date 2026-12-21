// Sockets for socket.ss and sockopt.ss, with node's net, dgram and dns, which bun and deno have too.
// Browsers don't have these, and connect through a proxy; see useProxy and socket-proxy.js.
// This is a function of the devices of device.js, Gerbil's file system and socket-proxy.js. The
// functions are like the system calls, and return a number below 0 for an error. An address is its
// family, port and bytes; the bytes of a unix socket are its path.
(devices, files, sockets) => {
  const builtin = (name) => globalThis.process?.getBuiltinModule?.(name);
  const AF_UNIX = 1, AF_INET = 2, AF_INET6 = 10, SOCK_STREAM = 1, SOCK_DGRAM = 2;
  // as in error.ss
  const ERRNO = { EPERM: 1, ENOENT: 2, EBADF: 9, EACCES: 13, EEXIST: 17, EINVAL: 22, EMFILE: 24, EPIPE: 32,
                  EAGAIN: 35, EINPROGRESS: 36, ENOPROTOOPT: 42, EAFNOSUPPORT: 47, EADDRINUSE: 48,
                  EADDRNOTAVAIL: 49, ENETDOWN: 50, ENETUNREACH: 51, ECONNABORTED: 53, ECONNRESET: 54,
                  ENOTCONN: 57, ETIMEDOUT: 60, ECONNREFUSED: 61, EHOSTUNREACH: 65, ENOSYS: 78 };
  const { EBADF, EINVAL, EPIPE, EAGAIN, EINPROGRESS, ENOPROTOOPT, EAFNOSUPPORT, ENOTCONN, ENOSYS } = ERRNO;
  const errno = (exn) => ERRNO[exn?.code] ?? 5;            // EIO

  const hostOf = (family, bytes) => {
    if (family === AF_INET) return bytes.join('.');
    const groups = [];
    for (let i = 0; i < 16; i += 2) groups.push((bytes[i] << 8 | bytes[i + 1]).toString(16));
    return groups.join(':');
  };
  const bytesOf = (host) => {
    if (!host.includes(':')) return Uint8Array.from(host.split('.'), Number);
    // 1::2%eth0 and ::ffff:1.2.3.4
    const groups = (text) => text.split(':').filter(Boolean).flatMap((group) => {
      if (group.includes('.')) return group.split('.').map(Number);
      const n = parseInt(group, 16);
      return [n >> 8, n & 255];
    });
    const [left, right] = host.split('%')[0].split('::').map(groups);
    return right ? Uint8Array.from([...left, ...Array(16 - left.length - right.length).fill(0), ...right])
      : Uint8Array.from(left);
  };
  const path = (bytes) => {
    const end = bytes.indexOf(0);
    return new TextDecoder().decode(end < 0 ? bytes : bytes.subarray(0, end));
  };
  const utf8 = (text) => new TextEncoder().encode(text);
  // an address for net
  const place = ({ family, port, bytes }) =>
    family === AF_UNIX ? { path: path(bytes) } : { host: hostOf(family, bytes), port };
  const makeAddress = (domain, host, port) =>
    domain === AF_UNIX ? [AF_UNIX, 0, utf8(host ?? '')]
      : host === undefined ? [domain, 0, new Uint8Array(domain === AF_INET ? 4 : 16)]
        : [host.includes(':') ? AF_INET6 : AF_INET, port, bytesOf(host)];

  // The proxy gets the names of hosts and looks them up itself, because it only connects to some.
  // Here a name has an address that means nothing, in 198.18.0.0/15, which no host has.
  let proxy;
  const names = [];
  const addressOf = (name) => {
    let n = names.indexOf(name);
    if (n < 0) n = names.push(name) - 1;
    return Uint8Array.of(198, 18 + (n >> 16 & 1), n >> 8 & 255, n & 255);
  };
  const nameOf = ([a, b, c, d]) => a === 198 && (b === 18 || b === 19) ? names[(b - 18) << 16 | c << 8 | d] : undefined;
  const proxied = ({ family, port, bytes }) => {
    const address = hostOf(family, bytes);
    return sockets.connect({ ...proxy, address, port, host: (bytes.length === 4 && nameOf(bytes)) || address });
  };

  const find = (fd) => devices.get(fd) ?? {};
  // get the error, once
  const takeError = (s) => { const error = s.error; s.error = 0; return error; };
  const fail = (s, exn) => { s.error = errno(exn); devices.wake(s); };

  // Streams. A socket is paused while there are chunks, except TLS in deno 2.9, which then never has
  // the event end.
  const useSocket = (s, socket) => {
    const data = (chunk) => {
      if (s.ended) return;                                 // after shutdown
      if (!(socket.encrypted && globalThis.Deno)) socket.pause();
      s.chunks.push(chunk);
      devices.wake(s);
    };
    const end = () => { s.ended = true; devices.wake(s); };
    s.socket = socket;
    s.events = {
      connect() { s.connected = true; setOptions(s); devices.wake(s); },
      data, end,
      drain() { s.full = false; devices.wake(s); },
      error(exn) { s.reason = exn; fail(s, exn); },
      close() { s.down = true; end(); },
    };
    for (const [name, listener] of Object.entries(s.events)) socket.on(name, listener);
    // When a write fails, node destroys the socket, and its stream drops what it reads after that.
    // That loses what the peer sent before it closed and node hadn't read yet. The system keeps it,
    // so only stop writing, and read on until the end.
    const destroy = socket.destroy;
    socket.destroy = function (exn) {
      if (exn?.syscall !== 'write' || s.socket !== socket || s.detached || s.ended) return destroy.call(this, exn);
      if (this._readableState) this._readableState.errored = null;
      s.reason = exn; s.down = true; devices.wake(s);
      return this;
    };
  };
  // node deletes the file of a Unix socket, the system doesn't. Keep it if Gerbil can see it: the
  // files in memory may be without those of the disk, and then no program could delete it.
  const closeServer = (server, local) => {
    const fs = local.family === AF_UNIX && builtin('fs');
    const file = fs && path(local.bytes), kept = `${file}.${process.pid}~`;
    let linked = false;
    try {
      if (fs && files.statSync(file)) { fs.linkSync(file, kept); linked = true; }
    } catch { /* it has no file */ }
    server.close();
    if (linked) fs.renameSync(kept, file);
  };
  const stream = {
    ready(output) {
      if (this.detached) return false;
      if (this.attached || this.error) return true;
      if (this.server) return this.accepted.length > 0;
      if (output) return this.down || this.connected && !this.full;
      return this.chunks.length > 0 || this.ended;
    },
    close() {
      const { server, accepted, socket } = this;
      if (server) closeServer(server, this.local);
      accepted.forEach((other) => other.destroy());
      if (!socket) return;
      // node can crash when TLS is in the middle of something
      if (this.detached) { setTimeout(() => socket.destroy()); return; }
      // send the rest first
      if (!this.connected || this.down || socket.writableFinished) socket.destroy();
      else socket.end(() => socket.destroy());
    },
  };
  const datagram = {
    ready(output) { return output || this.error > 0 || this.messages.length > 0; },
    close() { this.udp?.close(); },
  };
  const useUdp = (s) => {
    if (s.udp) return s.udp;
    s.udp = builtin('dgram').createSocket({ type: s.domain === AF_INET ? 'udp4' : 'udp6',
                                            reuseAddr: s.options.has('1 2') });
    return s.udp.on('listening', () => { s.bound = true; setOptions(s); })
      .on('error', (exn) => { fail(s, exn); })
      // like the system, forget messages that nobody reads
      .on('message', (data, from) => { if (s.messages.length < 1024) s.messages.push({ data, from }); devices.wake(s); });
  };
  const sent = (s) => (exn) => { if (exn && !s.closed) fail(s, exn); };

  // Options by level and name, with the numbers of linux. Buffer sizes only have an effect on
  // datagram sockets.
  const int = (bytes) => bytes[0] | bytes[1] << 8 | bytes[2] << 16 | bytes[3] << 24;
  const membership = (action) => (s, value) => {
    if (s.domain === AF_INET) {
      const local = hostOf(AF_INET, value.subarray(4, 8));
      s.udp?.[action](hostOf(AF_INET, value.subarray(0, 4)), local === '0.0.0.0' ? undefined : local);
    } else {
      const index = int(value.subarray(16));
      s.udp?.[action](hostOf(AF_INET6, value.subarray(0, 16)), index ? `::%${index}` : undefined);
    }
  };
  const keepAlive = (s) => {
    s.socket?.setKeepAlive(int(s.options.get('1 9') ?? [0]) !== 0, 1000 * int(s.options.get('6 4') ?? [0, 0, 0, 0]));
  };
  const nothing = () => {};
  const OPTIONS = {
    '1 2': nothing,                                        // SO_REUSEADDR, when it is bound
    '1 6': (s, value) => s.udp?.setBroadcast(int(value) !== 0),
    '1 7': (s, value) => s.udp?.setSendBufferSize(int(value)),
    '1 8': (s, value) => s.udp?.setRecvBufferSize(int(value)),
    '1 9': keepAlive, '6 4': keepAlive,
    '1 15': nothing,                                       // SO_REUSEPORT, when it listens
    '6 1': (s, value) => s.socket?.setNoDelay(int(value) !== 0),
    '0 2': (s, value) => s.udp?.setTTL(int(value)), '41 16': (s, value) => s.udp?.setTTL(int(value)),
    '0 33': (s, value) => s.udp?.setMulticastTTL(int(value)), '41 18': (s, value) => s.udp?.setMulticastTTL(int(value)),
    '0 34': (s, value) => s.udp?.setMulticastLoopback(int(value) !== 0),
    '41 19': (s, value) => s.udp?.setMulticastLoopback(int(value) !== 0),
    '0 35': membership('addMembership'), '41 20': membership('addMembership'),
    '0 36': membership('dropMembership'), '41 21': membership('dropMembership'),
    '41 26': nothing,                                      // IPV6_V6ONLY, when it listens
  };
  const setOption = (s, name, value) => {
    try { OPTIONS[name](s, value); return 0; } catch (exn) { return -errno(exn); }
  };
  // those that were set before the socket could have them
  const setOptions = (s) => { for (const [name, value] of s.options) setOption(s, name, value); };

  return {
    // url is false to connect directly
    useProxy(url, token) { proxy = url ? { url, token: token || '' } : undefined; return 0; },
    socket(domain, type, protocol) {
      type &= 15;                                          // without SOCK_NONBLOCK and SOCK_CLOEXEC
      if (!builtin('net') && !(proxy && type === SOCK_STREAM && domain !== AF_UNIX)) return -ENOSYS;
      if (![AF_UNIX, AF_INET, AF_INET6].includes(domain)) return -EAFNOSUPPORT;
      const state = { domain, type, protocol, options: new Map(), error: 0 };
      if (type === SOCK_STREAM) return devices.add({ ...stream, ...state, accepted: [], chunks: [], connected: false, ended: false, full: false, down: false });
      if (type === SOCK_DGRAM && domain !== AF_UNIX) return devices.add({ ...datagram, ...state, messages: [] });
      return -EINVAL;
    },

    // => a promise
    bind(fd, family, port, bytes) {
      const s = find(fd);
      s.local = { family, port, bytes };
      if (s.type === SOCK_STREAM) return 0;                // when it listens or connects
      return new Promise((resolve) => {
        const udp = useUdp(s), failed = (exn) => { s.error = 0; resolve(-errno(exn)); };
        udp.once('error', failed);
        udp.bind({ address: hostOf(family, bytes), port }, () => { udp.off('error', failed); resolve(0); });
      });
    },
    listen(fd, backlog) {
      const s = find(fd);
      if (s.type !== SOCK_STREAM || !s.local) return -EINVAL;
      if (!builtin('net')) return -ENOSYS;
      return new Promise((resolve) => {
        s.server = builtin('net').createServer({ allowHalfOpen: true }, (socket) => {
          s.accepted.push(socket);
          socket.on('error', nothing);
          devices.wake(s);
        });
        s.server.on('error', (exn) => { resolve(-errno(exn)); if (s.listening) fail(s, exn); });
        const set = (name) => int(s.options.get(name) ?? [0]) !== 0;
        s.server.listen({ ...place(s.local), backlog, ...set('1 15') && { reusePort: true },
                          ...s.domain === AF_INET6 && { ipv6Only: set('41 26') } },
                        () => { s.listening = true; resolve(0); });
      });
    },
    accept(fd) {
      const s = find(fd);
      if (!s.server) return -EINVAL;
      const socket = s.accepted.shift();
      if (!socket) return s.error ? -takeError(s) : -EAGAIN;
      const other = this.socket(s.domain, s.type, s.protocol), connection = find(other);
      connection.connected = true;
      useSocket(connection, socket);
      return other;
    },
    connect(fd, family, port, bytes) {
      const s = find(fd), to = { family, port, bytes };
      if (s.type === SOCK_DGRAM) {
        return new Promise((resolve) => {
          const udp = useUdp(s), { host } = place(to);
          if (s.peer) udp.disconnect();
          udp.connect(port, host, (exn) => { if (!exn) s.peer = to; s.error = 0; resolve(exn ? -errno(exn) : 0); });
        });
      }
      if (s.socket) return -EINPROGRESS;
      const local = s.local && s.domain !== AF_UNIX ? { localAddress: place(s.local).host, localPort: s.local.port } : {};
      try {
        useSocket(s, proxy && s.domain !== AF_UNIX ? proxied(to)
          : builtin('net').connect({ ...place(to), ...local, allowHalfOpen: true }));
      } catch (exn) { return -errno(exn); }
      if (s.domain !== AF_UNIX) return -EINPROGRESS;
      return new Promise((resolve) => {                     // at once, for system calls
        s.socket.once('connect', () => resolve(0));
        s.socket.once('error', () => resolve(-takeError(s)));
        s.socket.once('close', () => resolve(-ENOTCONN));
      });
    },

    recv(fd, output, start, count) {
      const s = find(fd);
      if (s.type === SOCK_DGRAM) return this.recvfrom(fd, output, start, count);
      if (!s.socket) return -ENOTCONN;
      if (count === 0) return 0;
      if (s.chunks.length > 0) {
        const [chunk] = s.chunks, part = chunk.subarray(0, count);
        output.set(part, start);
        if (part.length < chunk.length) s.chunks[0] = chunk.subarray(count); else s.chunks.shift();
        if (s.chunks.length === 0 && !s.ended) s.socket.resume();
        return part.length;
      }
      if (s.error) return -takeError(s);
      return s.ended ? 0 : -EAGAIN;
    },
    send(fd, input, start, count) {
      const s = find(fd);
      if (s.error) return -takeError(s);
      if (s.type === SOCK_DGRAM) {
        if (!s.peer) return -ENOTCONN;
        s.udp.send(input.slice(start, start + count), sent(s));
        return count;
      }
      if (!s.socket) return -ENOTCONN;
      if (s.down || s.socket.writableEnded) return -EPIPE;
      if (!s.connected || s.full) return -EAGAIN;
      count = Math.min(count, 65536);
      s.full = !s.socket.write(input.slice(start, start + count));       // a copy
      return count;
    },
    sendto(fd, input, start, count, family, port, bytes) {
      const s = find(fd);
      if (s.type !== SOCK_DGRAM) return this.send(fd, input, start, count);
      if (s.error) return -takeError(s);
      try {
        useUdp(s).send(input.slice(start, start + count), port, hostOf(family, bytes), sent(s));
      } catch (exn) { return -errno(exn); }
      return count;
    },
    // the sender is in s.sender for getname
    recvfrom(fd, output, start, count) {
      const s = find(fd);
      if (s.type !== SOCK_DGRAM) return this.recv(fd, output, start, count);
      if (s.messages.length === 0) return s.error ? -takeError(s) : -EAGAIN;
      const { data, from } = s.messages.shift(), part = data.subarray(0, count);
      output.set(part, start);
      s.sender = makeAddress(s.domain, from.address, from.port);
      return part.length;
    },

    // For TLS, which takes the socket of a stream and gives another. Until then it is never ready,
    // and then it is until TLS calls settle.
    detach(fd) {
      const s = find(fd), { socket, events, chunks } = s;
      if (!socket || s.detached) return undefined;
      socket.pause();
      for (const [name, listener] of Object.entries(events)) socket.off(name, listener);
      socket.on('error', nothing);
      for (const chunk of chunks.reverse()) socket.unshift(chunk);
      Object.assign(s, { detached: true, chunks: [] });
      return socket;
    },
    attach(fd, socket) {
      const s = find(fd);
      if (s.closed !== false) { socket.destroy(); return; }
      Object.assign(s, { detached: false, attached: true, ended: false, full: false });
      useSocket(s, socket);
      setOptions(s);
      devices.wake(s);
    },
    settle(fd) { find(fd).attached = false; },
    // why the last operation failed
    reason: (fd) => find(fd).reason,

    // how: 0 to read, 1 to write, 2 both
    shutdown(fd, how) {
      const s = find(fd);
      if (how !== 0 && s.connected && !s.socket.writableEnded) s.socket.end();
      if (how !== 1) { s.ended = true; s.chunks = []; s.socket?.resume(); devices.wake(s); }
      return 0;
    },
    // => [family, port, bytes] or an error
    getname(fd, which) {
      const s = find(fd), { socket, udp, domain } = s;
      if (s.domain === undefined) return -EBADF;
      if (which === 'sender') return s.sender;
      if (which === 'remote') {
        if (s.peer) return [s.peer.family, s.peer.port, s.peer.bytes];
        if (!s.connected) return -ENOTCONN;
        return makeAddress(domain, domain === AF_UNIX ? '' : socket.remoteAddress, socket.remotePort);
      }
      if (s.local && (domain === AF_UNIX || s.type === SOCK_STREAM && !s.server)) return [s.local.family, s.local.port, s.local.bytes];
      if (s.server || udp && s.bound) {
        const { address, port } = (s.server ?? udp).address();
        return makeAddress(domain, address, port);
      }
      return makeAddress(domain, domain === AF_UNIX ? '' : socket?.localAddress, socket?.localPort);
    },
    // value has the 4 bytes of a number, or a struct
    getsockopt(fd, level, name, value) {
      const s = find(fd), key = `${level} ${name}`;
      const number = { '1 3': s.type, '1 4': s.error, '1 38': s.protocol, '1 39': s.domain }[key];
      if (number === undefined && !(key in OPTIONS)) return -ENOPROTOOPT;
      if (key === '1 4') s.error = 0;
      if (number === undefined) value.set(s.options.get(key) ?? new Uint8Array(value.length));
      else for (let i = 0; i < 4; i++) value[i] = number >> 8 * i;
      return 0;
    },
    setsockopt(fd, level, name, value) {
      const s = find(fd), key = `${level} ${name}`;
      if (!(key in OPTIONS)) return -ENOPROTOOPT;
      s.options.set(key, value.slice());
      return s.connected || s.bound ? setOption(s, key, value) : 0;
    },

    // => the bytes of each address of a host, or a message for an error
    async lookup(host) {
      if (proxy) return [/^[\d.]+$|:/.test(host) ? bytesOf(host) : addressOf(host)];
      const dns = builtin('dns');
      if (!dns) return 'there is no network here without a socket proxy';
      try {
        // The resolver uses any of these, so only give the kind that the system prefers: the others
        // often can't be reached.
        const addresses = await dns.promises.lookup(host, { all: true });
        return addresses.filter(({ family }) => family === addresses[0].family).map(({ address }) => bytesOf(address));
      } catch (exn) { return exn.message; }
    },
  };
}
