# Compressing rotated logs

The rotation code can pass a completed log file to a compressor. The
returned path identifies the resulting file.

Put `compress-gzip` in the rotation configuration to compress archived files
while leaving the active log readable. Code that tracks the archives should
use the path the compressor returns.

```scheme
(import :std/log/compress)
```

## Exports

| Binding | Description |
| --- | --- |
| [`compress-gzip`](#compress-gzip) | Run `gzip` on the file and return the compressed file name with `.gz` appended. |

See also [Logging](../log.md).

## Reference

### Procedures

#### compress-gzip

```scheme def
(def (compress-gzip (file : :string))
  => :string)
```

Run `gzip` on the file and return the compressed file name with `.gz` appended.
