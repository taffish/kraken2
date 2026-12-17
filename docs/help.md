taf-kraken2 2.17.2-r2
Classify local FASTA/FASTQ files using a compatible Kraken 2 database.

Quick start:
  taf-kraken2 --db ./db --report report.tsv --output calls.tsv reads.fq
  taf-kraken2 kraken2 --db ./db --paired r1.fq r2.fq
  taf-kraken2 kraken2-inspect --db ./db
  taf-kraken2 k2 classify --db ./db reads.fq
  taf-kraken2 kraken2 --db ./db /dev/stdin < reads.fq
  taf-kraken2 k2 classify --db ./db < reads.fq

Local project files (writable copy with matching taxonomy already in place)
  taf-kraken2 kraken2-build --db alpha --add-to-library mock.fa
  taf-kraken2 kraken2-build --build --db alpha --threads 1
  taf-kraken2 kraken2-inspect --db alpha
  Use k2 add-to-library and k2 build for the alternative front end.
  Keep the full project and its maps for k2 merge-classifications.
  Cleanup deletes library files and maps without confirmation.

Inputs and results:
  Supply an existing database directory with hash.k2d, opts.k2d and taxo.k2d.
  No production data are included or fetched by these commands.
  Use file paths. The default entry closes stdin. Use simple filenames for
  the classic tools; avoid spaces, commas and shell punctuation.
  --threads N       Use N positive worker threads.
  --paired          Supply corresponding files together, in mate order.
  --output FILE     Write per-fragment calls instead of printing them.
  --report FILE     Also write a summary by taxon. Use new, distinct paths.
  Do not use '-' as an output path. Check stderr and output row counts even
  after exit 0. Do not clean databases needed for later multi-database jobs.
  Use foreground commands only; do not use the optional persistent daemon.

Shared storage (optional):
  Use a dedicated physical directory owned by the installer. Check usage
  rights before preparing one trusted, versioned three-file JSON recipe.
  root="$HOME/.local/share/taffish/databases/kraken2/v1"
  mkdir -p -m 755 "$root"
  export TAFFISH_KRAKEN2_DB_INSTALL_PATH="$root"
  taf-kraken2 kraken2-db prepare --recipe plan.json --db-root /db-install \
    --allow-download --rights-reviewed --dry-run
  Remove --dry-run to install over HTTPS. For local files replace
  --allow-download with --source-dir ./db. Repeat the same plan to resume.
  unset TAFFISH_KRAKEN2_DB_INSTALL_PATH
  taf-kraken2 kraken2-db list --db-root /db
  taf-kraken2 kraken2-db verify --db-root /db --id demo--1

  Replace demo--1 with an installed ID. Discovery verifies all members
  using host Python 3. It mounts the root read-only, never selects a member.
  Set TAFFISH_KRAKEN2_DB_PATH to override the root. To bypass discovery
  for ordinary files set TAFFISH_KRAKEN2_DB_AUTO_MOUNT=0.
  TAFFISH_CONTAINER_BACKEND=docker taf-kraken2 --db /db/demo--1 reads.fq
  TAFFISH_CONTAINER_BACKEND=podman taf-kraken2 --db /db/demo--1 reads.fq
  TAFFISH_CONTAINER_BACKEND=apptainer taf-kraken2 --db /db/demo--1 reads.fq

Help and version:
  taf-kraken2 -h, --help         Read this help.
  taf-kraken2 -v, --version      Check the package version.
  taf-kraken2 --compile --db ./db reads.fq   Preview the shell without running.
  taf-kraken2 -- --help          Read the classic tool's help.
  taf-kraken2 -- --version       Upstream tag 2.17.2 still prints 2.17.1.
  taf-kraken2 k2 --help
  taf-kraken2 kraken2-build --help
  taf-kraken2 kraken2-db prepare --help
  https://github.com/taffish/kraken2#readme
