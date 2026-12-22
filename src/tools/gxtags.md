# gxtags — Editor tags

```text
gerbil tags [options] input ...
gxtags [options] input ...
```

Supply source files or directories to index. By default the tool
writes an Emacs `TAGS` file in the current directory. For Vim, specify
both the format and the filename.

```sh
gerbil tags src
gerbil tags -t vim -o tags src
```

| Option | Effect |
| --- | --- |
| `-a` | Append entries to the existing index. |
| `-o file` | Choose the output file (default `TAGS`). |
| `-t`, `--tag-format format` | Choose `emacs` or `vim`. Defaults to `GERBIL_TAGS_FORMAT` if set, otherwise `emacs`. |
| `-g`, `--global-env` | Use the global package environment. |

See [Emacs](../guide/emacs.md) for the Gerbil editing environment.
