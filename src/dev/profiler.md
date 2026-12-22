# Profiling

The Gerbil sampling profiler runs an executable module's `main` procedure
and samples the current continuation on scheduler heartbeats. It records
the samples so you can examine the same run in several ways. The command
is `gerbil prof` or [gxprof](../tools/gxprof.md).

## Collect a profile

Use the [byte scanner](build.md) from the build chapter. Run it from
the project directory with enough rounds to collect several hundred
samples.

```sh
gerbil build
gerbil prof -o scan.out :example/bench 2000
```

The argument `:example/bench` names the module that exports `main`.
`scan-bench` is the name of the linked executable. The profiler loads
the module into its own process and passes `"2000"` to `main`.
The program prints `131072000` and the profiler writes `scan.out`.

Choose an input that exercises the operation of interest. In this example
every byte matches. To study a parser, try representative records and
also the exceptional inputs that concern you. Keep the samples from
each workload in separate files.

## Read the two reports

Omit the module argument to analyze a saved file. `-k` filters kernel
frames during analysis. You can apply it after recording the samples.

```sh
gerbil prof -o scan.out
gerbil prof -k -o scan.out
```

Here is the filtered report from one run. The generated loop name and
the number of samples will vary.

```text
Top Continuation Samples
------------------------
_%loop1234%_: 364 [100.%]

Call Graph Samples
------------------
_%loop1234%_: 1091 [299.725%]
```

**Top Continuation Samples** counts the first frame of each sample.
Start here to find code that was executing at sampling time. A large
count suggests a place to examine the operations in a procedure.

**Call Graph Samples** counts every occurrence of each name anywhere
in the sampled continuations. It helps identify callers that account
for substantial work in their callees. The denominator is still the
number of samples. A name can occur several times in one continuation,
so percentages can exceed 100%. This report aggregates names and does
not reconstruct individual call edges.

The scan result illustrates a limit of name-based reporting. A generated
name such as `_%loop1234%_` can occur in more than one module. Search
the generated Scheme and check the surrounding definitions before
attributing all occurrences to one source loop. Tail calls can also
leave no caller frame in a sample.

## Sampling costs

The default heartbeat interval is 0.001 seconds. A short operation may
finish between samples. First try repeating it in the workload. Use
`--heartbeat` to change the sampling interval if necessary.

By default the profiler saves continuations and processes them later.
A saved continuation can keep objects reachable long after the application
has finished using them. For a memory-intensive workload, try eager
collection.

```sh
gerbil prof --eager -o eager.out :example/bench 2000
gerbil prof -k -o eager.out
```

`--eager` walks the frames during the interrupt and keeps procedure
names. This reduces retention at the cost of more work per interrupt.
Code that runs with interrupts disabled can be underrepresented.
Neither sampling mode tells you directly how many bytes a procedure
allocates.

## Check the improvement

Use the profile to decide what to inspect, then [look at the generated
code](optimizing.md). Repeat the timing on the executable without the
profiler. For memory growth, compare heap summaries after equivalent
amounts of work using the [debugging libraries](../std/debug.md).
