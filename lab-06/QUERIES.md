# Three PromQL queries

Run in https://grizik.tech/obs/vmui/ against my own data, `student="anastasiianovytska25-blip"`.
Every query sums over `copy`, because each environment has two copies.

## 1. Error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="anastasiianovytska25-blip"}[5m]))
```

```
(answer after the deploy)
```

## 2. p95 latency from the histogram

```promql
histogram_quantile(0.95, sum by (le, env) (rate(app_request_seconds_bucket{student="anastasiianovytska25-blip"}[5m])))
```

```
(answer after the deploy)
```

## 3. My own question: which environment gets more traffic, and on which routes?

```promql
sum by (env, route) (rate(app_requests_total{student="anastasiianovytska25-blip"}[5m]))
```

```
(answer after the deploy)
```
