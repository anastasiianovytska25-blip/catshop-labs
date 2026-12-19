# catshop-labs: Anastasiia Novytska

My repository for the KSE CI/CD course: one folder per lab, from a container on a laptop (lab 1) to two environments on the course server that report how they are doing (lab 6). Each lab's work, its alternatives and its measurements are in its pull request (#1 to #6). The course's own instructions follow below the line.

## What runs today

- **The app:** `lab-05/app` (Flask and Postgres), with `/metrics`, JSON logs and a request id (lab 6).
- **The pipeline:** `.github/workflows/lab-05.yml`. It builds the image once, pins its digest, then applies `edge`, `integration` and `prod` in that order; `prod` runs only from `main` and only after my approval. The reusable steps are `.github/actions/tf-root` (Terraform init, plan, apply and a second plan that must be empty) and `.github/actions/probe-env` (the environment answers, with the same digest).
- **Infrastructure:** Terraform in `lab-05/edge`, `lab-05/envs/integration`, `lab-05/envs/prod` and the module `lab-05/modules/stack`. The three states are remote and locked in the course backend; every job gets its credentials from its own OIDC token, so nothing secret is stored in this repository.
- **Live:** https://grizik.tech/anastasiianovytska25-blip/integration/ and https://grizik.tech/anastasiianovytska25-blip/prod/ answer `/health`, `/ready` and `/version`; `/metrics` answers only to the course scraper.

## How to deploy

Push a change under `lab-05/` to `main`, or Actions → lab 5 → Run workflow, and approve `prod` when asked. To roll back, run the same workflow with an existing digest.

---

