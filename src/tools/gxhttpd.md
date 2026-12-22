# gxhttpd — HTTP server

```text
gerbil httpd [options] config [config-options]
gerbil httpd [options] server [server-options]
```

`gxhttpd` and `gerbil httpd` invoke the same tool. Use `config` to
prepare a configuration file and `server` to start one worker. This
example serves a directory on the loopback interface.

```sh
mkdir -p www
printf 'ready\n' > www/index.html
gerbil httpd config -c site.conf --set \
  --listen '("inet4:127.0.0.1:8000")' \
  --root "$PWD/www" --log-dir "$PWD/request-log"
gerbil httpd config -c site.conf --print
gerbil httpd server -c site.conf
```

Open `http://127.0.0.1:8000/index.html` in a browser. Stop the worker
with Ctrl-C. See the [HTTP Server Tutorial](../tutorial/httpd/README.md)
for dynamic handlers, servlets and deployment.

## Configuration

Place `-g` (global environment) or `-G dir` (explicit `GERBIL_PATH`)
before the subcommand. Both subcommands accept `-c file` or
`--config file`. The default path is `$GERBIL_PATH/httpd/config`.

`config --set` starts from the defaults. To inspect the configuration,
use `config --print`. The settings for the site are as follows.

| Option | Setting |
| --- | --- |
| `--root dir` | Content root for files served by the worker. |
| `--listen list` | Scheme list of HTTP or TLS listen addresses. |
| `--handlers list` | Scheme list of `(path . module)` entries. |
| `--enable-servlets` | Interpret `.ss` servlets in the content root. |

## Workers

Both `config` and `server` accept `--backlog n` for the listen queue
length and `--response-buffer n` for the response buffer size in bytes.
The initial values are 128 and 65536 respectively. Use `--reuse-port`
to allow independent workers to listen on the same port. Give each
worker a separate `--log-dir dir` for its rotating request log.
