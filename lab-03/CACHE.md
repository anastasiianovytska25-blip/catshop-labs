# Cache

Two stores, both in the repository's Actions cache:

- **dependencies:** `actions/cache` on `~/.cache/pip`, key `pip-<os>-<hash of lab-03/requirements*.txt>`,
  with `restore-keys: pip-<os>-` as the prefix fallback
- **layers:** BuildKit `cache-from` / `cache-to: type=gha,scope=lab-03,mode=max`

Measured on the build-and-test pipeline, before the QA stage was added, so the two runs differ
only in the caches.

cold run: 65s — https://github.com/anastasiianovytska25-blip/catshop-labs/actions/runs/46951096380
warm run: ___s — https://github.com/anastasiianovytska25-blip/catshop-labs/actions/runs/___

saved: ___s (___%)

Which cache did the work: "Build the image and push it" 13s cold → ___s warm (layers),
"Install the requirements" 9s cold → ___s warm (pip).
