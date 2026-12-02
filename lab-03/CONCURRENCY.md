# Concurrency

```yaml
concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: ${{ github.ref != 'refs/heads/main' }}
```

The group is the workflow plus the branch. A push to `lab-03` cancels only the older run on
`lab-03`. Other branches and the grader workflow are in other groups, so they are never touched.

cancelled: https://github.com/anastasiianovytska25-blip/catshop-labs/actions/runs/___
the run that replaced it: https://github.com/anastasiianovytska25-blip/catshop-labs/actions/runs/___

**Why cancelling it was safe:** it was on my `lab-03` branch. The image is tagged by commit SHA, and
`published.txt` is written only after QA, so a run cut in half leaves at most an image that nobody
points to. The newer commit replaces it anyway.

**Where it would not be safe:** on `main`, where a run publishes. A cancel in the middle of a push
or a promote would leave things half done, so there `cancel-in-progress` is false: the running
publish always finishes, and a newer run waits for it (only the newest waiting run is kept).

