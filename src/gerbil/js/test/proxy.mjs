// Sockets through ../socket-proxy: node proxy.mjs [node] [chromium] [firefox]
// It needs the dist of gerbil-scheme and the program openssl. CHROMIUM=<path> and FIREFOX=<path>
// are the browsers.
import { execFileSync, spawn } from 'node:child_process';
import { createHash, randomBytes } from 'node:crypto';
import fs from 'node:fs';
import http from 'node:http';
import https from 'node:https';
import net from 'node:net';
import os from 'node:os';
import path from 'node:path';
import tls from 'node:tls';
import { createProxy, hashToken } from '../socket-proxy/proxy.js';
import { runCases } from './proxy-cases.js';

const js = path.resolve(import.meta.dirname, '..');
const temporary = fs.mkdtempSync(path.join(os.tmpdir(), 'gerbil-proxy-'));
const inTemporary = (name) => path.join(temporary, name);
const listen = (server) => new Promise((resolve) => server.listen(0, '127.0.0.1', () => resolve(server.address().port)));

execFileSync('openssl', ['req', '-x509', '-newkey', 'ec', '-pkeyopt', 'ec_paramgen_curve:prime256v1', '-nodes', '-days', '2',
  '-subj', '/CN=localhost', '-addext', 'subjectAltName=DNS:localhost', '-keyout', inTemporary('key'), '-out', inTemporary('cert')],
             { stdio: 'ignore' });
const key = fs.readFileSync(inTemporary('key')), cert = fs.readFileSync(inTemporary('cert'));
const data = randomBytes(5e6), hash = createHash('sha256').update(data).digest('hex');
const quiet = (listener) => (socket) => { socket.on('error', () => {}); listener(socket); };
const hello = (request, response) => response.end('hello');
const ports = {
  download: await listen(net.createServer(quiet((socket) => socket.end(data)))),
  echo: await listen(net.createServer({ allowHalfOpen: true }, quiet((socket) => socket.pipe(socket)))),
  silent: await listen(net.createServer(quiet((socket) => socket.resume()))),
  tls: await listen(tls.createServer({ key, cert }, quiet((socket) => socket.once('data', () => socket.end(data))))),
  http: await listen(http.createServer(hello)),
  https: await listen(https.createServer({ key, cert }, hello)),
};
const unused = net.createServer();
ports.nobody = await listen(unused);
unused.close();

const token = randomBytes(32).toString('base64url');
const proxy = createProxy({ users: { test: hashToken(token) }, allow: ['localhost:*'], private: true, ca: cert, log() {} });
const settings = { url: `ws://127.0.0.1:${await listen(proxy)}`, token, ports, hash };

// a page that runs the cases and sends back the results
let report;
const page = `<!doctype html><meta charset="utf-8"><title>test</title>
<script type="importmap">{ "imports": {
  "gambit-scheme": "/gambit/gambit-scheme/dist/index.js", "gambit-scheme/module": "/gambit/gambit-scheme/dist/module.js"
} }</script>
<script type="module">
const send = (results) => fetch('/results', { method: 'POST', body: JSON.stringify(results) });
try {
  const { createGerbil } = await import('/gerbil-scheme/dist/index.js');
  const { runCases } = await import('/test/proxy-cases.js');
  await send(await runCases(createGerbil, ${JSON.stringify(settings)}));
} catch (exn) { await send([['the page', String(exn.stack ?? exn)]]); }
</script>`;
const site = await listen(http.createServer(async (request, response) => {
  const { pathname } = new URL(request.url, 'http://localhost');
  if (pathname === '/results') {
    let text = '';
    for await (const chunk of request) text += chunk;
    response.end();
    report(JSON.parse(text));
  } else if (pathname === '/') {
    response.setHeader('content-type', 'text/html').end(page);
  } else {
    const file = path.join(js, path.normalize(pathname));
    if (!fs.existsSync(file)) { response.writeHead(404).end(); return; }
    response.setHeader('content-type', file.endsWith('.js') ? 'text/javascript' : 'application/octet-stream');
    fs.createReadStream(file).pipe(response);
  }
}));
async function browse(name) {
  const profile = fs.mkdtempSync(inTemporary(`${name}-`)), url = `http://127.0.0.1:${site}/`;
  const [command, args] = name === 'firefox' ? [process.env.FIREFOX ?? 'firefox', ['--headless', '--no-remote', '--profile', profile, url]]
    : [process.env.CHROMIUM ?? 'chromium', ['--headless=new', `--user-data-dir=${profile}`, '--no-first-run', '--disable-gpu',
                                            '--disable-extensions', '--password-store=basic', url]];
  const results = new Promise((resolve) => { report = resolve; });
  const child = spawn(command, args, { stdio: 'ignore', detached: true });
  const failed = new Promise((resolve) => {
    child.on('error', (exn) => resolve([['start', exn.message]]));
    setTimeout(resolve, 240000, [['the page', 'it did not end']]);
  });
  try { return await Promise.race([results, failed]); } finally {
    try { process.kill(-child.pid, 'SIGKILL'); } catch { /* it has ended */ }
  }
}

let failures = 0;
for (const name of process.argv.length > 2 ? process.argv.slice(2) : ['node']) {
  const results = name === 'node'
    ? await runCases((await import('../gerbil-scheme/dist/index.js')).createGerbil, settings) : await browse(name);
  for (const [test, problem] of results) {                 // without a problem it is undefined, or null from a page
    console.log(problem == null ? `ok   ${name}: ${test}`
      : `FAIL ${name}: ${test}\n     ${problem.replace(/\n/g, '\n     ')}`);
    if (problem != null) failures++;
  }
}
console.log(failures ? `${failures} FAILED` : 'all passed');
setTimeout(() => {
  fs.rmSync(temporary, { recursive: true, force: true, maxRetries: 5 });
  process.exit(failures ? 1 : 0);
}, 500);
