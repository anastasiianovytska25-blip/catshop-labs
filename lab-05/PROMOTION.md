# Promotion record

One image, built once by the `build` job, deployed to both environments by digest.

## The digest

```
ghcr.io/anastasiianovytska25-blip/catshop-labs/catshop@sha256:7aa40be6f68de8d35b89180e99588775dfee8eee6df5b1796a877957a157354a
```

Built from commit `a908bfd` (the merge of PR #5). The commit is baked into the image as `GIT_SHA`.

## The run that put it there

https://github.com/anastasiianovytska25-blip/catshop-labs/actions/runs/50326936384

`build` → `resolve` → `edge` → `integration` → `prod` (prod approved by me), push to `main`.

## The two deployments (Environments page)

| environment | deployment id | created (UTC) | commit | URL |
|---|---|---|---|---|
| integration | 8667125782 | 2026-12-18 15:30:35 | a908bfd | https://grizik.tech/anastasiianovytska25-blip/integration/ |
| prod | 8667158805 | 2026-12-18 15:31:48 | a908bfd | https://grizik.tech/anastasiianovytska25-blip/prod/ |

- integration history: https://github.com/anastasiianovytska25-blip/catshop-labs/deployments/activity_log?environment=integration
- prod history: https://github.com/anastasiianovytska25-blip/catshop-labs/deployments/activity_log?environment=prod

## What both environments report

```
GET /integration/version  {"digest":"sha256:7aa40be6f68de8d35b89180e99588775dfee8eee6df5b1796a877957a157354a","env":"integration","sha":"a908bfdcddc1eaa64f25dfed9e46df4ed1db731b"}
GET /prod/version         {"digest":"sha256:7aa40be6f68de8d35b89180e99588775dfee8eee6df5b1796a877957a157354a","env":"prod","sha":"a908bfdcddc1eaa64f25dfed9e46df4ed1db731b"}
```

Same digest, same commit. Different configuration:

```
GET /integration/ready  config 6a6fba31dbd54e23  greeting "Hello from integration"  log_level debug  cats_per_page 5
GET /prod/ready         config f4583ba05a5c7d3b  greeting "Hello from prod"         log_level info   cats_per_page 3
```
