# Regression

**The incident.** In lab 1, after I made the image run as a non-root user, `/health` still answered
`ok`, but `/visits` answered `503` with `[Errno 13] Permission denied: '/data'`. The app was "up" and
could not store anything. A pipeline that only asks `/health` would have shipped it.

**The case it produced:** `test_visits_are_written_to_postgres` in `test_my_scenarios.py`. It makes a
real write through `/visits` and requires a `200`, the `postgres` store and a number back. An image
that answers `/health` but cannot write to its store goes red in QA.

**The check to require.** On `main`, a branch rule should list `qa / qa (no-partner)` and
`qa / qa (partner)` as required checks. The name is the job name: if I rename the job, the rule
waits for a check that no longer exists.
