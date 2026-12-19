# Three PromQL queries

Run against the course platform (`https://grizik.tech/obs/vmui/`, the same answers come from `/obs/api/v1/query`) on my own data, `student="anastasiianovytska25-blip"`.
Every query sums over `copy`, because each environment has two copies.

Read on 19 December at 16:13:58 UTC, after the deploy in run 50508053269, while the same test traffic went to both environments: about one request per second each to `/cats`, `/cats?page=2`, `/visits` and `/health`, plus one `/integration/cats?page=oops` (the 500 on purpose).

## 1. Error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="anastasiianovytska25-blip"}[5m]))
```

```
{env="integration"}  0.0033    (1 error in 5 minutes: the 500 on purpose)
{env="prod"}         0
```

Integration has exactly my one `/cats?page=oops` in the window: 1 / 300 s = 0.0033 errors per second, about 0.08% of its 4 requests per second. Prod has none. Without `sum by (env)` I would get one line per copy, and the error would look like it belongs to one copy only.

## 2. p95 latency from the histogram

```promql
histogram_quantile(0.95, sum by (le, env) (rate(app_request_seconds_bucket{student="anastasiianovytska25-blip"}[5m])))
```

```
{env="integration"}  0.0336    (33.6 ms)
{env="prod"}         0.0349    (34.9 ms)
```

Both are in the same 25–50 ms bucket, so the 1.3 ms between them is interpolation, not a difference. The slow 7% of requests are `/visits`, which opens a new database connection every time.

## 3. My own question: does integration's debug logging cost time on `/cats`?

Integration runs at `log_level=debug` (two log lines per request) and prod at `info` (one line). The same image, the same traffic.

```promql
histogram_quantile(0.95, sum by (le, env) (rate(app_request_seconds_bucket{student="anastasiianovytska25-blip", route="/cats"}[5m])))
```

```
{env="integration"}  0.0022    (2.2 ms)
{env="prod"}         0.00097   (under 1 ms)
```

Yes, and this time the difference crosses a bucket boundary, so it is real: 98% of prod's `/cats` answers are under 1 ms, but only 90% of integration's. The exact 2.2 ms is again a straight line inside the 1–2.5 ms bucket. The query cannot say which cause it is, because integration also returns 5 cats per page and prod 3. To separate them I would set the same `log_level` in both for ten minutes and compare again.
