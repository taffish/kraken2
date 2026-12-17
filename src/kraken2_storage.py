#!/usr/bin/python3 -I
"""Explicit immutable flat-file recipes. No default catalog, archive extraction or execution."""
import argparse
import contextlib
import ctypes
import fcntl
import hashlib
import http.client
import json
import os
from pathlib import Path
import re
import signal
import stat
import sys
import time
from urllib.error import HTTPError, URLError
from urllib.parse import urlsplit
from urllib.request import HTTPRedirectHandler, Request, build_opener

RECIPE = 'taffish.kraken2.recipe.v1'
SCHEMA = 'taffish.kraken2.db.v1'
FILES = {'hash.k2d', 'opts.k2d', 'taxo.k2d'}
METADATA = {'recipe.json', 'RESOURCE_LICENSE.txt', 'manifest.json', 'READY'}
PART = r'[A-Za-z0-9](?:[A-Za-z0-9_.-]{0,62}[A-Za-z0-9])?'
DIGEST = r'[0-9a-f]{64}'
PENDING = re.compile(r'\.pending\.(' + PART + '--' + PART + r')\.(' + DIGEST + ')')
BLOCK = 4 * 1024 ** 2
RESERVE = 16 * 1024 ** 2
MAX_RECIPE = 1024 ** 2
DIR = os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def canonical(obj):
    return json.dumps(obj, sort_keys=True, separators=(',', ':'), ensure_ascii=False).encode('utf-8')


def unique(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs), 'duplicate JSON key')
    return result


def recipe_from(data):
    require(len(data) <= MAX_RECIPE, 'recipe exceeds 1 MiB')
    doc = json.loads(data.decode('utf-8'), object_pairs_hook=unique)
    required = {'schema', 'id', 'version', 'source', 'license', 'files'}
    require(isinstance(doc, dict) and set(doc) == required and doc['schema'] == RECIPE,
            'expected schema ' + RECIPE + ' with id, version, source, license, files')
    for key in ('id', 'version'):
        value = doc[key]
        require(isinstance(value, str) and re.fullmatch(PART, value)
                and '..' not in value and '--' not in value and value.lower() != 'all',
                'invalid ' + key + ': choose one fixed component (1-64 characters)')
    for key in ('source', 'license'):
        value = doc[key]
        require(isinstance(value, str) and value.strip() and '\x00' not in value,
                'source and license notices required')
    require(isinstance(doc['files'], list), 'files must be an array')
    seen = set()
    for item in doc['files']:
        require(isinstance(item, dict) and set(item) == {'name', 'size', 'sha256', 'url'},
                'each file needs name, size, sha256 and url only')
        name = item['name']
        require(isinstance(name, str) and name in FILES - seen, 'duplicate or unsupported filename')
        seen.add(name)
        require(type(item['size']) is int and 0 < item['size'] < 2**63, 'invalid exact byte size')
        require(isinstance(item['sha256'], str) and re.fullmatch(DIGEST, item['sha256']),
                'lowercase SHA-256 required')
        url = item['url']
        require(isinstance(url, str) and re.fullmatch(r'https://[A-Za-z0-9.-]+(?::[0-9]+)?/[!-~]+', url)
                and not re.search(r'[?#\\]', url), 'expected a direct HTTPS URL without credentials, query or fragment')
        parts = urlsplit(url)
        require(parts.hostname and parts.port != 0 and all(re.fullmatch(r'[A-Za-z0-9](?:[-A-Za-z0-9]{0,61}[A-Za-z0-9])?', label)
                for label in parts.hostname.split('.')), 'invalid HTTPS hostname or port')
    require(seen == FILES, 'recipe must specify exactly ' + ', '.join(sorted(FILES)))
    doc['files'].sort(key=lambda i: i['name'])
    require(len(canonical(doc)) + 1 <= MAX_RECIPE, 'normalized recipe exceeds 1 MiB')
    return doc


def metadata(recipe):
    unit = recipe['id'] + '--' + recipe['version']
    raw = canonical(recipe)
    data = {'recipe.json': raw + b'\n',
            'RESOURCE_LICENSE.txt': (recipe['source'] + '\n\n' + recipe['license'] + '\n').encode('utf-8')}
    inventory = list(recipe['files']) + [
        dict(name=name, size=len(blob), sha256=digest(blob)) for name, blob in data.items()]
    record = dict(schema=SCHEMA, resource=unit, id=recipe['id'], version=recipe['version'],
                  source=recipe['source'], license=recipe['license'], recipe_sha256=digest(raw),
                  payload_bytes=sum(i['size'] for i in recipe['files']), files=inventory)
    data['manifest.json'] = canonical(record) + b'\n'
    data['READY'] = digest(data['manifest.json']).encode('ascii') + b'\n'
    return record, data


@contextlib.contextmanager
def directory(path):
    path = Path(path)
    require('..' not in path.parts and path.anchor != '//', 'use a physical path without ..')
    fd = os.open(path.anchor or '.', DIR)
    try:
        for name in path.parts[1 if path.anchor else 0:]:
            new = os.open(name, DIR, dir_fd=fd)
            os.close(fd)
            fd = new
        yield fd
    finally:
        os.close(fd)


@contextlib.contextmanager
def subdir(parent, name):
    fd = os.open(name, DIR, dir_fd=parent)
    try:
        yield fd
        require(os.path.samestat(os.fstat(fd), info(parent, name)), 'directory replaced: ' + name)
    finally:
        os.close(fd)


def info(parent, name):
    return os.stat(name, dir_fd=parent, follow_symlinks=False)


def snapshot(fd):
    # Reopen relative to this inode: a long-held directory handle can cache old entries.
    with subdir(fd, '.') as current:
        return set(os.listdir(current))


def same_file(parent, name, fd, owner=None, modes=None):
    st = os.fstat(fd)
    require(stat.S_ISREG(st.st_mode) and st.st_nlink == 1 and os.path.samestat(st, info(parent, name)),
            'expected one ordinary file: ' + name)
    if owner is not None:
        require(st.st_uid == owner and stat.S_IMODE(st.st_mode) in modes,
                'file owner or mode mismatch: ' + name)
    return st


@contextlib.contextmanager
def file_at(parent, name, owner=None, modes=None, write=False):
    flags = os.O_NOFOLLOW | os.O_NONBLOCK
    if write:
        flags |= os.O_RDWR | os.O_APPEND
        try:
            fd = os.open(name, flags | os.O_CREAT | os.O_EXCL, 0o600, dir_fd=parent)
        except FileExistsError:
            fd = os.open(name, flags, dir_fd=parent)
    else:
        fd = os.open(name, flags | os.O_RDONLY, dir_fd=parent)
    with os.fdopen(fd, 'r+b' if write else 'rb', buffering=0) as stream:
        before = same_file(parent, name, fd, owner, modes)
        yield stream
        after = same_file(parent, name, fd, owner, modes)
        if not write:
            require((before.st_size, before.st_mtime_ns, before.st_ctime_ns) ==
                    (after.st_size, after.st_mtime_ns, after.st_ctime_ns), 'changed while reading: ' + name)


def check_payload(stream, item):
    h = hashlib.sha256()
    stream.seek(0)
    for chunk in iter(lambda: stream.read(BLOCK), b''):
        h.update(chunk)
    require(stream.tell() == item['size'] and h.hexdigest() == item['sha256'],
            'size or SHA-256 mismatch: ' + item['name'])


def verify_member(fd, unit, uid):
    st = os.fstat(fd)
    require(st.st_uid == uid and stat.S_IMODE(st.st_mode) == 0o755,
            'member owner or mode mismatch: ' + unit)
    require(snapshot(fd) == FILES | METADATA, 'unexpected or missing contents: ' + unit)
    with file_at(fd, 'recipe.json', uid, (0o644,)) as src:
        recipe = recipe_from(src.read(MAX_RECIPE + 1))
    record, data = metadata(recipe)
    require(unit == record['resource'], 'wrong resource ID: ' + unit)
    for name, blob in data.items():
        with file_at(fd, name, uid, (0o644,)) as src:
            require(src.read(len(blob) + 1) == blob, 'metadata drift: ' + name)
    for item in recipe['files']:
        with file_at(fd, item['name'], uid, (0o644,)) as src:
            check_payload(src, item)
    require(snapshot(fd) == FILES | METADATA, 'member changed during validation')
    return record


def check_root(path, fd, writable):
    st = os.fstat(fd)
    with directory(path) as current:
        require(os.path.samestat(st, os.fstat(current)), 'storage root replaced')
    require(not st.st_mode & 0o022, 'root cannot be group or world writable')
    if writable:
        require(st.st_uid == os.geteuid() and st.st_mode & 0o200, 'write access requires an installer-owned writable root')
    return st.st_uid


@contextlib.contextmanager
def library(path, writable=False):
    require(path.is_absolute() and path != Path('/'), '--db-root must be an existing absolute physical directory, not /')
    with directory(path) as fd:
        uid = check_root(path, fd, writable)
        try:
            fcntl.flock(fd, (fcntl.LOCK_EX if writable else fcntl.LOCK_SH) | fcntl.LOCK_NB)
        except BlockingIOError as error:
            raise ValueError('storage root busy; retry when other operations finish') from error
        records, pending = {}, {}
        names = snapshot(fd)
        for name in sorted(names):
            if name.startswith('.'):
                match = PENDING.fullmatch(name)
                st = info(fd, name)
                require(match and stat.S_ISDIR(st.st_mode) and st.st_uid == uid
                        and stat.S_IMODE(st.st_mode) in (0o700, 0o755), 'unexpected hidden entry: ' + name)
                require(match[1] not in pending, 'multiple transactions for the same resource')
                pending[match[1]] = name
            else:
                with subdir(fd, name) as member:
                    records[name] = verify_member(member, name, uid)
        require(not (records.keys() & pending.keys()), 'both a prepared and a pending copy exist')
        require(snapshot(fd) == names, 'resource set changed during verification')
        check_root(path, fd, writable)
        yield fd, records, pending
        check_root(path, fd, writable)

class NoRedirect(HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        raise ValueError('redirect refused; pin the direct HTTPS URL in a new recipe')


def fetch(request):
    return build_opener(NoRedirect()).open(request, timeout=45)


def append(stream, data):
    while data:
        written = stream.write(data)
        require(written, 'write made no progress')
        data = data[written:]


def download(stream, item):
    # Never truncate, switch source, or append a complete response to an existing prefix.
    size = item['size']
    for attempt in range(3):
        offset = stream.seek(0, os.SEEK_END)
        require(offset <= size, 'oversize partial: ' + item['name'])
        if offset == size:
            return
        headers = {'Accept-Encoding': 'identity'}
        if offset:
            headers['Range'] = f'bytes={offset}-'
        request = Request(item['url'], headers=headers)
        try:
            with fetch(request) as response:
                require(response.geturl() == item['url'], 'response URL changed')
                require(response.headers.get('Content-Encoding', 'identity').lower() == 'identity',
                        'unexpected transfer encoding')
                if offset:
                    require(response.status == 206 and response.headers.get('Content-Range') ==
                            f'bytes {offset}-{size-1}/{size}', 'server did not honor exact resume range')
                else:
                    require(response.status == 200, 'expected a complete HTTPS response')
                remaining = size - offset
                length = response.headers.get('Content-Length')
                require(length is None or length == str(remaining), 'wrong response length')
                while remaining:
                    chunk = response.read(min(remaining, BLOCK))
                    if not chunk:
                        raise ConnectionError('short response')
                    append(stream, chunk)
                    remaining -= len(chunk)
                require(not response.read(1), 'response exceeds declared size')
                return
        except (URLError, http.client.HTTPException, TimeoutError, ConnectionError) as error:
            if isinstance(error, HTTPError):
                error.close()
                if error.code not in (408, 429, 500, 502, 503, 504):
                    raise
            if attempt == 2:
                raise
            print(f'kraken2-db: HTTPS interrupted: {error}; retry {attempt + 1}/2', file=sys.stderr)
            time.sleep(1 << attempt)


def offline(stream, source_dir, item):
    # Validate source before the first append, including any existing local prefix.
    with directory(source_dir) as source, file_at(source, item['name']) as src:
        check_payload(src, item)
        src.seek(0)
        stream.seek(0)
        for chunk in iter(lambda: stream.read(BLOCK), b''):
            require(src.read(len(chunk)) == chunk, 'offline partial prefix mismatch: ' + item['name'])
        for chunk in iter(lambda: src.read(BLOCK), b''):
            append(stream, chunk)


def promote(root, old, new):
    # Atomic directory no-replace only; no check-then-overwriting-rename fallback.
    libc = ctypes.CDLL(None, use_errno=True)
    name, flag = ('renameatx_np', 4) if sys.platform == 'darwin' else ('renameat2', 1)
    rename = getattr(libc, name, None)
    require(rename is not None, 'filesystem runtime lacks atomic no-replace rename')
    if rename(root, os.fsencode(old), root, os.fsencode(new), flag):
        code = ctypes.get_errno()
        raise OSError(code, os.strerror(code), new)


def mount_check(path):
    # /tmp is reserved for ephemeral smoke. Other Linux writes need an actual bind.
    if sys.platform != 'linux' or Path('/tmp') in path.parents:
        return
    with open('/proc/self/mountinfo', encoding='utf-8', errors='surrogateescape') as stream:
        for line in stream:
            raw = line.split(' - ', 1)[0].split()[4]
            mount = Path(re.sub(r'\\([0-7]{3})', lambda m: chr(int(m[1], 8)), raw))
            if mount not in map(Path, ('/', '/proc', '/sys', '/dev')) and (mount == path or mount in path.parents):
                return
    raise ValueError('persistent writes require a mounted host directory')


def space(fd, remaining):
    fs = os.fstatvfs(fd)
    free = fs.f_bavail * fs.f_frsize
    require(free >= remaining + RESERVE, f'insufficient space: need {remaining + RESERVE} bytes, have {free}')


def publish_mode(parent, name, fd, owner, old, new):
    # A shared filesystem can briefly return the pre-chmod mode by name.
    # Wait only for this transition, never for a changed owner or inode.
    os.fchmod(fd, new)
    os.fsync(fd)
    for delay in (0, 0.01, 0.04, 0.1, 0.25, 0.5):
        if delay:
            time.sleep(delay)
        held, named = os.fstat(fd), info(parent, name)
        require(os.path.samestat(held, named) and held.st_uid == named.st_uid == owner,
                'staging identity changed: ' + name)
        modes = {stat.S_IMODE(st.st_mode) for st in (held, named)}
        require(modes <= {old, new}, 'unexpected staging permissions: ' + name)
        if modes == {new}:
            return
    raise ValueError('staging permissions did not converge: ' + name)


def populate(root, fd, stage, name, recipe, data, source_dir):
    uid = check_root(root, fd, True)
    present = snapshot(stage)
    require(present <= FILES | METADATA, 'unexpected staging contents; inspect ' + name)
    sizes = {i['name']: i['size'] for i in recipe['files']}
    sizes.update({k: len(v) for k, v in data.items()})
    for filename in present:
        st = info(stage, filename)
        require(st.st_uid == uid and stat.S_ISREG(st.st_mode) and st.st_nlink == 1
                and stat.S_IMODE(st.st_mode) in (0o600, 0o644) and st.st_size <= sizes[filename],
                'unsafe or oversize partial: ' + filename)
        sizes[filename] -= st.st_size
    left = sum(sizes.values())
    for filename in sizes:
        space(fd, left)
        check_root(root, fd, True)
        require(os.path.samestat(os.fstat(stage), info(fd, name)), 'stage identity changed')
        with file_at(stage, filename, uid, (0o600, 0o644), write=True) as stream:
            if filename in data:
                blob = data[filename]
                stream.seek(0)
                prefix = stream.read(len(blob) + 1)
                require(blob.startswith(prefix), 'partial metadata mismatch: ' + filename)
                append(stream, blob[len(prefix):])
            else:
                item = next(i for i in recipe['files'] if i['name'] == filename)
                if sizes[filename] > 0:
                    if source_dir is None:
                        download(stream, item)
                    else:
                        offline(stream, source_dir, item)
                check_payload(stream, item)
            publish_mode(stage, filename, stream.fileno(), uid, 0o600, 0o644)
        left -= sizes[filename]
    publish_mode(fd, name, stage, uid, 0o700, 0o755)


def prepare(args):
    path = args.recipe
    with directory(path.parent) as parent, file_at(parent, path.name) as stream:
        recipe = recipe_from(stream.read(MAX_RECIPE + 1))
    record, data = metadata(recipe)
    unit, sha = record['resource'], record['recipe_sha256']
    name = '.pending.' + unit + '.' + sha
    root = args.db_root
    with library(root, writable=not args.dry_run) as (fd, records, pending):
        require(unit not in records or records[unit]['recipe_sha256'] == sha,
                'existing ID has a different recipe; use a new version')
        require(unit not in pending or pending[unit] == name, 'incomplete transaction for a different recipe')
        if args.dry_run:
            print(json.dumps(dict(recipe=recipe, resource=unit, recipe_sha256=sha,
                payload_bytes=record['payload_bytes'], reserve_bytes=RESERVE, destination=str(root / unit),
                allow_download=args.allow_download, source_dir=str(args.source_dir) if args.source_dir else None,
                complete=unit in records, pending=unit in pending), indent=2))
            return
        if unit in records:
            print('already complete: ' + str(root / unit))
            return
        mount_check(root)
        if unit not in pending:
            space(fd, record['payload_bytes'] + sum(map(len, data.values())))
            os.mkdir(name, mode=0o700, dir_fd=fd)
            os.fsync(fd)
        with subdir(fd, name) as stage:
            identity = os.fstat(stage)
            require(identity.st_uid == os.geteuid() and stat.S_IMODE(identity.st_mode) in (0o700, 0o755),
                    'unexpected staging owner or mode')
            populate(root, fd, stage, name, recipe, data, args.source_dir)
            require(verify_member(stage, unit, identity.st_uid) == record, 'staged resource identity changed')
        check_root(root, fd, True)
        require(os.path.samestat(identity, info(fd, name)), 'stage replaced before promotion')
        promote(fd, name, unit)
        os.fsync(fd)
        require(os.path.samestat(identity, info(fd, unit)), 'promoted member changed')
        check_root(root, fd, True)
    print('installed: ' + str(root / unit))


def main(argv):
    # The host validator accepts exactly one absolute path; no install action.
    if len(argv) == 1 and argv[0].startswith('/'):
        with library(Path(argv[0])) as (_, records, _):
            require(records, 'no complete resources')
        return
    parser = argparse.ArgumentParser(prog='kraken2-db', allow_abbrev=False,
        description='Prepare or check pinned flat files. No implicit downloads or overwrites.',
        epilog='Use an existing absolute physical root. Retry the same recipe to resume. '
               'Quarantine damaged or obsolete entries manually only after stopping other users.')
    parser.add_argument('--version', action='version', version='kraken2-db 2.17.2-r2')
    sub = parser.add_subparsers(dest='command', required=True)
    install = sub.add_parser('prepare', allow_abbrev=False, help='prepare one fixed recipe')
    install.add_argument('--recipe', type=Path, required=True, help='JSON schema ' + RECIPE)
    mode = install.add_mutually_exclusive_group(required=True)
    mode.add_argument('--source-dir', type=Path, help='local files; no network')
    mode.add_argument('--allow-download', action='store_true', help='allow direct recipe HTTPS downloads only')
    install.add_argument('--rights-reviewed', action='store_true', required=True,
                         help='confirm acquisition and intended sharing rights for all files')
    install.add_argument('--dry-run', action='store_true', help='check root and show recipe, not source files; no writes or network')
    listing = sub.add_parser('list', allow_abbrev=False, help='verify the entire library and list IDs')
    check = sub.add_parser('verify', allow_abbrev=False, help='verify the entire library and show one manifest')
    check.add_argument('--id', required=True, help='exact id--version')
    for command in (install, listing, check):
        command.add_argument('--db-root', type=Path, required=True, help='existing absolute host-mounted directory')
    args = parser.parse_args(argv)
    if args.command == 'prepare':
        prepare(args)
        return
    with library(args.db_root) as (_, records, _):
        require(records, 'no complete resources')
        if args.command == 'list':
            print(json.dumps(sorted(records)))
        else:
            require(args.id in records, 'resource ID not prepared: ' + args.id)
            print(json.dumps(records[args.id], indent=2))


def interrupted(signum, frame):
    print('kraken2-db: interrupted; verify or repeat the same recipe to resume', file=sys.stderr)
    raise SystemExit(128 + signum)


if __name__ == '__main__':
    os.umask(0o022)
    for sig in (signal.SIGINT, signal.SIGTERM, signal.SIGHUP):
        signal.signal(sig, interrupted)
    try:
        main(sys.argv[1:])
    except (ValueError, OSError, http.client.HTTPException, RuntimeError) as error:
        sys.exit('kraken2-db: ' + str(error))
