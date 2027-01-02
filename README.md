# Kraken 2

Kraken 2 provides taxonomic classifications and summary reports for sequencing reads.

Kraken 2 is developed by the [Kraken 2 project](https://github.com/DerrickWood/kraken2). [TAFFISH](https://taffish.com) maintains this package and its container images.

> If you find TAFFISH useful in your research, please [cite our paper](https://doi.org/10.1093/bioinformatics/btag825).

**TAFFISH Tool** · `kraken2` · `2.17.2-r2`

📖 **Usage guide** — See how to install and use this version on [TAFFISH Hub](https://taffish.github.io/en/apps/kraken2/2.17.2-r2/).\
📦 **Container images** — Available on [Docker Hub](https://hub.docker.com/r/taffish/kraken2) and [GHCR](https://github.com/taffish/kraken2/pkgs/container/kraken2).

**[Installation](#installation) · [Data and Databases](#data-and-databases) · [Quick Start](#quick-start) · [Usage](#usage) · [Inputs and Outputs](#inputs-and-outputs) · [Technical Details](#technical-details) · [Citation](#license-and-citation)**

## What's Included

Kraken 2 release 2.17.2 still reports 2.17.1. Name a program after the launcher.

- **Classification** — Only the implicit default closes standard input. Explicit `kraken2` and the newer `k2` interface can read streams.
- **Databases** — `kraken2-build` and `kraken2-inspect` are the classic utilities. `kraken2-db` manages separate database files from local sources or explicit downloads.

Upstream download commands can access the network. Database cleanup deletes library files and maps without confirmation. Use foreground commands only.

## Installation

New to TAFFISH? [Install TAFFISH](https://github.com/taffish/taffish-docs/blob/main/en/quick-start.en.md#install-taffish) and prepare a supported container backend first.

Container platforms: `linux/amd64`, `linux/arm64`.

```sh
taf update
taf install kraken2 2.17.2-r2
```

## Data and Databases

<details>
<summary>Resources, Databases, and Platform</summary>

For a project directory use `--db ./db` directly. Set
`TAFFISH_KRAKEN2_DB_AUTO_MOUNT=0` if the machine also has a managed root
you do not want to use. No host Python is needed for this path.

#### Pin one member

Use `kraken2-db` when a trusted maintainer can pin a compatible **flat**
three-file set. It does not follow moving aliases or unpack public archives.
An archive URL cannot replace three individual file URLs. For archive-only
collections, follow the provider's terms and instructions separately; use
the resulting project directory directly. A file hash is neither a grant of
rights nor proof of compatibility.

A recipe has this shape. The sizes, hashes and reserved URLs below are
placeholders. Replace all of them with independently verified values,
including for local imports. Do not use credentials in URLs or notices.

```json
{
  "schema": "taffish.kraken2.recipe.v1",
  "id": "demo",
  "version": "1",
  "source": "Replace with the provider, release and compatible tool version",
  "license": "Replace with the applicable data terms and attribution",
  "files": [
    {"name":"hash.k2d","size":101,"sha256":"0000000000000000000000000000000000000000000000000000000000000000","url":"https://example.invalid/1/hash.k2d"},
    {"name":"opts.k2d","size":102,"sha256":"1111111111111111111111111111111111111111111111111111111111111111","url":"https://example.invalid/1/opts.k2d"},
    {"name":"taxo.k2d","size":103,"sha256":"2222222222222222222222222222222222222222222222222222222222222222","url":"https://example.invalid/1/taxo.k2d"}
  ]
}
```

Use a permanent ID and version (each 1–64 ASCII letters, digits, dots,
underscores or hyphens; start and end with a letter or digit; no `..`,
`--` or reserved `all`). Supply positive byte counts, lowercase SHA-256 and
direct HTTPS URLs without redirects, queries or fragments. Prepare one ID
at a time. No complete family or remote database is selected by default.

#### Prepare once

The installer should own a dedicated physical directory outside the working
tree, with no symlink components, group write or world write. Use a filesystem
with reliable file locks and atomic no-replace rename. For a personal library:

```sh
root="$HOME/.local/share/taffish/databases/kraken2/v1"
mkdir -p -m 755 "$root"
unset TAFFISH_KRAKEN2_DB_PATH
export TAFFISH_KRAKEN2_DB_INSTALL_PATH="$root"
taf-kraken2 kraken2-db prepare --db-root /db-install --recipe plan.json \
  --source-dir ./db --rights-reviewed --dry-run
```

A dry run displays the member, destination, payload size and reserve. It
checks the recipe and existing library, not the source bytes. Remove
`--dry-run` to install. For an explicitly authorized HTTPS transfer, replace
`--source-dir ./db` with `--allow-download`. These are mutually exclusive.
Acknowledge `--rights-reviewed` only after checking the data license.
Unset the write setting when done:

```sh
unset TAFFISH_KRAKEN2_DB_INSTALL_PATH
taf-kraken2 kraken2-db list --db-root /db
taf-kraken2 kraken2-db verify --db-root /db --id demo--1
```

For site-wide reuse, have one trusted administrator prepare a dedicated
root in the same way, with readable files and traversable parents for
authorized readers. Set permissions on the root to limit access. Each
`id--version` directory is 0755 and files are 0644. The root holds managed
members and pending transactions only. A member includes `recipe.json`,
`RESOURCE_LICENSE.txt`, `manifest.json` and a `READY` manifest checksum.
The manifest records file identities, provenance, rights and sizes.

Budget for the remaining bytes, metadata, a 16 MiB reserve, and any local
sources you retain. Transfers are serial, with a 45 s socket timeout and
up to three requests per file on transient failures. Rerun the identical
recipe after interruption; HTTPS resumption requires exact range support.
Incomplete `.pending.*` directories are not listed as usable. Promotion is
atomic; a verified repeat is a no-op. A changed recipe needs a new version.
There is no force overwrite. If damaged, preserve the evidence and have the
owner isolate the affected directory outside the root with all users stopped.

#### Read-only reuse

Discovery looks for the first existing root in this order:

1. `$HOME/.local/share/taffish/databases/kraken2/v1`
2. `/usr/local/share/taffish/databases/kraken2/v1`
3. `/opt/taffish/databases/kraken2/v1`

Set `TAFFISH_KRAKEN2_DB_PATH` to override discovery. Use an existing
absolute host directory; do not use `/`, colons, commas or control characters.
Read paths resolve to their physical location. Discovery uses **host Python
3** to check the entire managed inventory, including all complete members'
bytes, on each launch. Allow time for this I/O. An invalid, busy or empty
root stops the command instead of trying the next root. With none present,
normal project use needs no configuration.

The wrapper mounts the verified root read-only at `/db`. It never inserts
`--db`; specify the exact member yourself. Do not use the installation
setting for normal use: `TAFFISH_KRAKEN2_DB_INSTALL_PATH` requests a writable
`/db-install` even when discovery is off. Do not set both path variables.
The helper uses cooperative locks. Only trust roots controlled by a reliable
owner; coordinate upgrades outside active jobs. A check before launch is
not a lock for the job's lifetime.

</details>

## Quick Start

Check the available commands in the bundled `k2` interface.

```sh
taf-kraken2-v2.17.2-r2 k2 --help
```

Read the native usage text in the terminal. The launcher has a separate help page.

## Usage

With an existing local database and input file in the working directory:

```sh
taf-kraken2 --db ./db --report report.tsv --output calls.tsv reads.fq
taf-kraken2 kraken2-inspect --db ./db
taf-kraken2 -- --help
taf-kraken2 k2 --help
```

For a finite, uncompressed stream, use one of these explicit commands.
Replace `reads.fq` with your input. Close the stream at the end.

```sh
taf-kraken2 kraken2 --db ./db /dev/stdin < reads.fq
taf-kraken2 k2 classify --db ./db < reads.fq
```

#### Work with local projects

Start with a fresh writable project directory, separate from managed
storage. It must already contain the matching taxonomy under `taxonomy/`
(`names.dmp` and `nodes.dmp`). Use a local FASTA with compatible identifiers
and the corresponding accession maps if needed. The two routes below use
separate projects. Choose one route for a project.

```sh
taf-kraken2 kraken2-build --db alpha --add-to-library mock.fa
taf-kraken2 kraken2-build --build --db alpha --threads 1
taf-kraken2 kraken2-inspect --db alpha

taf-kraken2 k2 add-to-library --db beta --file mock.fa
taf-kraken2 k2 build --db beta --threads 1
taf-kraken2 k2 inspect --db beta
```

Check `library/added` after adding the file. A repeated path can be skipped
by `k2` or copied again by the classic tool. After building, check all three
index files and read back a known input. The classic builder prints stage
progress on stdout and diagnostics on stderr. Failed builds may leave files.
Keep the full directories for later merges.

#### Combine two results

Use two compatible, complete projects with matching taxonomy and their
original `seqid2taxid.map` files. Separate their paths with one comma and
no spaces. To read the same file against both, run

```sh
taf-kraken2 k2 classify --db alpha,beta --output joint.tsv probe.fa
```

If you already have default call tables for exactly the same fragments
in the same order, supply them in database order. Keep the originals and
write to a fresh destination.

```sh
taf-kraken2 k2 merge-classifications --db alpha,beta --output combined.tsv alpha.tsv beta.tsv
```

Compare each output identifier and row count with the original input.
Neither operation accepts two summary reports in place of the calls.
Allow space for temporary files. A managed three-file set lacks the
mapping and taxonomy files required here.

**Cleanup deletes files without confirmation.** Use only a disposable copy
after verifying an independent backup. Both `kraken2-build --clean` and
`k2 clean` delete library and taxonomy files and the sequence mapping. The latter
also clears files under `data` and deletes `prelim_map.txt` if present.
Empty directories and `estimated_capacity` can remain. Check the entire
copy for links before cleanup. Recheck the three retained files
against the original before single-index use. Never clean shared storage.

### Command Mode

An option first runs the classic `kraken2` entry. This entry closes stdin;
use files. A leading executable such as `kraken2`, `k2` or `kraken2-db`
selects command mode instead. Use `--` before the default tool's help or
version flag. Preview the generated command with
`taf-kraken2 --compile --db ./db reads.fq`.

Use simple filenames. The default script can expand a literal dollar sign
even inside a quoted argument. A missing file can then produce **zero rows
and exit 0**. Rename such files if possible. For paths that need quoting, use
the explicit executable and preserve the inner shell quotes, for example
`taf-kraken2 kraken2 --db ./db "'my reads.fq'"`. Do not pass untrusted
text as shell syntax. Avoid punctuation in paths used by upstream scripts.

### Backend Usage and Capability Matrix

These commands assume the member `demo--1` was prepared. Replace the ID
and ensure the host path is visible to the engine or VM.

```sh
TAFFISH_CONTAINER_BACKEND=docker taf-kraken2 --db /db/demo--1 reads.fq
TAFFISH_CONTAINER_BACKEND=podman taf-kraken2 --db /db/demo--1 reads.fq
TAFFISH_CONTAINER_BACKEND=apptainer taf-kraken2 --db /db/demo--1 reads.fq
```

| Capability | Docker | Podman | Apptainer | Conditions |
| --- | --- | --- | --- | --- |
| Local files and managed reads | User ID, volume | keep-id, volume | Caller, bind | Readable files and visible parents |
| Explicit installation | Writable volume | Writable volume | Writable bind | Owner access, space and filesystem support |
| Manual read-only mount | `--volume` | `--volume` | `--bind` | Site policy must allow the paths |

For a manual fallback, unset both app path variables. With a trusted
physical path such as `/srv/k2`, run **one** of the following. Adapt the
per-run arguments to your site. Manual binds bypass host verification;
`kraken2-db list` still checks the inventory inside the container.

```sh
TAFFISH_KRAKEN2_DB_AUTO_MOUNT=0 TAFFISH_CONTAINER_BACKEND=docker \
  TAFFISH_DOCKER_RUN_ARGS=--volume=/srv/k2:/user-db:ro \
  taf-kraken2 kraken2-db list --db-root /user-db
TAFFISH_KRAKEN2_DB_AUTO_MOUNT=0 TAFFISH_CONTAINER_BACKEND=podman \
  TAFFISH_PODMAN_RUN_ARGS=--volume=/srv/k2:/user-db:ro \
  taf-kraken2 kraken2-db list --db-root /user-db
TAFFISH_KRAKEN2_DB_AUTO_MOUNT=0 TAFFISH_CONTAINER_BACKEND=apptainer \
  TAFFISH_APPTAINER_RUN_ARGS=--bind=/srv/k2:/user-db:ro \
  taf-kraken2 kraken2-db list --db-root /user-db
```

### TAFFISH help

```sh
taf-kraken2-v2.17.2-r2 --help
```

See [this release on TAFFISH Hub](https://taffish.github.io/en/apps/kraken2/2.17.2-r2/) for the original help and, where available, structured guides, parameters and command previews.

## Inputs and Outputs

### Inputs

| Input | Contract |
| --- | --- |
| `--db` | Compatible directory with `hash.k2d`, `opts.k2d` and `taxo.k2d`. Keep other upstream build files if needed. |
| Files | Local FASTA or FASTQ; supply corresponding mates together for `--paired`. Keep paths accessible to the container. |
| Recipe | Optional JSON for the storage helper only. Not required for an existing project directory. |

### Output Notes

Per-fragment calls normally go to stdout. `--output FILE` redirects them.
`--report FILE` requests the separate taxon summary. Use fresh, distinct
filenames. In the classic interface `--output -` suppresses calls and
`--report -` can create a file literally named `-`. Neither is a reliable
way to request stdout. Inspect stderr, file contents and expected record
counts: a parent process can return success even if a child failed.

The default call columns give status (`C` or `U`), identifier, taxon ID,
length in bases and the support string. A pair contributes one row with two
lengths. The default sample report gives the percentage of all fragments
in the clade, clade count, direct count, rank code, taxon ID and name.
Inspection describes index contents and counts minimizers instead.

## Technical Details

Release: [v2.17.2-r2](https://github.com/taffish/kraken2/tree/v2.17.2-r2) · [Package manifest](https://github.com/taffish/kraken2/blob/71e2fef9e8b3885bd0e748c4caf0c3bb9827310a/taffish.toml) · Image: `ghcr.io/taffish/kraken2:2.17.2-r2`

<details>
<summary>Package overview</summary>

`taf-kraken2` runs [Kraken 2](https://github.com/DerrickWood/kraken2) with your
local files and a database you supply. For a quick reference use
`taf-kraken2 --help`. No database download, selection or update runs at startup.

</details>

<details>
<summary>What This App Packages</summary>

- Name: `kraken2`, kind: `tool`, command: `taf-kraken2`, version: `2.17.2-r2`.
- Image: `ghcr.io/taffish/kraken2:2.17.2-r2` for Linux amd64 and arm64.
- TAFFISH packaging: Apache-2.0. Upstream: MIT. Data terms are separate.
- Source: [release 2.17.2](https://github.com/DerrickWood/kraken2/releases/tag/2.17.2),
  commit `8c190b1b668825935dbf6dee5f969227dc8269bb`, archive SHA-256
  `84ff95cd6d8a4c9e93ab6bf1d9b3892099baaefb0277bcf2edc3eb4948566035`.

**Why does the program still say 2.17.1?** The release tag has no leading
`v`, and its [VERSION file](https://github.com/DerrickWood/kraken2/blob/2.17.2/VERSION)
still says `2.17.1`. The image builds the checksum-pinned release with the
upstream installer, without changing version strings or algorithms. Use
`taf-kraken2 --version` for the package revision, and record your database
identity separately.

**What changed in r2?** This documentation update expands the bundled
help-v1 forms and examples. The launcher selects the r2 image. The storage
helper reports the r2 version, and the smoke check verifies that version.
The upstream source, Dockerfile, runtime requirements, command behavior
and storage format are unchanged.

</details>

<details>
<summary>Scope</summary>

Use the classic file-oriented entry, the explicit tools or the newer
`k2` interface. The optional TAFFISH storage helper manages versioned sets of
three files. It does not build a catalog, choose a resource or set scientific
options. There is no GUI, report server or background service in this wrapper.

</details>

<details>
<summary>Container Contents</summary>

- `kraken2`, `kraken2-inspect`, `kraken2-build`, the Python `k2` front end,
  and their compiled helpers (including `merge` and `libtax.so`).
- `kraken2-db` (TAFFISH), Python 3, Perl, Bash, gzip, bzip2, xz, wget,
  rsync and the NCBI BLAST+ masking tools. The runtime is based on Debian 12;
  the compiler stays in the build stage.
- [Command reference](docs/interface.cwl) covers foreground analysis, local
  projects, inspection, storage and wrapper controls. Each task includes
  an example and explains where to find the result. Advanced options remain
  in the corresponding program's help.

</details>

<details>
<summary>Installation notes and alternatives</summary>

Install the exact
version and check the wrapper:

```sh
taf update
taf install kraken2 2.17.2-r2
taf-kraken2 --version
```

</details>

<details>
<summary>Boundaries</summary>

The managed set is for single-database use. Additional files required by
upstream multi-database operations, including mapping data, are not part of
this format. Keep the original build directory and a backup. Upstream
cleanup can leave a database usable on its own but break later merges.
Do not run cleanup or builders on a shared read-only member.

Only the foreground CLI is in scope. Do not use the optional persistent
daemon: separate launches need not share processes or temporary files.
Upstream download commands are distinct from the storage helper and may
need network access and large writable storage. No implicit database
download is performed by the wrapper. Basic CLI availability does not
certify every provider, data version, optional utility or network path.

</details>

<details>
<summary>Testing</summary>

Offline container checks use small synthetic files and cover command
availability, runtime identity, file I/O, inspection, compression, merging
and local storage. The image build uses lightweight installation and load
checks, not full datasets or architecture-specific numerical thresholds.

Both native builds passed the declared offline container checks. Docker
and Podman passed ordinary and read-only-root tests, including the actual
wrapper on each architecture. On Linux amd64, Apptainer also passed with
a locally converted read-only SIF. Wrapper checks covered help, version,
command preview, quoted arguments, installation into a writable bind,
verified read-only use, manual binds, denied writes and corrupt members.
There is no backend exception for this scope.

The local packaging builds reported 266,847,183 bytes (amd64) and
293,016,522 bytes (arm64) in Docker image inspection. These are not
download sizes. Most bytes are in the Debian runtime libraries, including
Perl, Python and the BLAST+ dependencies. The upstream program directory
is about 15 MiB on both platforms. The runtime includes the upstream
masking helpers; it does not retain a compiler or a production database.

Transfer tests used a controlled local HTTPS endpoint and synthetic bytes.
They do not validate a provider, production database, site policy, the
published image or scientific results.

</details>

## Troubleshooting

- If a storage check fails, check path priority, host Python, permissions
  and all member checksums. Do not edit `READY`. Use discovery opt-out
  for unrelated project work.
- If output is unexpectedly empty, check paths, quoting, child diagnostics,
  input count and matching file pairs. Work in a writable directory.
- For failed transfers check certificate trust, available space, server
  range support and the original pinned file. Never replace the expected
  checksum with the digest of a failed download.

## License and Citation

TAFFISH packaging: `Apache-2.0`.

Upstream license information: MIT.

TAFFISH packaging: [Apache-2.0](LICENSE). Kraken 2 retains its
[MIT license](https://github.com/DerrickWood/kraken2/blob/2.17.2/LICENSE)
and third-party notices. See `/opt/kraken2/share/licenses/kraken2` and
`/usr/share/doc` in the image.

Database licenses, redistribution terms and required acknowledgements vary
by provider and release. For example, see the
[Kraken index licensing notes](https://benlangmead.github.io/aws-indexes/licensing).
Review the terms of the exact data before download, internal sharing or
redistribution. Neither this package nor the helper grants data rights.
No external data are redistributed here.

Cite Wood, Lu and Langmead (2019), *Improved metagenomic analysis with
Kraken 2*, [doi:10.1186/s13059-019-1891-0](https://doi.org/10.1186/s13059-019-1891-0),
as well as the data sources you used.

### Citing TAFFISH

Han K et al. [TAFFISH: shell-native command-level reproducibility for bioinformatics](https://doi.org/10.1093/bioinformatics/btag825). *Bioinformatics*. 2026;42(12):btag825.
