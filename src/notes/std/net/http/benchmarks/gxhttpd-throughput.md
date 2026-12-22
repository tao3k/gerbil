# Static file throughput

## TL;DR

With fresh request logs, the same-revision structure-tag and vector-tag
builds differed by 0.1% at four workers and 64 KiB. Structure tags
reduced worker instructions per request, with throughput changes ranging
from −1.9% to +1.5% across workloads. Branch alignment cost 2.1% on
single-worker 1 KiB requests and gained 1.2% on the extended four-worker
1 MiB transfer. The earlier four-worker 64 KiB result was sensitive to run order. In the
follow-up we also observed throughput dips during request-log rotation.

### December 18 same-revision tag and branch-alignment comparison

All three workers use Typed Gerbil `301a6c2b2`, Gambit `1b2ef5ef`, and
GCC 16.2.1 with `preserve_none` on an Intel Core 7 240H. The vector
build uses `--disable-structure-tag`. The structure build uses the
checkout defaults. The aligned build adds `--enable-branch-alignment`
to the default configuration. We checked the installed Gambit headers,
the assembler flag, and the paths of the executable and loaded HTTP
modules in each worker.

#### Fresh request logs

Each block started fresh workers and an empty log directory per worker.
We configured the standard request sink with `LogRotateOpt.size` of
256 MiB in a benchmark-only build of the worker startup module. The CLI
and request handling code were the same across builds. We counted the
access records for every warm-up and timed request and checked that no
archives had been created.

After startup we waited at least ten seconds and required three consecutive
package readings at or below 48°C. A brief warm-up checked the payload
and issued 64 requests per client. The same workers then served three
timed runs consecutively. Warm rates below are the median and observed
min–max across runs two and three. Each percentage compares the two
builds within matched groups, using the mean of the two warm runs in
each block. Each build occupied every block position. The four-worker
64 KiB case used all six orders; other cases used three.

| Workers | File | Vector, req/s (min–max) | Structure, req/s (min–max) | Aligned structure, req/s (min–max) | Structure vs vector | Aligned vs structure |
| ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 34,308 (33,051–34,861) | 34,537 (34,210–34,902) | 33,832 (33,289–34,680) | +1.5% | −2.1% |
| 1 | 64 KiB | 15,974 (15,675–16,192) | 15,711 (15,446–16,170) | 15,709 (15,555–16,138) | −1.2% | +0.3% |
| 1 | 1 MiB | 3,107 (3,025–3,168) | 3,138 (3,112–3,171) | 3,122 (3,090–3,153) | +0.7% | −0.5% |
| 4 | 1 KiB | 71,308 (68,876–72,993) | 69,524 (68,768–71,207) | 68,135 (67,385–73,026) | −1.9% | −3.2% |
| 4 | 64 KiB | 44,357 (42,368–45,357) | 44,486 (41,288–46,396) | 42,678 (39,743–46,113) | −0.1% | −3.9% |
| 4 | 1 MiB | 11,019 (8,461–13,068) | 10,838 (8,493–13,310) | 11,037 (8,851–13,262) | +0.5% | +1.2% |
| 4 | 1 MiB, extended | 12,592 (12,384–12,766) | 12,399 (12,176–12,810) | 12,645 (12,357–12,885) | −1.5% | +1.2% |

All 5,961,600 timed requests passed. The 72 blocks started at 43–48°C
after 10–31 seconds of cooling. The highest sampled temperature was 80°C.
No worker-core or package thermal-throttle count advanced during a timed
sample. The worker PMU counters ran for the full enabled time.

At four workers and 64 KiB, the previous release comparison had suggested
a slowdown. Holding the revision fixed and the logs clear of rotation
gave a paired difference of −0.1% for the tag change (range −4.9% to
+7.3%). Worker instructions per request fell 0.5%, while user-mode cycles
per request rose 0.1%. Across all seven cases structure tags reduced the
paired instruction count per request by 0.3–0.5%. Throughput moved in
both directions.

In the HTTP request parser module, enabling alignment eliminated all 47
conditional jumps that crossed a 32-byte boundary out of 698 jumps and
increased the text section from 57,937 to 58,661 bytes. In the timed
workloads alignment raised retired user-mode instructions per request by
1.3–1.8%. It cost 2.1% on single-worker 1 KiB throughput in all three
groups and gained 1.2% on the extended four-worker 1 MiB test in two of
three groups (range −0.8% to +4.6%). These measurements favor keeping
alignment optional for gxhttpd.

#### Effect of log rotation

With the stock 4 MiB limit and logs accumulating between blocks, the
slowest warm four-worker 64 KiB sample for each build overlapped gzip
rotation in at least one worker. We compared the timestamps of the
benchmark logs and their compressed archives with the timed request
windows. Of 12 warm samples per build, two aligned, two unaligned
structure, and one vector sample overlapped a rotation. All three builds
rotated during the fourth matched group. Removing that group as a
sensitivity check moved the median structure-vs-vector difference from
−1.8% to −0.6%; the fresh-log measurement above includes every group.

[Per-sample rates, worker counters, temperatures, and log measurements](../../../../../std/net/http/benchmarks/gxhttpd-tag-alignment-2026-12-18.csv)

### December 18 cooled blocks of three

We reran the previous and current hybrids with each binary serving three
timed samples consecutively. Before switching blocks, we waited at
least 10 seconds and required three consecutive package temperatures
within 3°C of the idle reference (45°C). The 28 blocks started at
44–47°C after 10–13 seconds. A 256-request warm-up preceded each block.
The same workers served all three samples. The one-worker 1 KiB sample
remained at its standard length.

The table reports warm median requests/s with the observed min–max
in parentheses. For each block we used samples two and three for the
comparison. The paired change is the median of the relative changes
between corresponding block averages. We balanced which build went
first, with four block pairs for four workers at 64 KiB and two pairs
for the other cases.

| Workers | File | Previous hybrid | Structure-tag hybrid | Paired change |
| ---: | --- | ---: | ---: | ---: |
| 1 | 1 KiB | 32,208 (32,044–32,887) | 32,107 (31,022–33,374) | −0.6% |
| 1 | 64 KiB | 15,717 (15,229–16,527) | 16,009 (14,905–16,701) | +0.7% |
| 1 | 1 MiB | 3,156 (3,116–3,190) | 3,186 (3,110–3,283) | +1.2% |
| 4 | 1 KiB | 64,124 (51,511–72,335) | 68,175 (61,911–72,188) | +7.3% |
| 4 | 64 KiB | 42,474 (32,345–45,272) | 43,842 (33,152–46,636) | +3.8% |
| 4 | 1 MiB | 13,412 (9,007–13,930) | 12,203 (10,101–13,686) | −3.4% |

At four workers and 64 KiB the new release was ahead in all four warm
block pairs (+2.7% to +12.4%). Its first, second, and third sample
medians were 39,454, 44,963, and 43,530 requests/s. The previous build
served 40,276, 41,874, and 43,361. The apparent −2.0% slowdown in the
original short interleaved series did not reproduce. Per request, the
new workers retired 0.5% fewer instructions, used 1.8% fewer user-mode
cycles, and incurred 2.8% fewer branch misses in this comparison.

The highest sampled package temperature was 73°C. Neither package nor
worker-core thermal-throttle counts advanced during any timed sample.
The cycle-to-reference-cycle ratio still varied between runs. The earlier
series lacked thermal measurements, so the cause of its order effect
remains open.

At the instruction level, the primary tag lets Gambit implement a generic
structure predicate without reading the object's header. The generic
vector predicate now needs that header check. GCC generated a single
load for a known structure slot with either configuration, changing
only its displacement. The generated HTTP header reader contains many
such unchecked slot loads. Files over 32 KiB also go through the streaming
file handler and socket I/O. A faster structure predicate improves only
part of this workload.

All 2,361,600 measured requests passed the status and byte-count checks.
[All 84 samples, including first runs and worker CPU counters](../../../../../std/net/http/benchmarks/gxhttpd-cooled-baseline-2026-12-18.csv)

### December 18 structure tags

We clean-built Typed Gerbil `301a6c2b2` with Gambit `1b2ef5ef` and
compared it with the preserved `fd7446d46` hybrid. On this workstation
the new runtime gives structures the primary tag previously used for
vectors. Both builds used GCC 16.2.1 with `preserve_none` and the same
HTTP code. The rebase also brought compiler and calling-path changes, so
the comparison measures the combined update.

Rates below are median requests/s. The change is the median of the
within-pair percentages. We alternated run order for six pairs per case
and eight for the extended 1 MiB transfer. The single worker ran on CPU 4,
the four workers on 4, 6, 8, and 10. Clients used separate physical
performance cores in both configurations.

| Workers | File | Previous hybrid | Structure tags | Paired change | New build wins |
| ---: | --- | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 31,421 | 31,276 | −0.1% | 3/6 |
| 1 | 64 KiB | 15,582 | 15,936 | −0.5% | 2/6 |
| 1 | 1 MiB | 3,180 | 3,138 | −0.1% | 3/6 |
| 4 | 1 KiB | 66,040 | 62,746 | −1.3% | 2/6 |
| 4 | 64 KiB | 44,429 | 43,304 | −2.0% | 1/6 |
| 4 | 1 MiB | 13,310 | 13,186 | +0.5% | 3/6 |
| 4 | 1 MiB, long | 12,280 | 12,268 | −0.8% | 3/8 |

The observed ranges show how much consecutive pairs varied. The last
column gives the smallest and largest change within a pair.

| Workers | File | Previous range, req/s | Structure-tag range, req/s | Paired range |
| ---: | --- | ---: | ---: | ---: |
| 1 | 1 KiB | 30,528–33,024 | 31,100–32,254 | −4.8% to +2.8% |
| 1 | 64 KiB | 14,942–16,554 | 14,835–16,428 | −3.0% to +4.6% |
| 1 | 1 MiB | 3,029–3,303 | 3,040–3,308 | −2.4% to +0.4% |
| 4 | 1 KiB | 57,705–67,983 | 55,693–69,192 | −8.5% to +4.4% |
| 4 | 64 KiB | 41,708–46,594 | 38,848–46,436 | −7.9% to +2.5% |
| 4 | 1 MiB | 8,617–13,712 | 8,864–13,704 | −6.6% to +4.2% |
| 4 | 1 MiB, long | 11,450–12,812 | 11,226–12,456 | −3.1% to +2.2% |

For four workers and 64 KiB, the three pairs in which the new build ran
first had a median change of −0.3%. In the three where it ran second,
the median was −7.5%. Each sample used fresh TCP connections. The
harness did not record package temperature in this series.

A separate series compared the new binary with the preserved fully
multiple-host build and the installed v0.18.2 across all six run orders.
The extended transfer paired the two typed builds.

| Workers | File | v0.18.2 | Fully multiple-host | Structure tags | vs multiple-host | vs v0.18.2 |
| ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 41,413 | 31,176 | 31,609 | +2.5% | −22.5% |
| 1 | 64 KiB | 14,467 | 15,779 | 16,079 | +1.0% | +8.8% |
| 1 | 1 MiB | 1,820 | 3,099 | 3,101 | +0.5% | +72.2% |
| 4 | 1 KiB | 58,311 | 63,944 | 64,497 | +2.7% | +10.6% |
| 4 | 64 KiB | 29,081 | 42,708 | 43,119 | −1.6% | +43.5% |
| 4 | 1 MiB | 7,554 | 12,834 | 12,910 | +3.8% | +72.6% |
| 4 | 1 MiB, long | — | 12,101 | 12,451 | +3.6% | — |

All 6,192,000 measured requests passed the status, failure-count and
transferred-byte checks. The one-worker 1 KiB case used the standard
72,000 requests per binary per sample.
[Per-round rates and run order](../../../../../std/net/http/benchmarks/gxhttpd-structure-tags-2026-12-18.csv)

### December 18 GCC 16 calling convention

We clean-built Typed Gerbil `fd7446d46` with Gambit `51db1b6c` on
x86-64 Linux. The configure probe selected `preserve_none`, and the
installed build-tree header enabled it for loadable modules. The HTTP
server implementation was unchanged. The PR also updated type inference
and the expander, so these results measure the whole upgrade.

We alternated the new and previous hybrid binaries across six pairs per
case and eight for the extended transfer, using the [same performance
cores and workload](#paired-runs-on-performance-cores). Rates are medians
in requests/s. Each percentage is the median of within-pair changes.

| Workers | File | Previous hybrid | New hybrid | Paired change | New hybrid wins |
| ---: | --- | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 32,048 | 32,180 | +0.3% | 5/6 |
| 1 | 64 KiB | 15,800 | 16,238 | 0.0% | 3/6 |
| 1 | 1 MiB | 3,189 | 3,200 | +0.5% | 6/6 |
| 4 | 1 KiB | 62,979 | 62,072 | −1.8% | 1/6 |
| 4 | 64 KiB | 42,390 | 43,997 | +3.7% | 5/6 |
| 4 | 1 MiB | 12,654 | 13,014 | +3.0% | 4/6 |
| 4 | 1 MiB, long | 12,242 | 12,220 | +1.1% | 5/8 |

We also repeated the six run orders with the preserved fully multiple-host
build and the installed v0.18.2. The extended transfer compared the two
typed builds in alternating order.

| Workers | File | v0.18.2 | Fully multiple-host | New hybrid | vs multiple-host | vs v0.18.2 |
| ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 41,452 | 31,568 | 31,862 | +0.3% | −22.3% |
| 1 | 64 KiB | 12,686 | 14,581 | 14,378 | +1.0% | +12.5% |
| 1 | 1 MiB | 1,815 | 3,130 | 3,119 | +0.2% | +76.7% |
| 4 | 1 KiB | 66,068 | 61,175 | 62,319 | +1.1% | −3.3% |
| 4 | 64 KiB | 37,197 | 43,344 | 42,775 | −2.5% | +16.3% |
| 4 | 1 MiB | 8,191 | 12,731 | 12,541 | +2.8% | +55.6% |
| 4 | 1 MiB, long | — | 11,798 | 11,817 | −0.6% | — |

All **6,192,000 measured requests** passed the HTTP status, failure-count,
and transferred-byte checks. [Per-round rates and run order](../../../../../std/net/http/benchmarks/gxhttpd-gcc16-2026-12-18.csv)

#### Longer one-worker 1 KiB run

The default 1 KiB sample sends 18,000 requests per client, 72,000 in
total. It lasted 2.24 seconds on the new build with one worker. For a
longer comparison we sent 240,000 requests per client, or 960,000 per
binary per sample. The median duration was 31.54 seconds on the new build.

Across six alternating pairs the previous hybrid served 31,630 requests/s
and the new build served 30,440. The median paired change was
-1.9%, with the new build ahead in 2 of six pairs. All 11,520,000
measured requests passed the status and byte-count checks.

The worker ran on CPU 4. Clients ran on CPUs 1, 3, 7, and 9 with eight
concurrent requests each, all on separate physical performance cores.
Worker CPU utilization was 99.6–99.8% across the twelve samples, while
individual client CPUs were 22.6–34.1% busy. Within a sample the four clients
finished at most 0.45 seconds apart.
[Per-pair rates](../../../../../std/net/http/benchmarks/gxhttpd-gcc16-2026-12-18.csv)

### December 17 fixed-call and compiler updates

On Typed Gerbil `30dbc403e`, one gxhttpd worker served **32,288 requests/s**
for a cached 1 KiB file. The previous hybrid build had trailed the fully
multiple-host control by 5–8% on this case. The new build led it by 2.3%
in paired rounds and matched it within 0.3% at 64 KiB. A smaller deficit
remains at 1 MiB. The installed v0.18.2 still leads on 1 KiB with one
worker. The new build leads v0.18.2 at all three sizes with four workers.

We are keeping hybrid as the default. Grouping functions benefits some
small programs, and gxhttpd has recovered the earlier 1 KiB and 64 KiB
deficits. On the extended four-worker 1 MiB test, fully multiple-host
still led by 2.2% and won seven of eight pairs.

We clean-built Ensemble on Typed Gerbil `30dbc403e` with Gambit
`5c31db7c`. The HTTP source was unchanged. The update includes changes
to fixed-call dispatch and compiler inference, so this run measures their
combined effect. We used the [same physical CPU placement](#paired-runs-on-performance-cores)
and workload as the previous hybrid runs.

The three-build series cycled through all six run orders. Rates are median
requests/s. Percentages are medians of the changes within each round.
The longer 1 MiB case alternated the two typed builds for eight pairs.

| Workers | File | v0.18.2 | Fully multiple-host | New hybrid | vs multiple-host | New hybrid wins vs multiple-host |
| ---: | --- | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 41,622 | 31,838 | 32,288 | +2.3% | 4/6 |
| 1 | 64 KiB | 12,726 | 15,846 | 16,037 | +0.3% | 4/6 |
| 1 | 1 MiB | 1,816 | 3,157 | 3,055 | −1.8% | 0/6 |
| 4 | 1 KiB | 62,132 | 65,436 | 67,380 | +2.2% | 4/6 |
| 4 | 64 KiB | 29,151 | 42,834 | 44,112 | +4.7% | 5/6 |
| 4 | 1 MiB | 7,767 | 13,270 | 12,981 | −2.1% | 1/6 |
| 4 | 1 MiB, long | — | 12,438 | 12,247 | −2.2% | 1/8 |

A separate series alternated the new and previous hybrid binaries.
The new build won all 18 one-worker pairs. The four-worker 1 KiB case
split evenly and had the widest difference between the two series.

| Workers | File | Previous hybrid | New hybrid | Paired change | New hybrid wins |
| ---: | --- | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 30,161 | 32,210 | +6.7% | 6/6 |
| 1 | 64 KiB | 15,262 | 15,965 | +4.6% | 6/6 |
| 1 | 1 MiB | 3,092 | 3,150 | +1.9% | 6/6 |
| 4 | 1 KiB | 65,731 | 62,324 | −0.8% | 3/6 |
| 4 | 64 KiB | 40,211 | 42,415 | +5.6% | 6/6 |
| 4 | 1 MiB | 12,777 | 12,822 | +2.1% | 4/6 |
| 4 | 1 MiB, long | 11,986 | 12,278 | +3.3% | 7/8 |

All **6,192,000 measured requests** passed the HTTP status, failure-count
and transferred-byte checks. [Per-round rates and run order](../../../../../std/net/http/benchmarks/gxhttpd-fixed-call-2026-12-17.csv)

### December 17 hybrid host placement

We rebuilt Ensemble on Typed Gerbil `379ec806a` with the default hybrid
policy. The single-host control used `158e77a40`. Both used Gambit
`2a77f2f4b` and the same HTTP implementation. We repeated all six orders
with the installed v0.18.2 as the third server. Rates are median requests/s.
Percentages are medians of the within-round changes. The longer 1 MiB
test used 6,000 requests per client across eight alternating pairs.

| Workers | File | v0.18.2 | Single-host | Hybrid | Hybrid vs single-host | Pairs won |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 40,553 | 25,735 | 29,264 | +13.7% | 6/6 |
| 1 | 64 KiB | 12,486 | 13,954 | 15,018 | +8.9% | 6/6 |
| 1 | 1 MiB | 1,681 | 3,151 | 3,223 | +1.7% | 6/6 |
| 4 | 1 KiB | 66,722 | 59,211 | 63,179 | +9.5% | 6/6 |
| 4 | 64 KiB | 26,132 | 38,734 | 41,900 | +6.3% | 6/6 |
| 4 | 1 MiB | 8,419 | 12,453 | 12,346 | −0.3% | 3/6 |
| 4 | 1 MiB, long | — | 11,329 | 11,731 | +2.7% | 6/8 |

We then ran hybrid against the preserved earlier multiple-host build
from Typed Gerbil `48e528526`, alternating which ran first. Hybrid lost
all 18 single-worker pairs. The four-worker differences were smaller
and individual rounds went both ways. This control also predates the
fixed-entry and Gambit changes recorded below, so this second comparison
measures the difference between releases. It cannot isolate the cost of
selective grouping.

| Workers | File | Earlier multiple-host | Hybrid | Paired change | Pairs won |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 29,942 | 28,409 | −5.1% | 0/6 |
| 1 | 64 KiB | 14,971 | 14,192 | −4.8% | 0/6 |
| 1 | 1 MiB | 3,275 | 3,185 | −3.2% | 0/6 |
| 4 | 1 KiB | 62,256 | 60,122 | −2.0% | 1/6 |
| 4 | 64 KiB | 41,178 | 40,419 | −3.6% | 2/6 |
| 4 | 1 MiB | 12,502 | 11,748 | −2.2% | 2/6 |
| 4 | 1 MiB, long | 12,138 | 11,872 | −2.1% | 2/8 |

We counted Gambit host functions in the linked modules. Hybrid and the
earlier multiple-host build both emitted 59 for `common/ioutil`, 45 for
`server/request`, 76 for `server/server`, and 13 for `server/handlers/file`.
Hybrid grouped `server/log` into one host using the 4,096-label limit.
The earlier multiple-host build emitted three hosts for it. The single-host
build emitted one host for each of the five modules.

Both runs used the [same physical CPU placement](#paired-runs-on-performance-cores)
and verified worker affinity and loaded HTTP objects. All **6,192,000
measured requests** completed with the expected byte counts and no HTTP
or client errors. [Per-round rates and run order](../../../../../std/net/http/benchmarks/gxhttpd-hybrid-2026-12-17.csv)

### Repeat against the fully multiple-host control

We repeated the two-build comparison with the same binaries and CPU pins.
The fully multiple-host build won all 18 one-worker pairs again, for 36
wins across both runs. Four-worker results changed direction at 1 KiB and
64 KiB. At 1 MiB the extended repeat split four pairs apiece.

| Workers | File | Multiple-host req/s | Hybrid req/s | Paired change | Hybrid wins | First run change |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 32,260 | 29,569 | −7.8% | 0/6 | −5.1% |
| 1 | 64 KiB | 16,126 | 15,113 | −5.5% | 0/6 | −4.8% |
| 1 | 1 MiB | 3,338 | 3,196 | −4.3% | 0/6 | −3.2% |
| 4 | 1 KiB | 63,546 | 62,998 | +1.3% | 4/6 | −2.0% |
| 4 | 64 KiB | 39,414 | 42,204 | +6.4% | 5/6 | −3.6% |
| 4 | 1 MiB | 12,544 | 11,671 | −3.5% | 1/6 | −2.2% |
| 4 | 1 MiB, long | 12,024 | 11,834 | −0.6% | 4/8 | −2.1% |

All 2,553,600 measured requests passed the status and byte-count checks.
The CSV identifies these rounds as `multiple-repeat`.
[Per-round rates](../../../../../std/net/http/benchmarks/gxhttpd-hybrid-2026-12-17.csv)

### Hybrid-only workstation run

We ran the same hybrid binary alone, with the CPU placement, warmups and
request counts from the paired runs. Each range covers six rounds, or eight
for the extended 1 MiB transfer. All 1,276,800 measured requests succeeded
with the expected byte counts. [Per-round rates](../../../../../std/net/http/benchmarks/gxhttpd-hybrid-only-2026-12-17.csv)

| Workers | File | Median req/s | Min–max req/s |
| ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 30,012 | 29,542–30,513 |
| 1 | 64 KiB | 15,093 | 14,040–15,369 |
| 1 | 1 MiB | 3,201 | 3,081–3,282 |
| 4 | 1 KiB | 57,783 | 52,087–64,699 |
| 4 | 64 KiB | 40,094 | 37,899–41,490 |
| 4 | 1 MiB | 11,909 | 8,425–12,306 |
| 4 | 1 MiB, long | 11,767 | 11,524–12,330 |

The four-worker 1 KiB median fell from 63,179 to 57,783 req/s. The earlier
median falls within the range of this run. On extended 1 MiB
transfers the median was within 1% of the earlier 11,731 req/s.

### December 17 single-host default

Earlier on December 17, 2026, the single-host Typed Gerbil build lost throughput against
the previous typed build in all 36 short paired rounds. The largest drop
was for a cached 1 KiB file on one worker, from **32,280 to 26,075 requests/s**
(−19.3%). Four workers served **54,682 requests/s** on the same file (−10.5%).
The updated build still served 1 MiB files faster than v0.18.2 at both
worker counts.

We compared the installed v0.18.2, the preserved build from Typed Gerbil
`48e528526`, and a fresh build from `158e77a40` with the Ensemble changes
and stdlib type fixes. The updated toolchain enables Gambit's single-host
default and changes fixed-entry resolution across modules. Both changes
are present in these measurements, so we cannot attribute the difference
to either one individually.

| Workers | File | v0.18.2 req/s | Previous typed req/s | Updated typed req/s | Paired change |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 40,905 | 32,280 | 26,075 | −19.3% |
| 1 | 64 KiB | 12,809 | 16,062 | 13,758 | −13.8% |
| 1 | 1 MiB | 1,662 | 3,323 | 3,136 | −5.1% |
| 4 | 1 KiB | 57,409 | 60,687 | 54,682 | −10.5% |
| 4 | 64 KiB | 25,969 | 40,513 | 37,479 | −9.3% |
| 4 | 1 MiB | 5,781 | 12,510 | 11,598 | −8.0% |

Rates are medians across the six possible run orders. Percentage changes
are medians of the within-round changes between typed builds. In eight
longer four-worker pairs (6,000 requests per client, 1 MiB files), the
median fell from **12,098 to 11,673 requests/s** (−3.3%). The updated
build won two of eight pairs, with changes ranging from −9.2% to +4.8%.

We repeated the [CPU placement and workload below](#paired-runs-on-performance-cores)
and verified worker affinity and loaded HTTP modules for both typed builds.
All **3,638,400 measured requests** completed with the expected byte counts
and no HTTP or client errors. [December 17 per-round results](../../../../../std/net/http/benchmarks/gxhttpd-paired-2026-12-17.csv)

### December 16 rebase onto Typed Gerbil

In paired workstation runs on December 16, 2026, the Typed Gerbil rebase
gained **30.5%** on cached 1 KiB files with one worker and **17.1%** with
four. A single worker still trails v0.18.2 on this file. Four workers beat
v0.18.2 at all three sizes. On 1 MiB files, the rebased server beat the
pre-rebase build in all eight extended four-worker pairs.
[Paired results and CPU placement](#paired-runs-on-performance-cores)

### Paired runs on performance cores

We compared the installed v0.18.2, pre-rebase Ensemble (`b17719eb4`),
and Ensemble rebased on Typed Gerbil PR #1507 (`31502265e` with local
type fixes). Both v0.19 builds used their respective Gambit revisions,
the default `select` scheduler, and normal compiler safety settings.
For each file and worker count we ran the three versions in all six
possible orders. Rates are median requests/s. The change column is the
median of the six within-round percentage changes from pre-rebase v0.19.
The [per-round measurements](../../../../../std/net/http/benchmarks/gxhttpd-paired-2026-12-16.csv) include
the run order and the request count per client for both the short and
extended rounds.

| Workers | File | v0.18.2 | Pre-rebase v0.19 | Rebased v0.19 | Paired change | Pairs won |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 41,227 | 24,236 | 31,909 | +30.5% | 6/6 |
| 1 | 64 KiB | 11,504 | 13,191 | 15,804 | +18.4% | 6/6 |
| 1 | 1 MiB | 1,534 | 2,977 | 3,168 | +6.4% | 6/6 |
| 4 | 1 KiB | 57,349 | 52,955 | 62,662 | +17.1% | 6/6 |
| 4 | 64 KiB | 32,251 | 35,858 | 43,035 | +18.3% | 6/6 |
| 4 | 1 MiB | 7,922 | 10,677 | 12,240 | +4.9% | 4/6 |

At four workers and 1 MiB, the short rounds took a fraction of a second.
We repeated the two v0.19 builds in alternating order for eight pairs,
increasing each client's request count from 600 to 6,000. Throughput rose
from **11,335 to 12,269 requests/s**, a median paired gain of **7.3%**.
Individual gains ranged from **2.8% to 12.1%**. The earlier cross-day
comparison had suggested a slowdown on this workload.

Each of four ApacheBench processes opened eight concurrent connections,
with one request per connection. For one worker we pinned the server to
CPU 4 and clients to CPUs 1, 3, 7 and 9, each on a distinct P-core.
For four workers we used CPUs 4, 6, 8 and 10 for the servers and CPUs
0, 1, 2 and 3 for the clients, using both SMT threads on the two spare
P-cores. E-cores carried no workers or load generators. These placements
support version comparisons within each worker count. Client capacity
also changes when comparing one worker with four.

During the extended four-worker runs of the rebased server, its four
logical client CPUs averaged 73% busy and its four worker CPUs averaged
87% busy (medians across rounds). We served warm tmpfs fixtures with
per-worker access logs, verified decoded bodies and client byte counts,
and completed all **3,638,400 measured requests** without HTTP or client
errors.

### Earlier workstation baseline

On one x86-64 workstation core, gxhttpd v0.19 served **24,982 requests/s** for a
cached 1 KiB file, 33% below the unmodified v0.18.2 server. At 64 KiB the
gap narrowed to 16%. At 1 MiB v0.19 served **81% more requests/s** than
v0.18.2. Apache led v0.19 at all three sizes.

| Single worker | 1 KiB req/s | 64 KiB req/s | 1 MiB req/s |
| --- | ---: | ---: | ---: |
| gxhttpd v0.19 (`5cd748638`) | 24,982 | 12,963 | 3,452 |
| gxhttpd v0.18.2 (unmodified installation) | 37,276 | 15,406 | 1,909 |
| Apache httpd 2.4.71 (event MPM, single process) | 35,823 | 26,373 | 6,075 |

These are medians from a new six-round comparison on November 25, 2026.
Each server ran on CPU 4 of the same Intel Core 7 240H and served the same
warm files from tmpfs with access logging enabled. Four ApacheBench clients
on CPUs 12–15 opened 32 concurrent connections in total, one request per
connection. We tested all six server orderings. Each server served 72,000,
16,000 and 2,400 measured requests per round at the respective sizes, with
zero failed requests or HTTP errors. The 1 KiB file fits the v0.19 file
handler's 32 KiB cache. The two larger files exercise its streaming path.

The v0.19 small-file result ranged from 24,668 to 25,340 req/s. v0.18.2
showed a wider range, from 23,622 to 39,245 req/s. At 1 MiB, at least one
v0.18.2 client in every round recorded a request taking over a second. The
longest v0.19 request across those rounds took 53 ms. Elapsed time includes
the wait for the last client, so these stalls contribute to the throughput
gap. We did not isolate their cause.

### Four workers on the same workstation

With four workers, gxhttpd v0.19 reached **36,918 req/s for 1 KiB** and
**7,020 req/s for 1 MiB**. Parentheses give the speedup over the same
server's single-worker median above. All 1,627,200 measured requests succeeded.

| Four workers | 1 KiB req/s | 64 KiB req/s | 1 MiB req/s |
| --- | ---: | ---: | ---: |
| gxhttpd v0.19 | 36,918 (1.48×) | 23,161 (1.79×) | 7,020 (2.03×) |
| gxhttpd v0.18.2 | 36,185 (0.97×) | 18,589 (1.21×) | 5,988 (3.14×) |
| Apache httpd 2.4.71 | 72,692 (2.03×) | 52,601 (1.99×) | 8,364 (1.38×) |

Each server had one listening address and four processes pinned individually
to CPUs 4, 6, 8 and 10 (distinct performance cores). Both gxhttpd versions
used `SO_REUSEPORT` and a separate access log per worker. Apache used its
event MPM with four children and 25 threads per child. Access logs confirmed
all four workers served requests in each configuration. We kept the same
four clients, 32 total connections, request counts and six server orderings.

At 1 KiB the two gxhttpd medians differed by about 2% and their ranges
overlapped. At 1 MiB v0.18.2 gained the most from extra workers, and its
longest request fell from 1,443 ms to 37 ms. The v0.19 worker pool sustained 17% higher
throughput on that file. During the Apache runs the four client CPUs averaged
98–99% busy across file sizes, leaving little headroom to measure further
scaling with these clients.

### Gambit I/O scheduling

We rebuilt Gambit (`b3ff304f1`) with the same configure flags plus
`--enable-poll`. Both Bach executables linked the same 42 compiled Gerbil
objects and loaded the same gxhttpd modules. On Linux the Gambit I/O object
referenced `select` in the control build and `ppoll` in the experimental build.

We repeated the workstation workload above at 32 concurrent connections,
alternating which build ran first across six pairs. The table gives median
requests/s for each build. Each percentage compares the two medians within
this experiment.

| Workers | File | `select` req/s | `poll` req/s | Change | Pairs won by `poll` |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 24,909 | 25,012 | +0.4% | 1/6 |
| 1 | 64 KiB | 12,823 | 12,784 | −0.3% | 4/6 |
| 1 | 1 MiB | 3,437 | 3,437 | 0.0% | 3/6 |
| 4 | 1 KiB | 46,236 | 47,583 | +2.9% | 5/6 |
| 4 | 64 KiB | 31,628 | 32,579 | +3.0% | 2/6 |
| 4 | 1 MiB | 8,517 | 8,470 | −0.6% | 3/6 |

Single-worker throughput differed by at most 0.4%. With four workers, the
most consistent gain was on the 1 KiB file. For 64 KiB, individual paired
changes ranged from −12.7% to +10.9%. We retained the default scheduler.
After Typed Gerbil merges, we’ll repeat the one- and four-worker measurements
and profile the request path again before choosing further optimizations.

### Typed Gerbil workstation run

We made a clean build of Gambit and stage1 on the rebased Ensemble
branch (`31502265e`, Typed Gerbil base `48e528526`) and compiled gxhttpd
and its dependencies with the type annotations required by that compiler.
We used the normal compiler safety settings. The following medians compare
six rounds on December 16 with the earlier `select` run on the same Intel
Core 7 240H. The runs were on different days, so the changes include any
differences in workstation load.

| Workers | File | Earlier v0.19 req/s | Typed Gerbil req/s | Change | Typed Gerbil range |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 1 | 1 KiB | 24,909 | 32,035 | +28.6% | 31,167–33,307 |
| 1 | 64 KiB | 12,823 | 15,795 | +23.2% | 15,089–16,226 |
| 1 | 1 MiB | 3,437 | 3,678 | +7.0% | 3,510–3,856 |
| 4 | 1 KiB | 46,236 | 46,289 | +0.1% | 40,731–49,899 |
| 4 | 64 KiB | 31,628 | 36,903 | +16.7% | 35,161–39,899 |
| 4 | 1 MiB | 8,517 | 7,969 | −6.4% | 6,032–8,657 |

We pinned one worker to CPU 4 or four workers to CPUs 4, 6, 8 and 10.
Four ApacheBench clients on CPUs 12–15 opened eight concurrent connections
each, one request per connection. Each worker wrote its own access log.
Across the two configurations all 1,084,800 measured requests succeeded.
We checked decoded response bodies against the three fixtures and verified
the byte counts in every client report. At 1 MiB the four-worker range
spans the previous median, so this run alone does not establish a regression.

The in-memory request parser reached **225,734 requests/s**, up 24.4% from
the earlier safe build's 181,495. Six runs of 200,000 requests on CPU 4
ranged from 224,837 to 226,925 requests/s.

### Request parsing and compiler safety checks

At revision `fd556f6da`, adding `(declare (not safe))` to the HTTP I/O
module increased in-memory request parsing throughput by **41.1%**. A single
worker serving a 1 KiB file gained **4.4%** with that module alone and
**3.9%** with the declaration across all 19 HTTP and gxhttpd modules.
The I/O module also writes response headers, so the end-to-end comparison
includes work on both sides of the request.

| File | Stock req/s | Rebuilt control req/s | HTTP I/O module req/s | All HTTP modules req/s |
| --- | ---: | ---: | ---: | ---: |
| 1 KiB | 24,629 | 24,753 | 25,846 (+4.4%) | 25,727 (+3.9%) |
| 64 KiB | 13,009 | 12,958 | 13,186 (+1.8%) | 13,182 (+1.7%) |
| 1 MiB | 3,417 | 3,424 | 3,438 (+0.4%) | 3,466 (+1.2%) |

We compiled temporary Gerbil sources with `gxc -O`, compiled the generated
Scheme to native modules with `gsc`, and checked each worker's process
mappings. Percentages compare medians with the identically rebuilt control
using default safety settings. We used the single-worker workload above,
with eight rounds balanced for run order. Both variants beat the control
in all eight 1 KiB rounds. The larger-file results varied more across rounds.
All 2,892,800 measured requests succeeded.

To isolate the parser, we fed an in-memory buffered reader an HTTP/1.0
`GET /small.txt` request with `Host`, `User-Agent` and `Accept` headers.
Each iteration borrowed a head buffer, called `read-request-line!` and
`read-headers!`, returned the buffer and closed the reader. After warmup,
six runs of 200,000 requests each on CPU 4 gave medians of **181,495** and
**256,091** requests parsed/s for the control and experimental builds.
The [HTTP I/O module](../../../../../std/net/http/common/ioutil.ss) contains both readers.

After Typed Gerbil lands, rerun the parser measurement with default safety
settings to see how much of that gain the compiler realizes. Repeat the
one- and four-worker file benchmarks to measure the effect on served requests.
[Benchmark follow-up #1544](https://git.cons.io/mighty-gerbils/gerbil/issues/1544)

## Workstation baseline

Measurements on 2026-11-25, before changing the dynamic mux, used Gerbil
revision `407cd1ef3` and Apache httpd 2.4.71, event MPM in single-process
mode. Both servers ran on logical CPU 4 of an Intel Core 7 240H under
Linux 7.2.3. Four ApacheBench 2.3 clients ran on efficiency CPUs 12–15,
eight concurrent connections each. Each request opened a fresh connection.
Both servers wrote access logs to tmpfs and served warm files from tmpfs.
Apache used its ordinary static file path. Its access log format and HTTP
response framing differ from Gerbil's.

| Server | 1 KiB req/s | 64 KiB req/s | 1 MiB req/s |
| --- | ---: | ---: | ---: |
| Original gxhttpd | 11,849 | 6,367 | 1,379 |
| Apache httpd | 35,373 | 26,269 | 6,136 |

The table reports medians. Individual rounds, in order, were:

| Workload | Original gxhttpd | Apache httpd |
| --- | --- | --- |
| 1 KiB | 11,939 / 11,778 / 11,849 | 35,373 / 35,118 / 35,452 |
| 64 KiB | 8,518 / 6,367 / 5,255 | 26,198 / 26,269 / 26,321 |
| 1 MiB | 1,379 / 1,588 / 1,053 | 6,136 / 6,181 / 6,097 |

### Comparison with v0.18.2

We repeated the measurements with identical `.txt` files because the
installed v0.18.2 mux failed to serve an extensionless file. We selected
`/usr/local/gerbil/v0.18.2-1-g0618730d` explicitly and confirmed the request
log grew during the run. All runs used fresh connections. The table shows
median requests per second with the range across three rounds in parentheses.

| Single worker | 1 KiB | 64 KiB | 1 MiB |
| --- | ---: | ---: | ---: |
| v0.18.2, request log on | 37,179 (36,628–37,693) | 14,531 (6,637–15,309) | 1,653 (1,647–2,815) |
| v0.19 before refactor, request log on | 11,893 (11,862–11,966) | 6,019 (5,290–6,158) | 1,315 (1,059–1,596) |
| v0.19 before refactor, request log at WARN | 20,536 (19,619–21,411) | 6,438 (5,614–6,520) | 1,386 (1,385–1,389) |
| Apache httpd | 35,695 (35,601–35,876) | 25,974 (25,233–26,021) | 6,101 (5,996–6,109) |

At 1 KiB the original v0.19 worker served 68% fewer requests per second
than v0.18.2. Filtering access records at WARN recovered some of the loss.
Separate heartbeat sampling of 3,714 stacks under load found 899 stacks in
the log line formatter, 243 in URL path splitting, and 233 in socket read/write
lock initialization. These inclusive counts describe sampled Scheme stacks.
Absolute throughput comes from the unprofiled runs.

The original CLI failed to read its generated config with a BufferedReader
cast error. The baseline invoked its compiled `run-server!` with an in-memory
config and the default rotating request sink. The mux, listener and HTTP
handlers are the ones shipped at that revision.

## Formatter and connection persistence

With the dedicated request-log formatter, the single worker measured 16,433,
6,190 and 1,352 requests/s for the three file sizes. On the 1 KiB workload,
the formatter appeared in 161 of 2,818 sampled stacks (5.7%). The general
formatter appeared in 728 of 3,773 (19.3%) in a separate run of the same
workload. Both sinks wrote access records. These profiles measure formatter
cost independently of the unprofiled throughput runs.

After the connection-persistence changes, the stock worker measured 12,156,
6,665 and 878 requests/s. Four workers on CPUs 4, 6, 8 and 10 sharing the
port measured 13,248, 6,767 and 5,436 requests/s in aggregate. Each worker
wrote to its own access log. The short runs showed large swings. For example,
the four-worker 1 KiB rounds ranged from 11,494 to 26,733 requests/s.

### Listen backlog

The original HTTP listener used a backlog of 5. The benchmark opens up to 32
connections at once. To isolate the backlog, we ran the same compiled server,
dynamic mux and request sink on CPU 4 with two settings of
`ServerConfig.backlog`. Each setting ran five measured rounds per file.
The table reports median requests/s and the change in the Linux network
namespace's TCP listen-overflow counter across the three workloads.

| Listen backlog | 1 KiB | 64 KiB | 1 MiB | Listen overflows |
| ---: | ---: | ---: | ---: | ---: |
| 5 (previous gxhttpd default) | 12,828 | 6,444 | 1,567 | 581 |
| 128 (current gxhttpd default) | 23,794 | 11,430 | 2,705 | 0 |

A deeper listen queue eliminated the observed overflows. Its 1 KiB median
was still 36% below the installed v0.18.2 baseline. The v0.18.2 comparison
used that installation's defaults. To isolate the remaining per-request cost,
compare both versions with enough queue capacity and profile the worker under
that load. Keep fresh-connection and keep-alive results separate.

### Response buffer size

We kept the backlog at 128, the request buffer at 32 KiB and the file-copy
block at 32 KiB. We varied only the buffered socket writer's capacity.
These are single-worker medians over five rounds. Linux recorded zero listen
drops in all three runs.

| Socket response buffer | 1 KiB req/s | 64 KiB req/s | 1 MiB req/s |
| ---: | ---: | ---: | ---: |
| 16 KiB | 23,755 | 11,980 | 3,014 |
| 32 KiB (previous gxhttpd default) | 24,088 | 11,730 | 2,649 |
| 64 KiB (current gxhttpd default) | 24,232 | 13,121 | 3,452 |

For a cached 1 KiB file the server copies the body into the socket writer
alongside the headers and passes both to the socket in one write. For a
streamed file, a 32 KiB block exactly fills the 32 KiB body writer. It is
copied there and again into a 32 KiB socket writer. With both buffers at
32 KiB, a 32 KiB + 1 byte write passes the original byte vector through both
layers. We verified the
boundary by observing vector identity at the chunk writer and socket sink.

The 16 KiB socket buffer lets the 32 KiB chunk payload bypass that buffer.
The 64 KiB buffer instead fits the chunk length, payload and trailing CRLF
in one socket write. It measured 30% more requests/s for 1 MiB files than the
32 KiB setting. The small-file medians differed by at most 2%.

### Small-file profile before changing the parser

We ran `gxprof` twice with backlog 128, a 64 KiB socket response buffer and
the request log enabled. Each run served 96,000 fresh-connection requests for
the cached 1 KiB file. ApacheBench reported zero failed requests. The two runs
captured 2,347 and 2,380 Scheme stacks. Each percentage below counts a stack
once if it contains the named operation, including time in its callees.
This avoids counting recursive parser frames several times in one sample.

| Operation | Run 1 | Run 2 |
| --- | ---: | ---: |
| Parse request line and headers | 18.7% | 18.9% |
| Serve a cached file | 8.4% | 8.2% |
| Format an access record | 7.9% | 8.7% |
| Shut down a socket direction | 4.1% | 4.2% |
| Open buffered readers and writers | 3.8% | 3.0% |
| Construct a read/write lock | 0.8% | 0.8% |

### Request-head parser and workspace cache

The original parser split the request line and collected individual header
characters in lists. The revised parser shares a growable string across the
request line and all fields on a connection. A lookup table validates and
titlecases each header-name octet. Parsed strings belong to the request.

With a freshly allocated workspace, the parser appeared in 16.0% and 15.8%
of sampled stacks across two more 96,000-request profiles. In a separate
six-round crossover, however, throughput was 22,051 requests/s with the
original parser and 22,081 with the revised parser, a difference of 0.14%.

We then ran all three variants under the same workload. Three workers shared
CPU 4, with only one receiving benchmark traffic at a time. Each served
72,000 logged, fresh-connection requests for the 1 KiB file per round.
The six rounds covered every ordering of the three workers.

| Parser | Median requests/s | Range | Bytes allocated per head in memory |
| --- | ---: | ---: | ---: |
| Original character lists | 22,421 | 22,215–22,610 | 6,336 |
| Fresh workspace per connection | 22,532 | 22,241–22,674 | 4,816 |
| Cached workspace per connection | 22,145 | 21,860–22,498 | 2,752 |

For the allocation measurement we parsed an ApacheBench-style GET and three
headers from an in-memory buffered reader, opening and closing the reader
once per head. We sampled Gambit's allocation counter over 100,000 heads per
run. The cache cut allocation by 57% versus the original parser. On the
socket benchmark its median throughput was 1.7% below the fresh workspace,
and it was slower in five of six paired rounds. All three workers used the
same persistence check for these measurements.

### Current worker after the cache and persistence changes

We repeated the six-round crossover after raising the retained workspace
limit to 1,024 characters and changing the search for connection options.
The pre-parser worker served 23,782 requests/s, the previous cached worker
served 24,121 and the current worker served 23,931. The current worker
was 0.6% above the pre-parser worker and 0.8% below the previous cached
worker. A normal ApacheBench GET fits in the initial 256-character workspace,
so this workload does not exercise the larger retention limit.

We then profiled the current worker separately with `gxprof`. Two runs of
96,000 requests for the same 1 KiB file captured 2,390 and 2,446 heartbeat
samples. All requests succeeded. Self counts the top frame. Cumulative sums
the self shares down the table. Inclusive counts each stack containing the
continuation once, including time in callees. The denominator for all three
columns is 4,836 samples. Names are abbreviated below.

| Continuation | Self samples | Self | Cumulative | Inclusive |
| --- | ---: | ---: | ---: | ---: |
| `server-handler` | 584 | 12.08% | 12.08% | 83.17% |
| `read-header!` | 508 | 10.50% | 22.58% | 10.55% |
| `read-request-line!` | 344 | 7.11% | 29.69% | 8.87% |
| `caching-file-handler.handle-request!` | 246 | 5.09% | 34.78% | 8.19% |
| `stream-socket-shutdown` | 174 | 3.60% | 38.38% | 3.99% |
| `write-header!` | 131 | 2.71% | 41.09% | 4.05% |
| `new-request` | 129 | 2.67% | 43.76% | 9.43% |
| `profile-mux.request-handler` (benchmark wrapper) | 120 | 2.48% | 46.24% | 2.48% |
| `gerbil__runtime__mop#` | 109 | 2.25% | 48.49% | 2.27% |
| `response-handler.write!` | 92 | 1.90% | 50.39% | 7.38% |

Four more continuations enter the top ten when ranked by inclusive share:
`read-headers!` (10.84%), the rotate sink's background thread (9.62%),
`write-request-log` (8.02%) and `sink-output-buffer.close` (4.45%).

### Binding the byte-reader method outside the parser loop

We compared ordinary `reader.read-u8` with binding its receiver and method
once before the loop. In eight paired byte-reading runs, hoisting reduced
source-backed throughput from 149.8 to 143.7 million bytes/s (−4.0%).
Memory readers measured 153.6 versus 152.7 million bytes/s, and delimited
readers measured 22.1 million bytes/s in both versions.

The logged 1 KiB HTTP workload measured 23,868 requests/s with ordinary
dispatch and 23,881 with hoisting (+0.05%). Each won five of ten paired
rounds of 72,000 requests. The parser retains ordinary dispatch.

### Separating file handling from the rest of the request

On the workstation we compared the ordinary file route with a closure serving
the same 1,024 bytes and content type from memory. Both routes went through the
dynamic mux with access logging enabled. Each cell is the median of eight
interleaved rounds of 72,000 fresh connections.

| Workstation worker | File, req/s | Closure, req/s |
| --- | ---: | ---: |
| Installed v0.18.2 | 38,452 | 39,344 |
| v0.19 | 23,393 | 25,792 |

The closure recovers about 2,400 req/s on v0.19. On that route v0.19 still
trailed v0.18.2 by 34%. Other builds were running during this experiment, so we
moved the v0.19 comparisons to a separate ARM64 machine. The historical
comparison is limited to x86-64, where both releases were installed.

## Single-worker experiments on Spark

The worker ran on a Cortex-X925 (CPU 5) and four ApacheBench clients ran on
separate Cortex-A725 cores (CPUs 10–13) under Linux 6.17. Each client opened
eight connections concurrently and made 18,000 fresh connections per round.
All variants served the same warm 1 KiB file through the dynamic mux and the
ordinary file handler, with the same request log, backlog and response buffer.
We rotated all six variants through every position in the running order.

| Change from modular baseline | Median req/s | Change |
| --- | ---: | ---: |
| Modular baseline | 26,877 | — |
| One metadata lookup and a cached MIME header | 27,743 | +3.2% |
| Same file handler using the private Gambit metadata primitive | 27,722 | +3.1% |
| Write fixed response header lines as byte vectors | 27,021 | +0.5% |
| Private metadata variant plus fixed header writes | 28,112 | +4.6% |
| Compile the HTTP implementation as one module | 27,117 | +0.9% |

To isolate the metadata change, we repeated the 1 KiB comparison for six
rounds. The baseline served 27,010 req/s, one public `file-info` lookup per
request served 27,418 (+1.5%), and also caching the MIME header served
27,762 (+2.8%). The lookup alone won five of six paired rounds. Both file
handlers now resolve the MIME header at construction and check file metadata
once per request. Applications can register custom MIME types before creating
handlers.

The combined module included the parser, chunked I/O, request and response
handling, connection loop, dynamic mux, file and closure handlers, and request
log formatter. Both builds used `gxc -O` and shared the public HTTP interfaces,
status objects, and underlying socket, I/O and logging libraries. A local
fixnum declaration in the chunked module was omitted from the combined unit.
These fixed-length requests do not exercise the chunked path.

A second run rotated three workers through all six orderings and included
streaming files. Each cell gives median requests/s across six rounds.

| Worker | 1 KiB | 64 KiB | 1 MiB |
| --- | ---: | ---: | ---: |
| Modular baseline | 26,690 | 15,150 | 4,405 |
| One public metadata lookup and a cached MIME header | 27,431 | 15,667 | 4,331 |
| Single module | 26,798 | 15,194 | 4,364 |

We also profiled two runs of 96,000 successful 1 KiB requests per build.
The modular worker yielded 2,785 samples and the combined worker 2,803.
Self is the share sampled directly in a continuation. Inclusive is the share
of stacks containing it. These are the ten largest self shares in the modular
build, with the corresponding measurements from the combined build.

| Continuation | Modular self | Modular inclusive | Combined self | Combined inclusive |
| --- | ---: | ---: | ---: | ---: |
| `read-header!` | 15.15% | 15.15% | 16.23% | 16.27% |
| `server-handler` | 8.94% | 75.76% | 8.78% | 76.92% |
| `read-request-line!` | 6.86% | 8.51% | 7.24% | 8.95% |
| `##dynamic-env-bind` | 5.03% | 98.96% | 5.74% | 98.79% |
| `caching-file-handler.handle-request!` | 4.99% | 7.11% | 5.17% | 7.24% |
| `write-header!` | 3.95% | 6.32% | 3.39% | 5.46% |
| `gerbil__runtime__mop#` | 3.09% | 3.09% | 3.10% | 3.10% |
| `stream-socket-shutdown` | 2.87% | 3.16% | 2.35% | 2.71% |
| `write-string!` | 2.62% | 2.62% | 2.43% | 2.43% |
| `new-request` | 1.97% | 7.15% | 1.86% | 7.88% |

Header reading remains the largest individual cost in both builds. Combining
modules improved 1 KiB throughput in every paired round of the first run,
but the size of the gain was small and it disappeared for larger files.

## Reproducing a run

From the repository root, prepare a temporary document root:

```sh
bench=src/std/net/http/benchmarks/gxhttpd-throughput.py
work=$(mktemp -d)
python3 "$bench" --prepare "$work/www"
```

With a worker serving that directory on loopback, run:

```sh
python3 "$bench" --cpus 12,13,14,15 http://127.0.0.1:38471 "$work/results"
```

Choose disjoint physical cores for the workers and clients. Keep CPU placement,
access logging, connection policy and file storage fixed across revisions.
The driver checks each decoded payload, warms each file, then times three
rounds of 16,000, 8,000 or 2,000 total requests, depending on file size.
It divides completed requests by elapsed wall time across all four clients
and rejects failed or non-2xx requests. Each client report and a machine-readable
`summary.json` are retained in the results directory.
