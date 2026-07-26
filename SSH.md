# SSH Access to GitHub — Setup and Use

Run this once inside your Ubuntu container (`ubu`), not in plain Termux —
keys made here live alongside `git`, `gh`, and `wrangler`, and won't vanish
if you ever wipe Termux's own home directory.

## 1. Generate the key

```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
```

- Press **Enter** to accept the default file location (`~/.ssh/id_ed25519`)
- You'll be asked for a passphrase — optional, but recommended. Without one,
  anyone with access to your phone's Ubuntu container can push as you.

## 2. Start the SSH agent and load the key

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

Do this every time you re-enter the container after a reboot — the agent
doesn't persist across sessions. To skip retyping it, add both lines to
`~/.bashrc` inside Ubuntu.

## 3. Add the public key to GitHub

Print it, then copy the whole output:

```bash
cat ~/.ssh/id_ed25519.pub
```

On GitHub: **Settings → SSH and GPG keys → New SSH key** → paste it in,
give it a title like `Pixel-Termux-Ubuntu` so you recognise it later if you
ever need to revoke it → **Add SSH key**.

## 4. Confirm it works

```bash
ssh -T git@github.com
```

First time, it'll ask to confirm GitHub's host fingerprint — type `yes`.
A successful response looks like:

```
Hi <your-username>! You've successfully authenticated, but GitHub does not
provide shell access.
```

That "denied shell access" message is expected — it means auth worked.

## 5. Use it

Point any repo's remote at the SSH URL instead of HTTPS:

```bash
git remote add origin git@github.com:<your-username>/<repo>.git
# or, if a remote already exists:
git remote set-url origin git@github.com:<your-username>/<repo>.git
```

From here, `git push`, `git pull`, and `git clone git@github.com:...` all
authenticate silently through the key — no username or token prompt.

## If it stops working

- **`Permission denied (publickey)`** → the agent lost the key after a
  reboot. Re-run step 2.
- **Wrong account showing** → check `git config user.email` matches the
  GitHub account the key is registered to.
- **Rotating or revoking** → generate a new key (step 1, different filename
  to avoid overwriting), add it on GitHub, delete the old one from
  **Settings → SSH and GPG keys** once the new one is confirmed working.
