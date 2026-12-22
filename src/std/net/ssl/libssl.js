// TLS for libssl.ss, with node's tls, which bun and deno have too.
// This is a function of the sockets of os/socket.js. The results are like those of libssl.ss in C:
// a number above 0, WAIT, or [result, code, message] for an error. Files are read by libssl.ss, as
// only Gerbil knows where they are.
(sockets) => {
  const builtin = (name) => globalThis.process?.getBuiltinModule?.(name);
  const WAIT = -1, ERROR_SSL = 1, ERROR_SYSCALL = 5, EAGAIN = 35;
  const VERSIONS = { 0x301: 'TLSv1', 0x302: 'TLSv1.1', 0x303: 'TLSv1.2', 0x304: 'TLSv1.3' };
  // the system's errors have the name of the system call
  const failure = (exn) => [-1, exn?.syscall ? ERROR_SYSCALL : ERROR_SSL, exn?.message ?? 'the connection was closed'];

  // Certificates. This makes one for an Ed25519 key that signs itself.
  const der = (tag, ...parts) => {
    const body = parts.flatMap((part) => [...part]), n = body.length;
    return [tag, ...n < 128 ? [n] : n < 256 ? [0x81, n] : [0x82, n >> 8, n & 255], ...body];
  };
  const sequence = (...parts) => der(0x30, ...parts);
  const ED25519 = sequence([0x06, 3, 0x2b, 0x65, 0x70]);
  const time = (date) => {
    const digits = date.toISOString().replace(/\.\d+|[-:T]/g, ''), short = date.getUTCFullYear() < 2050;
    return der(short ? 0x17 : 0x18, new TextEncoder().encode(short ? digits.slice(2) : digits));
  };
  const makeCertificate = ({ secret, public: point }, hostname) => {
    const crypto = builtin('crypto');
    const key = crypto.createPrivateKey({ format: 'der', type: 'pkcs8',
      key: Buffer.from(sequence([2, 1, 0], ED25519, der(4, der(4, secret)))) });
    const name = sequence(...[[3, 0x0c, hostname], [6, 0x13, 'UN'], [10, 0x0c, 'Mighty Gerbils'], [7, 0x0c, 'Internet']]
      .map(([id, tag, text]) => der(0x31, sequence([0x06, 3, 0x55, 4, id], der(tag, new TextEncoder().encode(text))))));
    const now = Date.now();
    const body = sequence([2, 1, 1], ED25519, name, sequence(time(new Date(now)), time(new Date(now + 36500 * 864e5))),
                          name, sequence(ED25519, der(3, [0], point)));
    const certificate = sequence(body, ED25519, der(3, [0], crypto.sign(null, Buffer.from(body), key)));
    return { key: key.export({ format: 'pem', type: 'pkcs8' }),
             cert: `-----BEGIN CERTIFICATE-----\n${Buffer.from(certificate).toString('base64').replace(/.{64}/g, '$&\n')}\n-----END CERTIFICATE-----\n` };
  };
  const certificateOf = (socket) => {
    const { raw } = socket.getPeerCertificate();
    return raw && new (builtin('crypto').X509Certificate)(raw);
  };
  // => a message when it isn't a valid certificate that signs itself, for host unless that is undefined
  const checkSelfSigned = (socket, host) => {
    const certificate = certificateOf(socket), now = Date.now();
    if (!certificate) return 'the peer has no certificate';
    if (certificate.subject !== certificate.issuer || !certificate.verify(certificate.publicKey)) return 'the certificate is not self-signed';
    if (now < Date.parse(certificate.validFrom) || now > Date.parse(certificate.validTo)) return 'the certificate is not valid now';
    return host === undefined ? undefined : builtin('tls').checkServerIdentity(host, socket.getPeerCertificate())?.message;
  };

  // => undefined for an error, with the message in stderr, like in C
  const attempt = (make) => {
    try { return { context: make() }; } catch (exn) { console.error(exn.message); return undefined; }
  };

  // Start, and later tell if it is done
  const handshake = (ssl, start) => {
    if (ssl.state === undefined) {
      const socket = sockets.detach(ssl.fd);
      if (!socket) return [-1, ERROR_SYSCALL, 'the socket is not connected'];
      const finish = (result, secure) => {
        if (ssl.state !== WAIT) return;
        ssl.state = result;
        if (secure) ssl.socket = secure;
        sockets.attach(ssl.fd, secure ?? socket);
      };
      const failed = (exn, secure) => {
        finish(failure(exn));
        secure?.destroy();
        setTimeout(() => socket.destroy());             // node can crash when it is at once
      };
      ssl.state = WAIT;
      socket.once('close', () => failed());
      try { start(socket, finish, failed); } catch (exn) { failed(exn); }
    }
    if (ssl.state !== WAIT) sockets.settle(ssl.fd);
    return ssl.state;
  };
  const check = (ssl, secure, host, finish, failed) => {
    const message = ssl.options.selfSigned && checkSelfSigned(secure, host);
    if (message) failed(new Error(message), secure); else finish(1, secure);
  };
  const result = (ssl, n) => n >= 0 ? n : n === -EAGAIN ? WAIT : failure(sockets.reason(ssl.fd) ?? { syscall: true, message: `error ${-n}` });

  return {
    client: (version, secure) => ({ context: { minVersion: VERSIONS[version], rejectUnauthorized: secure } }),
    server: (cert, key, version) => attempt(() => {
      const context = { cert, key, minVersion: VERSIONS[version] };
      builtin('tls').createSecureContext(context);
      return context;
    }),
    mutual: (ca, cert, key) => attempt(() => {
      const context = { cert, key, ca, minVersion: 'TLSv1.2', requestCert: true, rejectUnauthorized: true };
      builtin('tls').createSecureContext(context);
      return context;
    }),
    selfSigned: (key, hostname) => attempt(() => ({
      ...makeCertificate(key, hostname), minVersion: 'TLSv1.3', requestCert: true, rejectUnauthorized: false, selfSigned: true })),

    make: ({ context }) => ({ ssl: true, options: context }),
    connect: (ssl) => handshake(ssl, (socket, finish, failed) => {
      const { host } = ssl, { selfSigned, ...options } = ssl.options;
      if (socket.secure) {                                 // the proxy does it, see os/socket-proxy.js
        if (options.cert) throw new Error('the socket proxy cannot use a certificate of the client');
        socket.secure({ host, ...options }).then(() => finish(1, socket), failed);
        return;
      }
      const isName = host && !builtin('net').isIP(host);
      const secure = builtin('tls').connect({ ...options, socket, host, ...isName && { servername: host } });
      secure.on('error', (exn) => failed(exn, secure)).once('secureConnect', () => check(ssl, secure, host, finish, failed));
    }),
    accept: (ssl) => handshake(ssl, (socket, finish, failed) => {
      const { selfSigned, ...options } = ssl.options;
      // a server that doesn't listen does the checks
      builtin('tls').createServer({ ...options, allowHalfOpen: true })
        .on('tlsClientError', failed)
        .on('secureConnection', (secure) => {
          secure.on('error', () => {});
          check(ssl, secure, undefined, finish, failed);
        })
        .emit('connection', socket);
    }),
    read: (ssl, output, start, end) => result(ssl, sockets.recv(ssl.fd, output, start, end - start)),
    write: (ssl, input, start, end) => result(ssl, sockets.send(ssl.fd, input, start, end - start)),
    shutdown(ssl) { ssl.socket?.end(); return 1; },

    certificate: (ssl) => ssl.socket && !ssl.socket.secure ? certificateOf(ssl.socket) : undefined,
    readCertificate: (bytes) => {
      try { return new (builtin('crypto').X509Certificate)(bytes); } catch (exn) { console.error(exn.message); return undefined; }
    },
    // => the bytes of an Ed25519 key, or undefined for other keys
    publicKey: ({ publicKey }) =>
      publicKey.asymmetricKeyType === 'ed25519' ? new Uint8Array(publicKey.export({ format: 'der', type: 'spki' }).subarray(-32)) : undefined,
    commonName: ({ subject }) => /^CN=(.*)$/m.exec(subject)?.[1],
    uris: ({ subjectAltName }) => subjectAltName?.split(', ').filter((name) => name.startsWith('URI:'))
      .map((name) => `${name.slice(4)},`).join('') || undefined,
  };
}
