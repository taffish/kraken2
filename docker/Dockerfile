# Match both native runner architectures. A pinned index is not a mirror:
# if absent, check registry/TLS, platform manifests and retention first.
FROM gcc:12-bookworm@sha256:f5f15b28d5621396c6b42f7266a61edb60669d19c801b72cc8e0cc2dc0b7dfa8 AS builder

ARG KRAKEN2_VERSION=2.17.2
ARG KRAKEN2_SOURCE_SHA256=84ff95cd6d8a4c9e93ab6bf1d9b3892099baaefb0277bcf2edc3eb4948566035
WORKDIR /tmp/build

# This tag has no leading v. Its upstream VERSION file still reads 2.17.1.
# Verify the archive, not just the banner. For a mismatch, check the release,
# commit 8c190b1b668825935dbf6dee5f969227dc8269bb and transfer integrity.
# Only restore the same verified bytes. Review new inputs, notices and both
# native builds before changing pins; never accept a new hash on retry.
RUN set -eu; \
    curl --http1.1 -fsSL --retry 5 --retry-delay 5 --retry-all-errors \
      --connect-timeout 30 --max-time 300 \
      "https://codeload.github.com/DerrickWood/kraken2/tar.gz/refs/tags/$KRAKEN2_VERSION" \
      -o kraken2.tar.gz; \
    printf '%s  kraken2.tar.gz\n' "$KRAKEN2_SOURCE_SHA256" | sha256sum -c -; \
    mkdir source; \
    tar -xzf kraken2.tar.gz -C source --strip-components=1; \
    install -d -m 0755 /opt/kraken2/bin /opt/kraken2/share/doc/kraken2 /opt/kraken2/share/licenses/kraken2; \
    MAKEFLAGS=-j2 source/install_kraken2.sh /opt/kraken2/bin; \
    install -m 0644 source/LICENSE source/src/kseq.h source/src/kvec.h source/src/hyperloglogplus.h /opt/kraken2/share/licenses/kraken2/; \
    cp -a source/README.md source/CHANGELOG.md source/docs /opt/kraken2/share/doc/kraken2/; \
    printf 'tag=%s\nsha256=%s\n' "$KRAKEN2_VERSION" "$KRAKEN2_SOURCE_SHA256" > /opt/kraken2/share/source.txt; \
    test -x /opt/kraken2/bin/merge

FROM debian:12-slim@sha256:e67eeead736ff7bbe258ef088bff683635c561b1fcfefad0806c1df4ab49ce0e AS runtime
LABEL maintainer="taffish@163.com"
ENV KRAKEN2_HOME=/opt/kraken2/bin \
    PATH=/opt/kraken2/bin:/usr/local/bin:/usr/bin:/bin \
    TAFFISH_ENV=TAFFISH \
    TAFFISH_NAME=kraken2

# APT is live, not pinned by the base digest. Check signed Bookworm
# metadata, package availability and dependencies on each architecture;
# dpkg output records the result, not a reproducible input lock.
RUN set -eu; \
    apt-get -o Acquire::Retries=5 update; \
    DEBIAN_FRONTEND=noninteractive apt-get -o Acquire::Retries=5 install -y --no-install-recommends \
      bash bzip2 ca-certificates coreutils findutils gawk grep gzip libgomp1 \
      ncbi-blast+ perl procps python3 rsync sed tar wget xz-utils zlib1g; \
    rm -rf /var/lib/apt/lists/*; \
    install -d -m 0755 /opt/kraken2 /usr/local/bin

COPY --from=builder /opt/kraken2/ /opt/kraken2/
RUN set -eu; \
    for tool in k2 kraken2 kraken2-build kraken2-inspect merge; do command -v "$tool"; done; \
    kraken2 --version; \
    k2 --version; \
    python3 -B -c 'import bz2, ctypes, gzip, lzma, ssl; ctypes.CDLL("/opt/kraken2/bin/libtax.so")'

WORKDIR /tmp

# Only an explicit user-approved kraken2-db prepare may fetch recipe assets.
# Keep IDs, URLs, sizes, SHA-256 values and rights together. On drift retain
# failed stages for inspection; restore matching bytes or review a new recipe.
# No external database, cache or network-dependent test belongs in this layer.
FROM runtime
COPY src/kraken2_storage.py /usr/local/bin/kraken2-db
COPY docker/smoke.py /opt/kraken2/smoke.py
RUN set -eu; \
    chmod 0755 /usr/local/bin/kraken2-db; \
    chmod 0644 /opt/kraken2/smoke.py; \
    kraken2-db --version; \
    python3 -IB -c 'from pathlib import Path; p=Path("/opt/kraken2/smoke.py"); compile(p.read_bytes(), str(p), "exec")'
