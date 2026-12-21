// A proxy for sockets over a WebSocket, for os/socket-proxy.js of :std. Each WebSocket is one
// connection. The README has the messages and the configuration.
import { createHash, timingSafeEqual } from 'node:crypto';
import dns from 'node:dns';
import http from 'node:http';
import net from 'node:net';
import tls from 'node:tls';
import { WebSocketServer } from 'ws';

const WINDOW = 2 ** 20;                                    // bytes the client may have unread
const VERSIONS = ['TLSv1', 'TLSv1.1', 'TLSv1.2', 'TLSv1.3'];
const refuse = (code, message) => Object.assign(new Error(message), { code });
export const hashToken = (token) => createHash('sha256').update(token).digest('hex');

// The addresses of the public internet. A host on the list may have another one, by mistake or
// on purpose, and must not lead into the network of the proxy.
const reserved = new net.BlockList();
for (const range of ['0.0.0.0/8', '10.0.0.0/8', '100.64.0.0/10', '127.0.0.0/8', '169.254.0.0/16', '172.16.0.0/12',
                     '192.0.0.0/24', '192.0.2.0/24', '192.88.99.0/24', '192.168.0.0/16', '198.18.0.0/15',
                     '198.51.100.0/24', '203.0.113.0/24', '224.0.0.0/4', '240.0.0.0/4']) {
  const [address, bits] = range.split('/');
  reserved.addSubnet(address, Number(bits), 'ipv4');
}
const global6 = new net.BlockList(), reserved6 = new net.BlockList();
global6.addSubnet('2000::', 3, 'ipv6');
for (const [address, bits] of [['2001::', 23], ['2001:db8::', 32], ['2002::', 16], ['3fff::', 20]]) {
  reserved6.addSubnet(address, bits, 'ipv6');
}
export const isPublic = (address) =>
  net.isIP(address) === 4 ? !reserved.check(address, 'ipv4')
    : net.isIP(address) === 6 && global6.check(address, 'ipv6') && !reserved6.check(address, 'ipv6');

// one way to write each host
const normalize = (host) => {
  host = host.toLowerCase().replace(/^\[(.*)\]$/, '$1');
  if (net.isIP(host) === 6) return new URL(`http://[${host.split('%')[0]}]`).hostname.slice(1, -1);
  return host.replace(/\.$/, '');
};

// "example.com:443", "*.example.com:443", "[::1]:80" or "example.com:*"
function parseRule(rule) {
  const [, host, port] = /^(.+):(\d+|\*)$/.exec(rule) ?? [];
  if (!host) throw new Error(`"${rule}" needs a host and a port`);
  const wild = host.startsWith('*.'), name = normalize(wild ? host.slice(2) : host);
  if (name.includes('*') || wild && !name.includes('.')) throw new Error(`"${rule}" allows too much`);
  return (otherHost, otherPort) => (port === '*' || Number(port) === otherPort) &&
    (wild ? !net.isIP(otherHost) && otherHost.endsWith(`.${name}`) : otherHost === name);
}

/**
 * @param {object} config
 * @param {Record<string, string>} config.users the SHA-256 of the token of each user, in hex
 * @param {string[]} config.allow the hosts and ports to connect to
 * @param {string[]} [config.origins] the pages that can use the proxy, such as https://example.com
 * @param {boolean} [config.private] also connect when a name on the list has a private address
 * @param {number} [config.connections] the most for each user
 * @param {string} [config.ca] certificates to trust instead of node's
 * @param {(text: string) => void} [config.log]
 * @returns {http.Server}
 */
export function createProxy({ users, allow, origins, private: allowPrivate = false, connections = 64, ca, log = console.log }) {
  if (!Object.keys(users ?? {}).length) throw new Error('the proxy needs users');
  if (!allow?.length) throw new Error('the proxy needs a list of allowed hosts');
  const tokens = Object.entries(users).map(([user, hash]) => {
    if (!/^[0-9a-f]{64}$/i.test(hash)) throw new Error(`the token of ${user} has to be a SHA-256 in hex`);
    return [user, Buffer.from(hash, 'hex')];
  });
  const rules = allow.map(parseRule), open = new Map();
  let waiting = 0;                                         // those without a login yet

  const login = (token) => {
    const hash = createHash('sha256').update(String(token)).digest();
    let found;
    for (const [user, other] of tokens) if (timingSafeEqual(hash, other)) found = user;
    return found;
  };
  // the check is on the address that the connection uses, so that it can't change in between
  const lookup = (host, options, callback) => dns.lookup(host, { ...options, all: true }, (exn, addresses) => {
    if (exn) { callback(exn); return; }
    const usable = allowPrivate ? addresses : addresses.filter(({ address }) => isPublic(address));
    if (!usable.length) callback(refuse('EACCES', `${host} has a private address`));
    else if (options.all) callback(null, usable);
    else callback(null, usable[0].address, usable[0].family);
  });

  const server = http.createServer((request, response) => { response.writeHead(426).end('This is a WebSocket\n'); });
  const sockets = new WebSocketServer({
    server, maxPayload: 2 ** 20, perMessageDeflate: false,
    verifyClient: ({ origin }) => waiting < 256 && (!origins || origins.includes(origin)),
  });
  // closing the server ends the connections
  server.on('close', () => sockets.close());

  sockets.on('connection', (ws) => {
    let socket, user, unread = 0, upgrading = false, isWaiting = true;
    const send = (message) => { if (ws.readyState === ws.OPEN) ws.send(JSON.stringify(message)); };
    // read from the host while the client reads, and don't trust it: look at our buffer too
    const flow = () => {
      if (unread >= WINDOW || ws.bufferedAmount >= WINDOW) socket.pause(); else socket.resume();
    };
    const close = () => { ws.resume(); ws.close(); };      // a paused one can't close
    const fail = (exn) => {
      send({ error: exn.code ?? 'EIO', message: exn.message });
      close();
      socket?.destroy();
    };
    const timer = setTimeout(() => fail(refuse('ETIMEDOUT', 'no login')), 10000);
    waiting++;
    const loggedIn = () => { if (isWaiting) { isWaiting = false; clearTimeout(timer); waiting--; } };

    const use = (next) => {
      socket = next;
      socket.on('data', (data) => {
        unread += data.length;
        if (ws.readyState === ws.OPEN) ws.send(data, () => { if (!socket.destroyed) flow(); });
        flow();
      });
      socket.on('end', () => send({ end: true }));
      socket.on('drain', () => ws.resume());
      socket.on('error', fail);
      socket.on('close', close);
    };
    const start = ({ token, host, port }) => {
      const name = login(token);
      if (!name) throw refuse('EACCES', 'the socket proxy does not know this token');
      loggedIn();
      if (host === undefined) { send({ user: name }); close(); return; }        // only a question
      if (typeof host !== 'string' || !Number.isInteger(port)) throw refuse('EINVAL', 'a host and a port are needed');
      host = normalize(host);
      if (!rules.some((rule) => rule(host, port))) {
        log(`${name} refused ${JSON.stringify(host)} ${port}`);
        throw refuse('EACCES', `the socket proxy does not allow ${host}:${port}`);
      }
      if ((open.get(name) ?? 0) >= connections) throw refuse('EMFILE', 'too many connections');
      user = name;
      open.set(user, (open.get(user) ?? 0) + 1);
      log(`${user} connects to ${host}:${port}`);
      use(net.connect({ host, port, lookup, allowHalfOpen: true, noDelay: true }));
      socket.setTimeout(30000, () => { if (socket.connecting) fail(refuse('ETIMEDOUT', `${host}:${port} does not answer`)); });
      socket.once('connect', () => { socket.setTimeout(0); socket.setKeepAlive(true, 60000); send({ open: true }); });
    };
    const startTls = ({ host, minVersion, rejectUnauthorized }) => {
      if (upgrading || socket.connecting) throw refuse('EINVAL', 'TLS cannot start now');
      upgrading = true;
      const plain = socket;
      for (const name of ['data', 'end', 'drain', 'error', 'close']) plain.removeAllListeners(name);
      plain.on('error', () => {});
      const name = typeof host === 'string' ? host : undefined;
      use(tls.connect({ socket: plain, host: name, ca, ...name && !net.isIP(name) && { servername: name },
                        minVersion: VERSIONS.includes(minVersion) ? minVersion : 'TLSv1.2',
                        rejectUnauthorized: rejectUnauthorized !== false }));
      socket.once('secureConnect', () => send({ tls: true }));
    };

    ws.on('message', (data, isBinary) => {
      try {
        if (isBinary) {
          if (!socket || socket.connecting) throw refuse('EINVAL', 'there is no connection yet');
          if (!socket.writableEnded && !socket.write(data)) ws.pause();
          return;
        }
        const message = JSON.parse(data);
        if (!socket) start(message);
        else if (message.ack > 0) { unread = Math.max(0, unread - message.ack); flow(); }
        else if (message.end) socket.end();
        else if (message.tls) startTls(message.tls);
      } catch (exn) { fail(exn); }
    });
    ws.on('error', () => {});
    ws.on('close', () => {
      loggedIn();
      if (user) open.set(user, open.get(user) - 1);
      if (!socket || socket.destroyed) return;
      // what the client has sent still arrives
      socket.resume();
      socket.end();
      setTimeout(() => socket.destroy(), 10000).unref();
    });
  });
  return server;
}
