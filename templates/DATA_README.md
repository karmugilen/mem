# Your mem journal

This folder is your **latent memory** data home.

```
journal/YYYY-MM-DD.md   ← one file per day
```

Managed by the `mem` CLI. Every write is auto-committed to git in this
folder (a backup you must remember isn't a backup).

You can open this directory in [Obsidian](https://obsidian.md) as a vault.

```sh
mem log "myapp: ..."
mem last 7
mem search decided:
```
