# taf-kraken2

TAFFISH wrapper for [Kraken 2](https://github.com/DerrickWood/kraken2), a
taxonomic sequence classifier for metagenomic reads and other sequencing data.

This app packages upstream Kraken 2 `2.17.1-r1` from the official
`DerrickWood/kraken2` GitHub release. The software runtime is bundled; real
Kraken 2 databases remain external project data.

## Package Identity

- name: `kraken2`
- command: `taf-kraken2`
- version: `2.17.1-r1`
- kind: `tool`
- image: `ghcr.io/taffish/kraken2:2.17.1-r1`
- upstream: Kraken 2 tag `v2.17.1`
- runtime version: `Kraken version 2.17.1`
- default upstream command: `kraken2`
- default stdin: closed for `kraken2`; use explicit input files
- native platforms: `linux/amd64`, `linux/arm64`
- app license: Apache-2.0
- upstream software license: MIT

## Upstream Choice

This app uses the official upstream source archive:

- <https://github.com/DerrickWood/kraken2/releases/tag/v2.17.1>
- <https://github.com/DerrickWood/kraken2/archive/refs/tags/v2.17.1.tar.gz>

The Dockerfile pins the source archive SHA-256 checksum:

```text
4dc64ead045b5ae9180731c260046aa37b6642244be085a9ba9b15db78ab442d
```

Kraken 2's release stream uses unusual version jumps: after `2.1.6`, upstream
published `2.17.0` and `2.17.1`. The TAFFISH package follows the official
latest tag rather than normalizing that tag back to `2.1.x`.

## Installation

Install from the public TAFFISH Hub index:

```sh
taf update
taf install kraken2
```

Install the exact release:

```sh
taf install kraken2 2.17.1-r1
```

For local testing before the app is published to the public index:

```sh
taf install --from .
```

## Database Boundary

Production Kraken 2 databases are not bundled in this image. A Kraken 2
database is versioned scientific data and can be very large, so it should live
in a persistent host/project directory and be passed with `--db`.

Kraken 2 expects a database directory containing at least:

- `hash.k2d`
- `opts.k2d`
- `taxo.k2d`

Database-building intermediates such as `taxonomy/`, `library/`, and
`seqid2taxid.map` may also be present before `kraken2-build --clean`.

Use a prebuilt compatible database:

```sh
taf-kraken2 \
  --db "$PWD/kraken2-db" \
  --threads 8 \
  --report sample.report.tsv \
  --output sample.kraken.tsv \
  reads.fq.gz
```

Build a standard database in a persistent local directory:

```sh
mkdir -p kraken2-db
taf-kraken2 kraken2-build --standard --threads 24 --db "$PWD/kraken2-db"
taf-kraken2 kraken2-build --clean --db "$PWD/kraken2-db"
```

The standard build downloads NCBI taxonomy and reference libraries and may use
roughly 100 GB of disk during creation. It needs network access and enough
temporary storage. For reproducible projects, record the database source,
download/build date, command line, Kraken 2 version, and checksums or database
manifest.

Build a small custom database from local FASTA:

```sh
mkdir -p custom-db
taf-kraken2 kraken2-build --download-taxonomy --db "$PWD/custom-db"
taf-kraken2 kraken2-build --add-to-library genome1.fna --db "$PWD/custom-db"
taf-kraken2 kraken2-build --build --threads 8 --db "$PWD/custom-db"
taf-kraken2 kraken2-build --clean --db "$PWD/custom-db"
```

The image includes `wget`, `rsync`, `gzip`, `bzip2`, `xz`, `tar`, common shell
utilities, Python 3, Perl, and NCBI BLAST+ masking helpers so upstream database
download/build commands can run in the same app environment. Network access is
still controlled by the selected TAFFISH container backend and runtime policy.

## Basic Usage

Show TAFFISH wrapper help and version:

```sh
taf-kraken2 --help
taf-kraken2 --version
taf-kraken2 --compile
```

Show upstream Kraken 2 help and version:

```sh
taf-kraken2 -- --help
taf-kraken2 -- --version
taf-kraken2 kraken2 --help
taf-kraken2 kraken2 --version
taf-kraken2 kraken2-build --version
taf-kraken2 kraken2-inspect --version
taf-kraken2 k2 --version
```

Classify reads:

```sh
taf-kraken2 \
  --db "$PWD/kraken2-db" \
  --threads 8 \
  --report sample.report.tsv \
  --output sample.kraken.tsv \
  reads.fq.gz
```

Classify paired-end reads:

```sh
taf-kraken2 \
  --db "$PWD/kraken2-db" \
  --threads 16 \
  --paired \
  --report sample.report.tsv \
  --output sample.kraken.tsv \
  reads_R1.fq.gz reads_R2.fq.gz
```

Write classified and unclassified reads:

```sh
taf-kraken2 \
  --db "$PWD/kraken2-db" \
  --threads 8 \
  --classified-out classified#.fq \
  --unclassified-out unclassified#.fq \
  --paired \
  reads_R1.fq reads_R2.fq
```

Inspect a database:

```sh
taf-kraken2 kraken2-inspect --db "$PWD/kraken2-db" --skip-counts > db.inspect.tsv
```

Use the newer upstream `k2` interface:

```sh
taf-kraken2 k2 classify \
  --db "$PWD/kraken2-db" \
  --threads 8 \
  --report sample.report.tsv \
  --output sample.kraken.tsv \
  reads.fq.gz
```

Starting with upstream `2.17.0`, `k2 classify` can classify across multiple
NCBI-style databases by giving comma-separated database paths:

```sh
taf-kraken2 k2 classify \
  --db "$PWD/db1,$PWD/db2" \
  --threads 8 \
  --output merged.kraken.tsv \
  reads.fq.gz
```

## Command Mode

The default upstream command is `kraken2`. Normal classification options can be
passed directly:

```sh
taf-kraken2 --db "$PWD/kraken2-db" reads.fq.gz
```

Because `command_mode = true`, a first non-option argument is treated as an
executable inside the same container. Use that form for helper commands and
runtime dependency probes. The explicit `taf-kraken2 kraken2 ...` form is also
available; the shorter default form is preferred in shell loops and TAFFISH
flows because it closes stdin intentionally.

```sh
taf-kraken2 kraken2 --db "$PWD/kraken2-db" reads.fq.gz
taf-kraken2 kraken2-build --help
taf-kraken2 kraken2-inspect --help
taf-kraken2 k2 --help
taf-kraken2 k2 classify --help
taf-kraken2 k2mask -h
taf-kraken2 segmasker -help
taf-kraken2 blast_to_fasta -h
```

Use `--` for option-leading arguments intended for the default upstream
command when they share names with TAFFISH wrapper options:

```sh
taf-kraken2 -- --help
taf-kraken2 -- --version
```

## Inputs And Outputs

`kraken2` classifies FASTA or FASTQ reads. It can auto-detect regular gzip and
bzip2 input files, or you can pass `--gzip-compressed` or
`--bzip2-compressed`. The `k2 classify` interface supports gzip, bzip2, and xz
inputs through Python's standard libraries.

The default `kraken2` entry closes stdin intentionally because Kraken 2 is a
file-oriented classifier and several no-file invocations keep stdin open when
the container runtime supplies interactive stdin. Use explicit FASTA/FASTQ
file paths instead of streaming reads into the default wrapper command.

Default Kraken 2 output is a tab-delimited classification stream. The main
columns are classification status (`C` or `U`), sequence id, taxon id,
sequence length, and minimizer/LCA mapping details. `--report` writes the
aggregate Kraken-style taxonomic report.

## What Is Packaged

The container installs:

- upstream Kraken 2 `2.17.1` scripts and compiled binaries
- `kraken2`, `kraken2-build`, `kraken2-inspect`, and `k2`
- compiled helpers including `classify`, `build_db`, `estimate_capacity`,
  `dump_table`, `lookup_accession_numbers`, `k2mask`, `blast_to_fasta`, and
  `libtax.so`
- Python 3 and Perl runtime support
- `wget`, `rsync`, `gzip`, `bzip2`, `xz`, `tar`, `find`, `xargs`, `sed`,
  `grep`, `awk`, and related shell utilities used by upstream scripts
- NCBI BLAST+ masking helpers `segmasker` and `dustmasker`
- a tiny offline lambda-virus fixture database under
  `/opt/kraken2/test-fixtures/` for build and smoke validation only

## Boundaries

This is a tool app, not a TAFFISH flow. It does not choose a Kraken 2 database,
download a production database during normal classification, manage project
provenance, run Bracken abundance estimation, run Krona visualization, or
decide biological thresholds. Those choices belong to the calling workflow or
project.

Database download/build commands such as `kraken2-build --standard`,
`kraken2-build --download-taxonomy`, `kraken2-build --download-library`, and
`k2 download-library` require network access and a persistent writable
database directory. Offline classification requires a database that has already
been prepared.

Protein database builds may require `segmasker` unless `--no-masking` is used.
The image includes NCBI BLAST+ masking helpers, but users remain responsible
for the licenses, provenance, and citations of any downloaded reference
libraries or special 16S/GTDB/BLAST-derived databases.

## Citation

For Kraken 2, cite:

- Wood, Lu, and Langmead. 2019. Improved metagenomic analysis with Kraken 2.
  Genome Biology. DOI: `10.1186/s13059-019-1891-0`.

Also cite any reference database, special database, or downstream abundance
tool used with Kraken 2.
