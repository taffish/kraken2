FROM gcc:12-bookworm AS builder

ARG KRAKEN2_VERSION=2.17.1
ARG KRAKEN2_SOURCE_SHA256=4dc64ead045b5ae9180731c260046aa37b6642244be085a9ba9b15db78ab442d

WORKDIR /tmp/build

RUN set -eux; \
    curl --http1.1 -fSL --retry 5 --retry-delay 5 --retry-all-errors \
      "https://github.com/DerrickWood/kraken2/archive/refs/tags/v${KRAKEN2_VERSION}.tar.gz" \
      -o kraken2.tar.gz; \
    echo "${KRAKEN2_SOURCE_SHA256}  kraken2.tar.gz" | sha256sum -c -; \
    mkdir source; \
    tar -xzf kraken2.tar.gz -C source --strip-components=1; \
    test "$(cat source/VERSION)" = "${KRAKEN2_VERSION}"; \
    install -d /opt/kraken2/bin; \
    source/install_kraken2.sh /opt/kraken2/bin; \
    install -d /opt/kraken2/share/doc/kraken2 /opt/kraken2/share/licenses/kraken2; \
    cp -a source/README.md source/CHANGELOG.md source/docs /opt/kraken2/share/doc/kraken2/; \
    cp -a source/data/README.md /opt/kraken2/share/doc/kraken2/data-README.md; \
    cp -a source/LICENSE /opt/kraken2/share/licenses/kraken2/LICENSE; \
    install -d /opt/kraken2/test-fixtures/taxonomy; \
    cp -a source/data/names.dmp source/data/nodes.dmp /opt/kraken2/test-fixtures/taxonomy/; \
    cp -a source/data/Lambda.fa /opt/kraken2/test-fixtures/lambda-reference.fa; \
    printf '>lambda_read\n' > /opt/kraken2/test-fixtures/lambda-read.fa; \
    sed -n '2p' source/data/Lambda.fa | cut -c 1-180 >> /opt/kraken2/test-fixtures/lambda-read.fa; \
    PATH="/opt/kraken2/bin:${PATH}" kraken2 --version 2>&1 | grep -Fx "Kraken version ${KRAKEN2_VERSION}" >/dev/null; \
    PATH="/opt/kraken2/bin:${PATH}" kraken2-build --version 2>&1 | grep -Fx "Kraken version ${KRAKEN2_VERSION}" >/dev/null; \
    PATH="/opt/kraken2/bin:${PATH}" kraken2-inspect --version 2>&1 | grep -Fx "Kraken version ${KRAKEN2_VERSION}" >/dev/null; \
    grep -F "SCRIPT_VERSION" /opt/kraken2/bin/k2 >/dev/null; \
    grep -F "${KRAKEN2_VERSION}" /opt/kraken2/bin/k2 >/dev/null

RUN set -eux; \
    export PATH="/opt/kraken2/bin:${PATH}"; \
    db=/opt/kraken2/test-fixtures/tiny-db; \
    install -d "${db}/taxonomy"; \
    cp /opt/kraken2/test-fixtures/taxonomy/names.dmp /opt/kraken2/test-fixtures/taxonomy/nodes.dmp "${db}/taxonomy/"; \
    kraken2-build --db "${db}" --add-to-library /opt/kraken2/test-fixtures/lambda-reference.fa --no-masking; \
    kraken2-build --db "${db}" --build --threads 1 --kmer-len 21 --minimizer-len 15 --minimizer-spaces 0; \
    kraken2-build --db "${db}" --clean; \
    test -s "${db}/hash.k2d"; \
    test -s "${db}/opts.k2d"; \
    test -s "${db}/taxo.k2d"; \
    kraken2 --db "${db}" --report /tmp/kraken2-tiny.report --output /tmp/kraken2-tiny.out /opt/kraken2/test-fixtures/lambda-read.fa; \
    grep -F "Escherichia virus Lambda" /tmp/kraken2-tiny.report >/dev/null; \
    grep -F "$(printf 'C\tlambda_read\t10710\t')" /tmp/kraken2-tiny.out >/dev/null; \
    kraken2-inspect --db "${db}" > /tmp/kraken2-tiny.inspect; \
    grep -F "Escherichia virus Lambda" /tmp/kraken2-tiny.inspect >/dev/null; \
    rm -f /tmp/kraken2-tiny.report /tmp/kraken2-tiny.out /tmp/kraken2-tiny.inspect

FROM debian:12-slim

LABEL maintainer="taffish@163.com"

ENV DEBIAN_FRONTEND=noninteractive
ENV KRAKEN2_HOME=/opt/kraken2/bin
ENV PATH=/opt/kraken2/bin:/usr/local/bin:/usr/bin:/bin

RUN set -eux; \
    for attempt in 1 2 3 4 5; do \
      if apt-get -o Acquire::Retries=5 update && \
        apt-get -o Acquire::Retries=5 install -y --no-install-recommends \
          bash \
          bzip2 \
          ca-certificates \
          coreutils \
          findutils \
          gawk \
          grep \
          gzip \
          libgomp1 \
          ncbi-blast+ \
          perl \
          procps \
          python3 \
          rsync \
          sed \
          tar \
          wget \
          xz-utils \
          zlib1g; then \
        break; \
      fi; \
      if [ "$attempt" = 5 ]; then exit 1; fi; \
      rm -rf /var/lib/apt/lists/*; \
      sleep 5; \
    done; \
    rm -rf /var/lib/apt/lists/*

COPY --from=builder /opt/kraken2 /opt/kraken2

RUN set -eux; \
    command -v kraken2; \
    command -v kraken2-build; \
    command -v kraken2-inspect; \
    command -v k2; \
    command -v classify; \
    command -v build_db; \
    command -v estimate_capacity; \
    command -v dump_table; \
    command -v lookup_accession_numbers; \
    command -v k2mask; \
    command -v blast_to_fasta; \
    command -v python3; \
    command -v perl; \
    command -v bash; \
    command -v wget; \
    command -v rsync; \
    command -v gzip; \
    command -v bzip2; \
    command -v xz; \
    command -v tar; \
    command -v find; \
    command -v xargs; \
    command -v sed; \
    command -v grep; \
    command -v awk; \
    command -v segmasker; \
    command -v dustmasker; \
    kraken2 --version 2>&1 | grep -Fx "Kraken version 2.17.1" >/dev/null; \
    kraken2-build --version 2>&1 | grep -Fx "Kraken version 2.17.1" >/dev/null; \
    kraken2-inspect --version 2>&1 | grep -Fx "Kraken version 2.17.1" >/dev/null; \
    k2 --version 2>&1 | grep -Fx "2.17.1" >/dev/null; \
    python3 -c "import bz2, gzip, lzma, ctypes, pathlib; root = pathlib.Path('/opt/kraken2/bin'); ctypes.CDLL(str(root / 'libtax.so')); print('python deps ok')"

RUN set -eux; \
    tmp=/tmp/kraken2-runtime-check; \
    rm -rf "${tmp}"; \
    mkdir -p "${tmp}"; \
    kraken2 \
      --db /opt/kraken2/test-fixtures/tiny-db \
      --report "${tmp}/report.tsv" \
      --output "${tmp}/output.tsv" \
      /opt/kraken2/test-fixtures/lambda-read.fa \
      >"${tmp}/stdout.log" 2>"${tmp}/run.log"; \
    test -s "${tmp}/report.tsv"; \
    test -s "${tmp}/output.tsv"; \
    grep -F "Escherichia virus Lambda" "${tmp}/report.tsv" >/dev/null; \
    grep -F "$(printf 'C\tlambda_read\t10710\t')" "${tmp}/output.tsv" >/dev/null; \
    kraken2-inspect \
      --db /opt/kraken2/test-fixtures/tiny-db \
      > "${tmp}/inspect.tsv" 2>"${tmp}/inspect.log"; \
    grep -F "Escherichia virus Lambda" "${tmp}/inspect.tsv" >/dev/null; \
    k2 classify \
      --db /opt/kraken2/test-fixtures/tiny-db \
      --output "${tmp}/k2-output.tsv" \
      --report "${tmp}/k2-report.tsv" \
      /opt/kraken2/test-fixtures/lambda-read.fa \
      >"${tmp}/k2-stdout.log" 2>"${tmp}/k2-run.log"; \
    grep -F "$(printf 'C\tlambda_read\t10710\t')" "${tmp}/k2-output.tsv" >/dev/null; \
    grep -F "Escherichia virus Lambda" "${tmp}/k2-report.tsv" >/dev/null; \
    rm -rf "${tmp}"

WORKDIR /root

ENV TAFFISH_ENV=TAFFISH
ENV TAFFISH_NAME=kraken2
