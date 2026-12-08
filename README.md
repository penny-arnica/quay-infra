# quaystone-infra

Everything needed to run Quaystone: the nginx gateway, the Helm chart for EKS, Terraform for the AWS resources around
it, and a compose stack for local development.

| Path | What |
| --- | --- |
| `docker-compose.yml` | Local stack: Postgres, API, v1 API, web, gateway |
| `gateway/` | nginx gateway image (public app on 8080, staff console on 8081) |
| `helm/quaystone/` | Chart for the web, api, api-v1 and gateway deployments |
| `terraform/` | RDS PostgreSQL, the invoice exports bucket, security groups and the API's IAM role |

## Local stack

The compose file builds the sibling repositories, so check them out next to each other:

```
quaystone/
  quaystone-api/
  quaystone-web/
  quaystone-infra/
```

```bash
cp .env.example .env    # fill in the secrets and sample account passwords
docker compose up --build -d
open http://localhost:8480
```

The API runs migrations and loads sample data on start. Postgres is published on `127.0.0.1:55432` for local tools.
`docker compose down -v` resets everything.

## Gateway

The gateway serves the SPA and the API from one origin:

- `/api/v1/` goes to the v1 compatibility API (mobile app, Zapier)
- `/api/` goes to the API
- everything else goes to the web container

The staff console listener (8081) is only reachable from the VPN and signs staff in through oauth2-proxy before
forwarding `/api/staff/` requests with the staff member's email.

## Kubernetes

```bash
helm upgrade --install quaystone helm/quaystone -n quaystone
```

The chart expects a `quaystone-api` secret with `DATABASE_URL`, `JWT_SECRET`, `SERVICE_API_KEY`, `OPS_EXPORT_KEY`
and `PARTNER_SIGNING_KEYS`.

`--set reset.enabled=true` adds a nightly CronJob (`quaystone-reset`, 04:00 New York) that empties the app's tables
and re-runs the seed. It deletes all data, and it needs the `SEED_*` values in `quaystone-api` too. Run it now with
`kubectl -n quaystone create job quaystone-reset-now --from=cronjob/quaystone-reset`.

CI builds the api, web and gateway images for linux/amd64 and linux/arm64, pushes them to the private
`ghcr.io/eran-gitgoat-dev` packages and sets their tags in `helm/quaystone/values.yaml`. Pulling them needs a
`ghcr-pull` secret with a token that has `read:packages`:

```bash
kubectl -n quaystone create secret docker-registry ghcr-pull --docker-server=ghcr.io \
  --docker-username=<github-user> --docker-password=<token with read:packages>
```

## Terraform

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
```

State lives in the `quaystone-terraform-state` bucket.

## License

Proprietary. Copyright (c) 2026 Quaystone Ltd. All rights reserved.

## Repository

The source of truth is [eran-gitgoat-dev/quaystone-infra](https://github.com/eran-gitgoat-dev/quaystone-infra).
[eran-gitgoat-demo/quaystone-infra](https://github.com/eran-gitgoat-demo/quaystone-infra) is a copy kept in sync and will be removed.
