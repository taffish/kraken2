taf-kraken2 2.17.1-r1

Kraken 2 runtime for taxonomic classification of sequencing reads.

Usage:
  taf-kraken2 --db DB reads.fq.gz [kraken2 options...]
  taf-kraken2 kraken2 --db DB reads.fq.gz [kraken2 options...]
  taf-kraken2 kraken2-build [task option] --db DB [options...]
  taf-kraken2 kraken2-inspect --db DB [options...]
  taf-kraken2 k2 classify --db DB reads.fq.gz [options...]

Wrapper and upstream help:
  taf-kraken2 --help          show this TAFFISH help text
  taf-kraken2 --version       show the TAFFISH package version
  taf-kraken2 --compile ...   print generated shell instead of running it
  taf-kraken2 -- --help       show default upstream kraken2 help
  taf-kraken2 -- --version    show default upstream kraken2 version
  taf-kraken2 kraken2 --help
  taf-kraken2 kraken2 --version

Command-mode helpers:
  taf-kraken2 kraken2-build --help
  taf-kraken2 kraken2-inspect --help
  taf-kraken2 k2 --help
  taf-kraken2 k2 classify --help
  taf-kraken2 k2mask -h
  taf-kraken2 segmasker -help
  taf-kraken2 dustmasker -help
  taf-kraken2 blast_to_fasta -h

Database:
  Production Kraken 2 databases are not bundled. Pass a compatible database
  directory with --db. A built database normally contains hash.k2d, opts.k2d,
  and taxo.k2d.

  Standard database builds download NCBI taxonomy and reference libraries, need
  network access, and can require large persistent storage.

Examples:
  Classify reads:
    taf-kraken2 --db "$PWD/kraken2-db" --threads 8 \
      --report sample.report.tsv --output sample.kraken.tsv reads.fq.gz

  Equivalent explicit command-mode form:
    taf-kraken2 kraken2 --db "$PWD/kraken2-db" --threads 8 reads.fq.gz

  Classify paired-end reads:
    taf-kraken2 --db "$PWD/kraken2-db" --paired reads_R1.fq.gz reads_R2.fq.gz

  Inspect a database:
    taf-kraken2 kraken2-inspect --db "$PWD/kraken2-db" --skip-counts > db.inspect.tsv

  Build a standard database:
    taf-kraken2 kraken2-build --standard --threads 24 --db "$PWD/kraken2-db"
    taf-kraken2 kraken2-build --clean --db "$PWD/kraken2-db"

  Build a small custom database:
    taf-kraken2 kraken2-build --download-taxonomy --db "$PWD/custom-db"
    taf-kraken2 kraken2-build --add-to-library genome.fna --db "$PWD/custom-db"
    taf-kraken2 kraken2-build --build --threads 8 --db "$PWD/custom-db"

  Use the newer k2 interface:
    taf-kraken2 k2 classify --db "$PWD/kraken2-db" reads.fq.gz
    taf-kraken2 k2 classify --db "$PWD/db1,$PWD/db2" reads.fq.gz

Inputs and outputs:
  kraken2 classifies FASTA or FASTQ reads and supports regular gzip/bzip2
  input files. k2 classify also supports xz input through Python libraries.
  Default output is a tab-delimited classification stream; --report writes a
  Kraken-style taxonomic report.

Stdin note:
  The short default form closes stdin intentionally, which is safer in shell
  loops and TAFFISH flows. Use explicit input file paths. The explicit
  "taf-kraken2 kraken2 ..." form is available for command-mode consistency.

Runtime and boundaries:
  The image includes Kraken 2 2.17.1, compiled helpers, libtax.so, Python 3,
  Perl, wget, rsync, compression tools, shell utilities, NCBI BLAST+ masking
  helpers, and a tiny offline lambda-virus fixture database for smoke only.

  This app does not bundle production databases, run Bracken, make Krona plots,
  choose classification thresholds, or manage project provenance.

License:
  TAFFISH packaging files are Apache-2.0. Upstream Kraken 2 is MIT licensed.
  Cite Wood, Lu, and Langmead 2019 and the reference database used.
