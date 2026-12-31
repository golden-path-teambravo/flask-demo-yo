# flask-demo-yo

Python web service owned by the **links** squad, created from the Golden Path Python template.

| Endpoint | Purpose |
| --- | --- |
| `GET /` | Returns `Hello from flask-demo-yo` |
| `GET /healthz` | Health check for Kubernetes probes; returns `ok` |

Any other path returns `404`.

The app listens on port 8080. Override it with `PORT` (1024-65535); an invalid value stops the app with a clear error.

The app uses only the Python standard library, so there is nothing to install. It is built on `http.server`, which is a minimal starter for this exercise, not a general-purpose production web server. Replace it with a production framework and server before handling real traffic.

## Logs

The app writes one JSON object per line to stdout, with the same fields in every Golden Path service:

```json
{"time":"2026-12-26T17:15:57.324Z","level":"INFO","msg":"request","service":"flask-demo-yo","environment":"dev","request_id":"bbb2b56c58ec42bf9926b691db7235bb","method":"GET","path":"/","status":200,"duration_ms":0.4}
```

- `environment` comes from `ENVIRONMENT`, which the platform sets to `dev` or `prod` (`local` when unset).
- `request_id` is the caller's `X-Request-Id` header when it is safe (1-64 letters, digits, `.`, `_` or `-`), otherwise a new random ID. It is returned in the response's `X-Request-Id` header, so a caller can quote it when reporting a problem.
- Successful `/healthz` checks are not logged; Kubernetes makes them every few seconds.
- Only the path is logged, never the query string, headers or body, because they can contain tokens or personal data. Keep it that way in any logs you add.

## Run locally

```bash
python3 -m unittest discover -v
docker build -t flask-demo-yo .
docker run --rm -p 127.0.0.1:8080:8080 flask-demo-yo
curl localhost:8080/healthz
```

The container runs as a non-root user and stops cleanly on `SIGTERM` or `SIGINT` (Ctrl+C).

## CI

`.github/workflows/ci.yml` calls the shared Golden Path build workflow: tests, image build, critical vulnerability scan and SBOM.
