#!/usr/bin/env node
// gerbil-socket-proxy <config.json> starts the proxy, and gerbil-socket-proxy token makes a token
import { randomBytes } from 'node:crypto';
import fs from 'node:fs';
import { createProxy, hashToken } from './proxy.js';

const [argument] = process.argv.slice(2);
if (argument === 'token') {
  const token = randomBytes(32).toString('base64url');
  console.log(`token for the user:   ${token}\nhash for the config:  ${hashToken(token)}`);
} else if (argument) {
  const { host = '127.0.0.1', port = 8030, ...config } = JSON.parse(fs.readFileSync(argument, 'utf8'));
  createProxy(config).listen(port, host, () => console.log(`listening on ${host}:${port}`));
} else {
  console.error('usage: gerbil-socket-proxy <config.json>\n       gerbil-socket-proxy token');
  process.exit(1);
}
