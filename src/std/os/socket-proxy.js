// Sockets over a WebSocket to the proxy of gerbil/js/socket-proxy, for browsers.
// connect({ url, token, host, port, address }) gives an object with the part of node's net.Socket
// that socket.js uses, and secure(options), which starts TLS in the proxy. See the README of the
// proxy for the messages.
(() => {
  const FULL = 2 ** 20, ACK = 2 ** 18;
  const error = (code, message) => Object.assign(new Error(message), { code });
  class ProxySocket {
    listeners = {};
    queue = [];                                            // events, while it is paused
    paused = false;
    received = 0;                                          // the bytes to tell the proxy about
    writableEnded = false;
    writableFinished = false;

    constructor({ url, token, host, port, address }) {
      this.remoteAddress = address;
      this.remotePort = port;
      const ws = this.ws = new WebSocket(url);
      ws.binaryType = 'arraybuffer';
      ws.onopen = () => ws.send(JSON.stringify({ token, host, port }));
      ws.onmessage = ({ data }) => {
        if (typeof data === 'string') this.control(JSON.parse(data));
        else this.later(() => this.take(new Uint8Array(data)));
      };
      // node 22 has no close event when it can't connect
      ws.onerror = ws.onclose = () => {
        if (!this.opened) this.fail(error('ENETUNREACH', 'the socket proxy cannot be reached'));
        else if (!this.ended) this.fail(error('ECONNRESET', 'the socket proxy closed the connection'));
        this.finish();
      };
    }

    control(message) {
      if (message.open) { this.opened = true; this.emit('connect'); }
      if (message.end) { this.ended = true; this.later(() => this.emit('end')); }
      if (message.tls) { this.paused = false; this.handshake?.resolve(); this.handshake = undefined; }
      if (message.error) this.fail(error(message.error, message.message));
    }
    // only the first error counts
    fail(exn) {
      if (this.failed || this.gone) return;
      this.opened = this.failed = true;
      if (this.handshake) { this.handshake.reject(exn); this.handshake = undefined; }
      else this.later(() => this.emit('error', exn));
    }
    finish() {
      if (this.gone) return;
      this.gone = true;
      clearInterval(this.timer);
      this.later(() => this.emit('close'));
    }
    take(chunk) {
      this.received += chunk.length;
      if (this.received >= ACK && !this.gone) {
        this.ws.send(JSON.stringify({ ack: this.received }));
        this.received = 0;
      }
      this.emit('data', chunk);
    }

    on(name, listener) { (this.listeners[name] ??= []).push(listener); return this; }
    off(name, listener) {
      this.listeners[name] = this.listeners[name]?.filter((other) => other !== listener && other.listener !== listener);
      return this;
    }
    once(name, listener) {
      const run = (value) => { this.off(name, run); listener(value); };
      return this.on(name, Object.assign(run, { listener }));
    }
    emit(name, value) { for (const listener of [...this.listeners[name] ?? []]) listener(value); }
    later(event) { this.queue.push(event); this.flush(); }
    flush() { while (!this.paused && this.queue.length > 0) this.queue.shift()(); }
    pause() { this.paused = true; }
    resume() { this.paused = false; this.flush(); }
    unshift(chunk) { this.queue.unshift(() => this.emit('data', chunk)); }

    // A WebSocket doesn't tell when it has sent something, so look
    whenBelow(limit, done) {
      const look = () => {
        if (!this.gone && this.ws.bufferedAmount > limit) return false;
        done();
        return true;
      };
      if (!look()) { const timer = setInterval(() => { if (look()) clearInterval(timer); }, 10); }
    }
    write(chunk) {
      if (this.gone) { setTimeout(() => this.emit('error', error('EPIPE', 'the connection is closed'))); return true; }
      this.ws.send(chunk);
      if (this.ws.bufferedAmount <= FULL) return true;
      this.whenBelow(FULL / 2, () => this.emit('drain'));
      return false;
    }
    end(done) {
      if (!this.writableEnded && !this.gone) this.ws.send(JSON.stringify({ end: true }));
      this.writableEnded = true;
      this.whenBelow(0, () => { this.writableFinished = true; done?.(); });
    }
    // the browser still sends what is in its buffer
    destroy() {
      this.ended = this.opened = true;
      this.ws.close();
      this.paused = false;
      this.queue = [];
      this.finish();
    }
    setNoDelay() {}
    setKeepAlive() {}

    secure(options) {
      return new Promise((resolve, reject) => {
        if (this.gone) { reject(error('ECONNRESET', 'the connection is closed')); return; }
        this.handshake = { resolve, reject };
        this.ws.send(JSON.stringify({ tls: options }));
      });
    }
  }
  return { connect: (options) => new ProxySocket(options) };
})()
