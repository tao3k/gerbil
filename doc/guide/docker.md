# Gerbil in Docker

A project that uses the typed prelude needs an image built from a
matching Gerbil revision. You can check an existing image with
`gerbil version` or build one from the same Git commit as your checkout.

## Build a development image

Here is a Dockerfile for a Debian-based development environment. The
build expects a revision reachable from the repository inside the
container. For a private branch, use a repository the builder can read.

```dockerfile
FROM debian:bookworm
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash build-essential ca-certificates git libssl-dev libsqlite3-dev zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*
ARG REPO=https://git.cons.io/mighty-gerbils/gerbil.git
ARG REV
ARG JOBS=4
RUN git clone "$REPO" /usr/src/gerbil \
    && cd /usr/src/gerbil \
    && git checkout "$REV" \
    && ./configure --enable-march= \
    && make -j"$JOBS" \
    && make install
ENV PATH="/opt/gerbil/bin:${PATH}"
WORKDIR /work
CMD ["gxi"]
```

From the Gerbil checkout, with the Dockerfile in the current directory,
pass the commit explicitly. Sending the Dockerfile on standard input
keeps the checkout and its build products out of the build context.

```sh
docker build --build-arg REV="$(git rev-parse HEAD)" -t gerbil-dev - < Dockerfile
docker run --rm gerbil-dev gerbil version
docker run --rm -it gerbil-dev
```

The empty `--enable-march=` leaves the target CPU choice to the C
compiler. The normal source build tunes for the build machine on
Linux. That's worth considering if you're going to run the image on
different hardware.

## Build a project

From the directory containing the project's `gerbil.pkg`, mount the
sources and run the same [project commands](./getting-started.md)
as on the host.

```sh
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp \
  -v "$PWD:/work" gerbil-dev sh -ec 'gerbil deps -i && gerbil build'
```

The build products land in the mounted project's `.gerbil` directory.
Use a fresh checkout if the host and the container have different
toolchains. Compiled modules are native code.
