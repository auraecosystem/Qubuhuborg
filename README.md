# Qubuhuborg

Qubuhuborg is an experimental workspace containing research notes, Web4 publishing concepts, LMLM-related material, Python utilities, notebooks, and software prototypes.

It is not currently a single, reproducible application. The repository contains several independent experiments and incomplete implementation areas. Treat each area as experimental until it has an explicit owner, dependency manifest, entry point, and test coverage.

## Repository areas

| Path | Current role |
|---|---|
| `Lmlm/` | LMLM working notes and a local environment setup command |
| `Core/` | Parser, router, and publisher stubs; not an operational core |
| `qubuhub-publish/` | Publishing command example |
| `Pages/`, `content/`, `posts/`, `www/` | Publishing and content experiments |
| `Notebook/` | Jupyter and notebook-related experiments |
| `Resources/`, `server/` | Python HTTP-client implementation files; dependency/package completeness is unverified |
| `tools/`, `src/`, `integration.py` | Bloom-filter, dataset, and compute experiments |
| `Benchmark/` | Stored benchmark/agent trace data, not a verified benchmark runner |
| `web4browser/`, `web4manifest/`, `webauthn/` | Browser, manifest, and authentication experiments |
| `paperweb/`, `Space/`, `dotenv/` | Documentation and language/runtime experiments |

## Current build status

There is no verified root application entry point or complete root dependency manifest.

- The root `package.json` is empty; npm install/build commands are not currently defined.
- No root Go module is present; the Go workflow cannot build the repository as a Go module.
- No Python project manifest is present at the root; Python dependencies must not be inferred from imports alone.
- The existing Nuxt Pages workflow has no corresponding verified Nuxt application configuration.
- The tracked test area currently contains a simulator test-run artifact rather than a runnable test suite.

Do not treat the existing GitHub Actions workflows as evidence that the project currently builds or deploys.

## Security

Never commit credentials or local environment files. Store secrets in the deployment platform's secret manager or local, ignored environment files. If a credential has been committed to a public repository, revoke and rotate it; deleting the file in a later commit does not remove it from Git history.

## Development approach

1. Select and document the repository's intended product boundary.
2. Promote only maintained experiments into supported modules.
3. Give each active runtime its own explicit dependency manifest and entry point.
4. Add focused tests and CI for those active modules.
5. Keep generated outputs, machine-specific files, credentials, and downloaded packages out of source control unless they are intentional release assets.

See [the repository audit and stabilization plan](docs/audits/REPOSITORY_AUDIT.md) before attempting a broad rebuild.
