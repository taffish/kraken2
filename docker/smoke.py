"""Independent, offline software checks using only artificial records."""
import bz2
import ctypes
import gzip
import hashlib
import json
import lzma
import os
from pathlib import Path
import random
import subprocess
import sys
from tempfile import TemporaryDirectory

PREFIX = Path("/opt/kraken2")
ARCHIVE = "84ff95cd6d8a4c9e93ab6bf1d9b3892099baaefb0277bcf2edc3eb4948566035"


def check(ok, detail):
    if not ok:
        raise RuntimeError(detail)


def fail(stage, status, *logs):
    # Keep the failing child's status and diagnostic tail in the Index log.
    code = 128 - status if status < 0 else status or 1
    try:
        print(f"smoke-stage={stage} exit={code}", file=sys.stderr)
        for log in logs:
            if log:
                if isinstance(log, bytes):
                    log = log.decode("utf-8", errors="replace")
                print("\n".join(str(log)[-4096:].splitlines()[-50:]), file=sys.stderr)
    finally:
        raise SystemExit(code)


def run(*argv, expected=0, timeout=60):
    stage = f"{sys.argv[1]}:{argv[0]}"
    try:
        proc = subprocess.run(argv, stdin=subprocess.DEVNULL, capture_output=True,
                              text=True, errors="replace", timeout=timeout)
    except subprocess.TimeoutExpired as exc:
        fail(stage, 124, exc.stdout, exc.stderr, "timeout")
    except OSError as exc:
        fail(stage, 127 if isinstance(exc, FileNotFoundError) else 126, exc)
    if proc.returncode != expected:
        fail(stage, proc.returncode, proc.stdout, proc.stderr, f"expected status {expected}")
    return proc.stdout, proc.stderr


def fixture():
    db = Path("mock")
    taxonomy = db / "taxonomy"
    taxonomy.mkdir(parents=True)
    (taxonomy / "names.dmp").write_text(
        "1\t|\troot\t|\t\t|\tscientific name\t|\n"
        "42\t|\tTest item\t|\t\t|\tscientific name\t|\n")
    (taxonomy / "nodes.dmp").write_text(
        "1\t|\t1\t|\tno rank\t|\n42\t|\t1\t|\tspecies\t|\n")
    data = "".join(random.Random(42).choices("ACGT", k=512))
    Path("mock.fa").write_text(">mock|kraken:taxid|42\n" + data + "\n")
    Path("probe.fa").write_text(">example\n" + data[:100] + "\n>transport_probe\n" + "N" * 60 + "\n")
    run("kraken2-build", "--db", db, "--add-to-library", "mock.fa", "--no-masking")
    run("kraken2-build", "--db", db, "--build", "--threads", "1")
    for name in ("hash.k2d", "taxo.k2d", "opts.k2d"):
        check((db / name).stat().st_size > 0, name)
    return db


def identity():
    check((PREFIX / "share/source.txt").read_text() == f"tag=2.17.2\nsha256={ARCHIVE}\n", "source")
    for cmd in ("kraken2", "kraken2-build", "kraken2-inspect"):
        out, err = run(cmd, "--version")
        check(out.splitlines() == ["Kraken version 2.17.1",
                                   "Copyright 2013-2023, Derrick Wood (dwood@cs.jhu.edu)"], (out, err))
    check(run("k2", "--version")[0].strip() == "2.17.1", "upstream VERSION")
    check(run("kraken2-db", "--version")[0].strip() == "kraken2-db 2.17.2-r1", "resource version")
    check("merged_tax.k2d" in run("merge", "-h")[1], "merge binary")
    ctypes.CDLL(str(PREFIX / "bin/libtax.so"))


def tools():
    for cmd, token in ((["kraken2", "--help"], "--db"), (["kraken2-build", "--help"], "--build"),
                       (["kraken2-inspect", "--help"], "--db"), (["k2", "--help"], "merge-classifications"),
                       (["segmasker", "-help"], "segmasker"), (["dustmasker", "-help"], "dustmasker"),
                       (["blast_to_fasta", "-h"], "blast_volume")):
        check(token in "".join(run(*cmd)), cmd)
    _, err = run("k2mask", "-h", expected=1, timeout=10)
    check("usage: k2mask" in err, err)


def rows(text):
    found = [line.split("\t")[:3] for line in text.splitlines()]
    check(found == [["C", "example", "42"], ["U", "transport_probe", "0"]], found)


def probe(mode):
    if mode == "identity":
        return identity()
    if mode == "tools":
        return tools()
    db = fixture()
    if mode == "inspect":
        for cmd in (["kraken2-inspect"], ["k2", "inspect"]):
            out, _ = run(*cmd, "--db", db)
            check("Test item" in out, out)
    elif mode == "files":
        for cmd in (["kraken2"], ["k2", "classify"]):
            path = Path(cmd[0] + ".tsv")
            report = Path(cmd[0] + ".report")
            run(*cmd, "--db", db, "--output", path, "--report", report, "probe.fa")
            rows(path.read_text())
            check("Test item" in report.read_text(), report)
    elif mode == "compressed":
        for suffix, codec in (("gz", gzip), ("bz2", bz2), ("xz", lzma)):
            path = Path("probe.fa." + suffix)
            path.write_bytes(codec.compress(Path("probe.fa").read_bytes()))
            cmd = ["k2", "classify"] if suffix == "xz" else ["kraken2"]
            rows(run(*cmd, "--db", db, path)[0])
    elif mode == "merge":
        import shutil
        shutil.copytree(db, "second")
        run("k2", "classify", "--db", "mock,second", "--output", "joined.tsv", "probe.fa")
        rows(Path("joined.tsv").read_text())
    elif mode == "resources":
        root = Path.cwd() / "storage"
        root.mkdir(mode=0o755)
        entries = [dict(name=p.name, size=p.stat().st_size,
                        sha256=hashlib.sha256(p.read_bytes()).hexdigest(),
                        url="https://example.invalid/" + p.name) for p in sorted(db.glob("*.k2d"))]
        Path("plan.json").write_text(json.dumps(dict(
            schema="taffish.kraken2.recipe.v1", id="mock", version="1", source="Local",
            license="Synthetic test only", files=entries)))
        args = ["kraken2-db", "prepare", "--db-root", root, "--recipe", "plan.json",
                "--source-dir", db.resolve(), "--rights-reviewed"]
        run(*args, "--dry-run")
        check(not list(root.iterdir()), "dry run wrote into storage")
        run(*args)
        run(*args)
        run("kraken2-db", "verify", "--db-root", root, "--id", "mock--1")
        rows(run("kraken2", "--db", root / "mock--1", "probe.fa")[0])
    else:
        raise ValueError(mode)


if __name__ == "__main__":
    try:
        with TemporaryDirectory(prefix="k2-", dir="/tmp") as scratch:
            os.chdir(scratch)
            probe(sys.argv[1])
            os.chdir("/tmp")
    except Exception as exc:
        fail(sys.argv[1] if len(sys.argv) > 1 else "mode", 1, exc)
    print("PASS", sys.argv[1])
