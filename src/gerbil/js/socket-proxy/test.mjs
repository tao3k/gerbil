// The proxy with a client that speaks its messages. ../test/proxy.mjs tests it with Gerbil.
import assert from 'node:assert/strict';
import net from 'node:net';
import { after, before, test } from 'node:test';
import { WebSocket } from 'ws';
import { createProxy, hashToken, isPublic } from './proxy.js';

const token = 'secret', users = { someone: hashToken(token) };
const listen = (server) => new Promise((resolve) => server.listen(0, '127.0.0.1', () => resolve(server.address().port)));
let echo, echoPort, flood, floodPort, sent = 0;
const proxies = [];

// send messages, one when the last was answered, and get the answers until it closes
async function talk(config, ...messages) {
  const proxy = createProxy({ users, log() {}, ...config });
  proxies.push(proxy);
  const ws = new WebSocket(`ws://127.0.0.1:${await listen(proxy)}`, { origin: 'https://page.example' }), answers = [];
  const next = () => { const message = messages.shift(); if (message) ws.send(typeof message === 'string' ? Buffer.from(message) : JSON.stringify(message)); };
  ws.on('open', next);
  ws.on('message', (data, isBinary) => { answers.push(isBinary ? String(data) : JSON.parse(data)); next(); });
  return new Promise((resolve) => { ws.on('close', () => resolve(answers)); ws.on('error', (exn) => resolve([exn.message])); });
}

before(async () => {
  echo = net.createServer((socket) => socket.pipe(socket)).on('error', () => {});
  flood = net.createServer((socket) => {
    const write = () => { while (!socket.destroyed && socket.write(Buffer.alloc(65536), () => { sent += 65536; })); };
    socket.on('drain', write).on('error', () => {});
    write();
  });
  [echoPort, floodPort] = [await listen(echo), await listen(flood)];
});
after(() => { for (const server of [echo, flood, ...proxies]) { server.close(); server.closeAllConnections?.(); } });

test('data goes both ways, and the end too', async () => {
  const allow = [`127.0.0.1:${echoPort}`];
  assert.deepEqual(await talk({ allow }, { token, host: '127.0.0.1', port: echoPort }, 'hello', { end: true }),
                   [{ open: true }, 'hello', { end: true }]);
});

const refused = (name, code, config, first) => test(name, async () => {
  const answers = await talk({ allow: [`localhost:${echoPort}`, '*.example.com:443'], ...config }, { token, host: 'localhost', port: echoPort, ...first });
  assert.equal(answers.length, 1);
  assert.equal(answers[0].error, code, JSON.stringify(answers));
});
refused('a wrong token', 'EACCES', {}, { token: 'guess' });
refused('no token', 'EACCES', {}, { token: undefined });
refused('another host', 'EACCES', {}, { host: 'example.org' });
refused('another port', 'EACCES', {}, { port: 22 });
refused('the address of an allowed host', 'EACCES', {}, { host: '127.0.0.1' });
refused('only the end of a name', 'EACCES', {}, { host: 'badexample.com', port: 443 });
refused('a wildcard is not for the domain itself', 'EACCES', {}, { host: 'example.com', port: 443 });
refused('an allowed name with a private address', 'EACCES', {});
refused('strange values', 'EINVAL', {}, { port: '80' });

test('a name with a private address, when the configuration allows it', async () => {
  assert.deepEqual(await talk({ allow: [`localhost:${echoPort}`], private: true }, { token, host: 'LOCALHOST.', port: echoPort }, { end: true }),
                   [{ open: true }, { end: true }]);
});
test('a question about a token', async () => {
  assert.deepEqual(await talk({ allow: ['a.example:1'] }, { token }), [{ user: 'someone' }]);
  assert.equal((await talk({ allow: ['a.example:1'] }, { token: 'guess' }))[0].error, 'EACCES');
});
test('data before the login', async () => {
  assert.equal((await talk({ allow: ['a.example:1'] }, 'hello'))[0].error, 'EINVAL');
});
test('pages from elsewhere', async () => {
  assert.match((await talk({ allow: ['a.example:1'], origins: ['https://other.example'] }, {}))[0], /401/);
});
test('the number of connections', async () => {
  assert.equal((await talk({ allow: [`127.0.0.1:${echoPort}`], connections: 0 }, { token, host: '127.0.0.1', port: echoPort }))[0].error, 'EMFILE');
});
test('a client that does not read gets only a part', async () => {
  const proxy = createProxy({ users, allow: [`127.0.0.1:${floodPort}`], log() {} });
  proxies.push(proxy);
  const ws = new WebSocket(`ws://127.0.0.1:${await listen(proxy)}`);
  let got = 0;
  ws.on('open', () => ws.send(JSON.stringify({ token, host: '127.0.0.1', port: floodPort })));
  ws.on('message', (data, isBinary) => { if (isBinary) got += data.length; });
  await new Promise((resolve) => setTimeout(resolve, 1000));
  assert.ok(got >= 2 ** 20 && got < 2 ** 21, `${got} bytes`);
  ws.terminate();
});

test('configurations that allow too much or nothing', () => {
  for (const allow of [[], ['*:443'], ['*.com:443'], ['a.*.com:443'], ['example.com']]) {
    assert.throws(() => createProxy({ users, allow }), undefined, String(allow));
  }
  assert.throws(() => createProxy({ users: {}, allow: ['a.example:1'] }));
  assert.throws(() => createProxy({ users: { someone: token }, allow: ['a.example:1'] }));
});
test('public addresses', () => {
  for (const address of ['1.1.1.1', '172.15.0.1', '2606:4700::1111']) assert.equal(isPublic(address), true, address);
  for (const address of ['127.0.0.1', '10.1.2.3', '169.254.169.254', '172.31.0.1', '192.168.1.1', '100.64.0.1', '0.0.0.0',
                         '::1', '::', 'fe80::1', 'fd00::1', '::ffff:127.0.0.1', '64:ff9b::7f00:1', '2002:7f00:1::', 'name']) {
    assert.equal(isPublic(address), false, address);
  }
});
