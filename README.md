# termux-dev-bootstrap

One command to turn a fresh Termux install into a working Linux dev
environment on Android: proot-distro Ubuntu, Git, GitHub CLI, Node, npm, and
Cloudflare Wrangler.

Built for rebuilding a phone dev setup fast — after a wipe, a new device, or
a broken container — without re-typing the same dozen commands from memory.

## Use it

From plain Termux (not inside any proot container):

```bash
curl -fsSL https://raw.githubusercontent.com/<you>/termux-dev-bootstrap/main/bootstrap.sh | bash
```

Read the script first if you're running it from a link rather than a repo
you trust — that's good practice for any `curl | bash`, including this one.

## What it does

1. Updates Termux's own packages, installs `proot-distro` and `git`
2. Installs an Ubuntu container via proot-distro (skipped if already present)
3. Inside that container: `apt upgrade`, then installs `git`, `gh`, `nodejs`,
   `npm`, `build-essential`, and `wrangler` via npm
4. Adds `alias ubu='proot-distro login ubuntu'` to `~/.bashrc` so entering
   the container is one word

Every step is idempotent — safe to run again on a partially-set-up machine.

## After it runs

```bash
ubu                     # enter Ubuntu
gh auth login           # authenticate GitHub CLI (device code flow)
wrangler login           # authenticate Cloudflare (opens a browser)
git clone <your-repo>    # pull whatever project you're working on
```

Auth steps are deliberately manual — both `gh` and `wrangler` need an
interactive login the script can't do unattended.

## Calling it again later

The script is idempotent, so re-running it is also how you repair a partial
or broken setup — it skips anything already correct and fixes anything
missing:

```bash
curl -fsSL https://raw.githubusercontent.com/<you>/termux-dev-bootstrap/main/bootstrap.sh | bash
```

Or, once you've cloned this repo locally, run it directly instead of via curl:

```bash
cd termux-dev-bootstrap
bash bootstrap.sh
```

## Day to day: starting and stopping

There's no background service here — proot-distro is a container you step
into and out of, not something that runs persistently.

**Start (enter the container):**

```bash
ubu
```

You're now in an Ubuntu shell. Everything — `git`, `gh`, `node`, `wrangler`
— behaves like normal Linux from here.

**Stop (leave the container):**

```bash
exit
```

Drops you back to plain Termux. The container's filesystem persists exactly
as you left it — nothing is torn down, so re-entering with `ubu` picks up
right where you stopped, no rebuild needed.

**Fully removing the container** (rare — only if it's corrupted or you want
a clean slate):

```bash
proot-distro remove ubuntu
```

This deletes the entire Ubuntu filesystem: installed packages, cloned repos,
uncommitted work, everything. Run the backup below first if there's anything
in there you haven't pushed.

## Back up before removing

If you're about to run `proot-distro remove ubuntu`, or just want a
snapshot before a risky `apt upgrade`, archive the container's filesystem
from **plain Termux** (not from inside Ubuntu):

```bash
tar -czf ~/storage/downloads/ubuntu-backup-$(date +%Y%m%d).tar.gz \
  -C "$PREFIX/var/lib/proot-distro/installed-rootfs" ubuntu
```

This writes the archive to your phone's Downloads folder (needs
`termux-setup-storage` run once beforehand), so it survives even if Termux
itself is uninstalled.

**Restore from that backup**, if you ever need to:

```bash
proot-distro remove ubuntu   # clear any broken install first, if present
mkdir -p "$PREFIX/var/lib/proot-distro/installed-rootfs/ubuntu"
tar -xzf ~/storage/downloads/ubuntu-backup-YYYYMMDD.tar.gz \
  -C "$PREFIX/var/lib/proot-distro/installed-rootfs"
```

The more reliable backup, though, is committing and pushing your actual work
before you touch the container at all — the filesystem archive above is a
safety net for the environment itself (installed tools, auth tokens), not a
substitute for `git push` on whatever you're building.

## Why plain Termux stays around

The container is isolated from Termux's own filesystem and can't reach
`termux-setup-storage`, the Termux:API hooks (clipboard, battery, SMS,
notifications), or fix itself if it breaks — `proot-distro reset ubuntu`
has to run from outside the thing being reset. This script deliberately
adds an alias rather than auto-launching Ubuntu on every Termux start, so
you always have a way back to plain Termux.

## Customising

Edit `bootstrap.sh` directly to add more `apt install` packages, or extend
the "Next steps" block with a `git clone` of your own default project.

## Licence

MIT
