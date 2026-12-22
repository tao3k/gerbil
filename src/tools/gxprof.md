# gxprof — Sampling profiler

```text
gerbil prof [options] [module [argument ...]]
gxprof [options] [module [argument ...]]
```

Supply a dynamically compiled module that exports `main` to collect
samples. Omit the module to analyze an existing profile. For example,
after building a module called `:example/report`, run it once and
inspect the same samples twice.

```sh
gerbil prof -o report.out :example/report input.csv
gerbil prof -o report.out
gerbil prof -k -o report.out
```

| Option | Effect |
| --- | --- |
| `-o`, `--output file` | Write or read this sample file (default `gxprof.out`). |
| `--heartbeat seconds` | Set the sampling interval (default 0.001 seconds). |
| `--eager` | Walk backtraces at each interrupt to reduce memory retained by sampled continuations. |
| `-k`, `--ignore-kernel-frames` | Exclude kernel functions from analysis. |
| `-g`, `--global-env` | Use the global package environment. |

Use `--eager` when retaining continuations proves expensive. It moves
work into the sampling interrupt and can affect timings. See
[Profiling](../dev/profiler.md) for interpreting a report.
