// The tests of proxy.mjs, which run the same in node and in a page.
// => [[name, what is wrong or undefined], ...]
export async function runCases(createGerbil, { url, token, ports, hash }) {
  const results = [];
  const start = async (env) => {
    const gerbil = await createGerbil({ env: { GERBIL_SOCKET_PROXY: url, GERBIL_SOCKET_TOKEN: token, ...env } });
    await gerbil.eval(`(import :std/io :std/net/address :std/net/ssl :std/time/timeout :std/crypto/digest
                               :std/encoding/hex :std/net/http/client)
      (def (address port (host "localhost")) (DNSAddress host port))
      (def (connect port . more) (stream-connect (apply address port more)))
      (def (read-hash s)
        (let (d (Digest::sha256))
          (digest-update-from-reader! d (StreamSocket-reader s))
          (hex-encode (digest-final! d))))
      (def (send s text) (Writer-write (StreamSocket-writer s) (string->utf8 text)))
      (def (read-text s n)
        (let* ((b (make-u8vector n)) (n (Reader-read (StreamSocket-reader s) b 0 n n)))
          (utf8->string (subu8vector b 0 n))))
      (def (errors-of thunk)
        (with-catch (lambda (e) (call-with-output-string (cut display-exception e <>)))
                    (lambda () (thunk) "no error")))`);
    return gerbil;
  };
  const gerbil = await start();
  // expected is a value, or a regular expression for the message of an error
  const check = async (name, expected, code, where = gerbil) => {
    let result;
    const limit = new Promise((resolve) => { setTimeout(resolve, 20000, 'it did not end'); });
    const run = expected instanceof RegExp ? `(errors-of (lambda () ${code}))` : code;
    try { result = await Promise.race([where.eval(run), limit]); } catch (exn) { result = String(exn.message ?? exn); }
    const good = expected instanceof RegExp ? expected.test(result) : result === expected;
    results.push([name, good ? undefined : String(result).slice(0, 600)]);
  };

  await check('a large download', hash, `(read-hash (connect ${ports.download}))`);
  await check('a download that is read slowly', hash, `(let (s (connect ${ports.download})) (thread-sleep! 1) (read-hash s))`);
  await check('a large upload, and the end of one side', hash, `
    (let* ((s (connect ${ports.echo}))
           (from (connect ${ports.download}))
           (reader (spawn (lambda () (read-hash s))))
           (b (make-u8vector 100000)))
      (let loop ()
        (let (n (Reader-read (StreamSocket-reader from) b))
          (when (> n 0)
            (Writer-write (StreamSocket-writer s) b 0 n)
            (loop))))
      (Writer-close (StreamSocket-writer s))
      (thread-join! reader))`);
  await check('two connections at once', 'ab', `
    (let ((a (connect ${ports.echo})) (b (connect ${ports.echo})))
      (send b "b") (send a "a")
      (string-append (read-text a 1) (read-text b 1)))`);
  await check('threads run while one waits', true, `
    (let* ((s (connect ${ports.silent})) (n 0) (t (spawn (lambda () (errors-of (lambda () (read-text s 1)))))))
      (for-each (lambda (_) (thread-sleep! .005) (set! n (+ n 1))) (iota 20))
      (StreamSocket-close s)
      (= n 20))`);
  await check('a timeout', /\[Timeout\]/, `
    (let (s (connect ${ports.silent}))
      (StreamSocket-set-input-timeout! s (IOTimeout .3))
      (read-text s 1))`);
  await check('nobody listens', /ECONNREFUSED/, `(connect ${ports.nobody})`);
  await check('a host that is not allowed', /EACCES/, '(connect 80 "example.org")');
  await check('HTTP', 'hello', `(utf8->string (Request-content (http-get "http://localhost:${ports.http}/")))`);

  const tls = (port, name, more = '') => `(ssl-connect (address ${port}) host: "${name}" ${more})`;
  await check('TLS', hash, `(let (s ${tls(ports.tls, 'localhost')}) (send s "go") (read-hash s))`);
  await check('TLS with the name of another host', /does not match/, tls(ports.tls, 'other.example'));
  await check('TLS without a check', hash, `
    (let (s ${tls(ports.tls, 'other.example', 'context: (insecure-client-ssl-context)')}) (send s "go") (read-hash s))`);
  await check('TLS with a server that has none', /SSL/i, tls(ports.http, 'localhost'));
  await check('HTTPS', 'hello', `(utf8->string (Request-content (http-get "https://localhost:${ports.https}/")))`);

  await check('a wrong token', /EACCES/, `(connect ${ports.echo})`, await start({ GERBIL_SOCKET_TOKEN: 'guess' }));
  await check('no proxy there', /ENETUNREACH/, `(connect ${ports.echo})`,
              await start({ GERBIL_SOCKET_PROXY: `ws://127.0.0.1:${ports.nobody}` }));
  if (!globalThis.process) {
    await check('no proxy in a browser', /ENOSYS/, `(tcp-connect (string->address "inet4:127.0.0.1:${ports.echo}"))`,
                await start({ GERBIL_SOCKET_PROXY: '' }));
  }
  return results;
}
