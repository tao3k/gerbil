"""Measure a running static HTTP worker with concurrent, CPU-pinned ApacheBench clients.

Create the fixtures with --prepare DIRECTORY. Serve DIRECTORY on loopback, then run
this script with URL OUTPUT_DIRECTORY. Keep the client CPUs, concurrency, request
counts, logging and storage the same between runs. Each round uses fresh TCP
connections so the kernel can distribute the load over all SO_REUSEPORT listeners.
"""

import argparse
import concurrent.futures
import json
from pathlib import Path
import re
import statistics
import subprocess
import threading
import time
import urllib.request


FILES = {"small": (1024, 4000), "medium": (65536, 2000), "big": (1048576, 500)}


def payload(size):
    return bytes(size)


def measure(url, output, cpus, concurrency, rounds):
    output.mkdir(parents=True, exist_ok=False)
    summary = {}
    for name, (size, count) in FILES.items():
        target = url.rstrip("/") + "/" + name + ".txt"
        with urllib.request.urlopen(target, timeout=5) as response:
            if response.status != 200 or response.read() != payload(size):
                raise ValueError(f"wrong response for {target}")

        samples = []
        for trial in range(rounds + 1):
            requests = count if trial else 64
            barrier = threading.Barrier(len(cpus) + 1)

            def client(cpu):
                barrier.wait()
                result = subprocess.run(
                    ["taskset", "-c", str(cpu), "ab", "-q", "-n", str(requests),
                     "-c", str(concurrency), target],
                    capture_output=True, text=True, timeout=120,
                )
                report = result.stdout + result.stderr
                (output / f"{name}-{trial}-{cpu}.txt").write_text(report)
                result.check_returncode()
                for field, expected in (("Complete requests", requests), ("Failed requests", 0)):
                    match = re.search(rf"^{field}:\s+(\d+)", report, re.M)
                    if not match or int(match[1]) != expected:
                        raise RuntimeError(f"{target}: check {field} in report for CPU {cpu}")
                if "Non-2xx responses:" in report:
                    raise RuntimeError(f"{target} returned an HTTP error")

            with concurrent.futures.ThreadPoolExecutor(len(cpus)) as pool:
                futures = [pool.submit(client, cpu) for cpu in cpus]
                start = time.monotonic()
                barrier.wait()
                for future in futures:
                    future.result()
                elapsed = time.monotonic() - start
            if trial:
                samples.append(round(requests * len(cpus) / elapsed, 1))
        summary[name] = {"bytes": size, "requests_per_client": count,
                         "requests_per_second": samples, "median": statistics.median(samples)}
        print(name, summary[name], flush=True)
    (output / "summary.json").write_text(json.dumps(
        {"url": url, "client_cpus": cpus, "concurrency_per_client": concurrency,
         "results": summary}, indent=2) + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--prepare", type=Path)
    parser.add_argument("--cpus", default="12,13,14,15")
    parser.add_argument("--concurrency", type=int, default=8)
    parser.add_argument("--rounds", type=int, default=3)
    parser.add_argument("url", nargs="?")
    parser.add_argument("output", nargs="?", type=Path)
    args = parser.parse_args()
    if args.prepare:
        args.prepare.mkdir(parents=True, exist_ok=True)
        for name, (size, _) in FILES.items():
            (args.prepare / (name + ".txt")).write_bytes(payload(size))
    elif args.url and args.output:
        measure(args.url, args.output, [int(cpu) for cpu in args.cpus.split(",")],
                args.concurrency, args.rounds)
    else:
        parser.error("supply --prepare DIRECTORY or URL OUTPUT_DIRECTORY")
