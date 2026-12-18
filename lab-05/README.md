# lab-05 — two environments, one artifact

The application from `app/` runs twice on the course server, as `integration` and `prod`,
from **one image built once** and deployed **by digest**.

```
https://grizik.tech/anastasiianovytska25-blip/integration/
https://grizik.tech/anastasiianovytska25-blip/prod/
```

## What is where

| folder | what it is | its state |
|---|---|---|
| `app/` | the application and its `Dockerfile` | — |
| `edge/` | the front door: the one published port (127.0.0.1 only), the shared network `catshop-edge`, one nginx route per environment | `lab-05-edge` |
| `modules/stack/` | what ONE environment is: its own network, its own Postgres, 2 app copies (`count`), a proxy | — (a module, no state) |
| `envs/integration/` | backend + provider + one call of the module, with integration's values | `lab-05-integration` |
| `envs/prod/` | the same, with prod's values | `lab-05-prod` |
| `PROMOTION.md` | which digest went where, and the run that put it there | — |

Three roots, three states, all in the course `http` backend (`https://grizik.tech/tfstate/<login>/<state>`).
No address and no credential is in any file: the pipeline passes the address at `terraform init`,
and the password is the run's own OIDC token.

## The pipeline (`.github/workflows/lab-05.yml`)

```
build ──> resolve (one digest) ──> edge ──> integration ──> prod (waits for a human)
```

- **build**: the only place an image is built; pushed to GHCR.
- **resolve**: the only place the digest is decided; checks the registry has it.
- **edge**: applies the front door first, because each environment's proxy joins its network.
- **integration / prod**: ordinary jobs with `environment:`, so each gets its own `DB_PASSWORD`,
  `APP_SECRET` (secrets) and `CAT_GREETING` (variable). After apply: a second plan must be empty,
  and the environment must answer `/ready` with the resolved digest on `/version`.
- A pull request builds and **plans** edge and integration; it applies nothing, and prod does not run.
- Rollback: Actions → lab 5 → Run workflow → `digest` = an older `sha256:…`. Nothing is built.
- First run after lab 4: tick `clear_space` once, because lab 4's stack holds the port.

The terraform steps live in `.github/actions/tf-root` (init → plan → apply → second plan), the
checks after a deploy in `.github/actions/probe-env`.
