# Cache

Two stores, both in the repository's Actions cache:

- **dependencies:** `actions/cache` on `~/.cache/pip`, key `pip-<os>-<hash of lab-03/requirements*.txt>`,
  with `restore-keys: pip-<os>-` as the prefix fallback
- **layers:** BuildKit `cache-from` / `cache-to: type=gha,scope=lab-03,mode=max`

Measured on the build-and-test pipeline, before the QA stage was added, so the two runs differ
only in the caches.

cold run: 65s — https://github.com/anastasiianovytska25-blip/catshop-labs/actions/runs/46951096380
warm run: 50s — https://github.com/anastasiianovytska25-blip/catshop-labs/actions/runs/46953636643

saved: 15s (23%)

Which cache did the work: "Build the image and push it" 13s cold → 6s warm (layers),
"Python and the requirements" 9s cold → 8s warm (pip).

The layer cache did the work. The warm run also shows `Cache restored from key: pip-Linux-`:
the old entry from my first, wrong key, found by the `restore-keys` prefix.
