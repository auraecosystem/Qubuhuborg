# Qubuhuborg Repository Audit

**Repository:** `auraecosystem/Qubuhuborg`  
**Audited ref:** `main`  
**Base commit:** `2709e0197ed219d86f35f16ec5b3aec629bc6485`  
**Audit date:** 2026-11-30  
**Scope:** recursive tracked-file tree, selected source files, manifests, workflow definitions, and credential-file exposure.

## Executive assessment

Qubuhuborg is an experimental, mixed-purpose workspace rather than a coherent, reproducibly buildable application. At the audited base it contains approximately 150 tracked paths spanning Web4 publishing, LMLM notes, Python code, notebooks, browser/authentication experiments, language experiments, generated/system-like directories, and binary artifacts.

A root README was added to `main` during this audit. It describes the repository as an experimental Web4 publishing workspace and correctly notes that the root package manifest and several implementation areas are incomplete. This audit preserves that README and supplements it with the more detailed findings and staged plan below.

The safest rebuild strategy is to classify and stabilize existing material first. Do not replace or delete experiments merely because they are incomplete; establish ownership and intended use before moving or removing them.

## Findings

### Critical — tracked environment credentials

`chatgpt-playht-integration/.env` is tracked in the public repository. It contains three credential assignments named `OPENAI_API_KEY`, `PLAYHT_API_KEY`, and `PLAYHT_USER_ID`. Values are intentionally not reproduced in this report.

**Required response:**
1. Revoke and rotate the associated API credentials immediately.
2. Remove the environment file from the active branch and add ignore rules for `.env` files.
3. Review repository history and coordinate a history rewrite only after credential rotation and with awareness that existing clones/forks may retain old objects.
4. Reissue replacement credentials only through a secret manager or local ignored environment file.

Removing the file from the latest commit does not invalidate the credentials or erase historical copies.

### High — application build is not configured

- Root `package.json` is one byte and contains no usable scripts or dependency declarations.
- No Nuxt application configuration was found in the tracked tree, although `.github/workflows/nuxtjs.yml` attempts to install Node dependencies and run `npm run generate`.
- No root `go.mod` exists. `Noble/Go.mod` is a one-byte placeholder, and `Core/Publisher.go` is empty.
- The Go workflow unconditionally ran `go build ./...` and `go test ./...` from the repository root.
- No root Python project manifest (`pyproject.toml` or `requirements.txt`) exists.
- The README lists runtime requirements and commands, but those requirements are not backed by complete manifests or a verified application entry point.

Consequently, the repository does not have a verified, reproducible root build.

### High — incomplete and duplicated Python HTTP-client material

`server/aiohttp.py` and `Resources/ai.py` are almost the same size (57,143 and 57,144 characters) and share the same HTTP-client implementation shape. Their internal relative imports refer to sibling modules/packages that are not present in their respective directories in the audited tree.

The files should not be treated as two independently runnable implementations. Determine their provenance, intended canonical location, exact upstream version (if applicable), and required license notices before consolidating or reusing them.

### High — dependencies are undeclared

Examples found during inspection:
- `tools/script.py` imports NumPy.
- `integration.py` imports NumPy and Apple Metal bindings, making that experiment platform-specific.
- `Resources/ai.py` imports packages including `attrs`, `multidict`, and `yarl`, as well as missing local modules.

There is no authoritative manifest describing these dependencies or supported Python versions. Do not install dependencies by guessing from a partial import list.

### Medium — source tree contains machine-specific and generated-looking artifacts

The tree includes system-like paths such as `Library/Developer/CommandLineTools`, `incus`, `usr`, `var`, `sys`, `lib`, `libc`, and `etc`, as well as `.nuxt`, `dist`, and `build` directories.

It also contains a 14,073,664-byte Debian package named `mariadb-test-data_11.8.6-0+deb13u1_all.deb`, an Xcode simulator test-run artifact, spreadsheets, images, and other binary files.

These may be intentional fixtures or artifacts. Their purpose and ownership should be confirmed before deletion. Generated outputs and machine-specific state should generally be reproducible rather than committed.

### Medium — test coverage is not established

The tracked `tests/` directory contains an `.xctestrun` artifact, not a conventional source test suite. The current workflows do not establish passing application tests. At the time of inspection, GitHub Actions returned no workflow runs for the repository.

### Medium — licensing and provenance need review

The repository has no root license file. Some files contain explicit third-party copyright/license headers, while other substantial implementation or documentation files have unclear provenance. In particular, investigate the HTTP-client files and imported documentation before redistribution or consolidation. Preserve all existing notices and do not assume that a file is original merely because it is stored in this repository.


### Medium — main branch has no protection rules

GitHub reports that `main` is not protected and has no required status checks. This permits direct updates without a pull request or passing CI requirement. Once the project has reliable validation workflows, enable branch protection or a repository ruleset requiring pull requests and the relevant checks. Do not require checks that do not yet exist.

### Medium — project identity and boundaries are unclear

The repository mixes several possible product areas:
- Qubuhub publishing/content infrastructure
- LMLM notes and experiments
- Web4 browser, manifest, and authentication prototypes
- Python utilities and model/data experiments
- notebook and language experiments

Choose whether this repository is an umbrella research workspace or a single product repository. Until that decision is explicit, use clear module boundaries and avoid coupling these experiments together.

## Proposed target layout

This is a proposed organization, not a claim that these modules already exist:

```text
Qubuhuborg/
├── README.md
├── .gitignore
├── docs/
│   ├── architecture/
│   └── audits/
├── apps/
│   └── site/                 # only if a supported website is confirmed
├── services/
│   └── publisher/            # only after publisher behavior is specified
├── experiments/
│   ├── lmlm/
│   ├── compute/
│   └── language/
├── notebooks/
├── packages/
│   └── python/               # reusable, tested Python modules
├── tests/
└── .github/
    └── workflows/
```

Do not move files mechanically into this layout. First identify the intended purpose, dependencies, ownership, and any consumers of each path.

## Stabilization and rebuild sequence

### Phase 0 — contain credential exposure
- Rotate the three exposed credentials.
- Remove the tracked `.env` file from the active tree.
- Add ignore rules and a safe `.env.example` only if required variables are known and values are placeholders.
- Decide whether Git history cleanup is necessary after revocation.

### Phase 1 — inventory and classify
Classify every tracked path as:
- active source
- experiment/prototype
- documentation/content
- test fixture
- generated output
- machine-specific/system artifact
- third-party or provenance-unverified material
- obsolete candidate (requires owner confirmation)

Record file ownership and intended runtime. Do not delete uncertain files in bulk.

### Phase 2 — define repository boundary
Decide whether Qubuhuborg is an umbrella workspace or a single deployable product. Define which modules are maintained and supported. Keep LMLM model/runtime implementation distinct from publishing and website concerns unless a concrete interface requires integration.

### Phase 3 — establish manifests and entry points
For each confirmed active module:
- Python: add a module-specific `pyproject.toml`, supported Python range, dependencies, and package entry point.
- Node/Nuxt: add a real application source tree, `package.json`, lockfile, and explicit scripts only if the site is confirmed as Nuxt.
- Go: create a valid module only when non-placeholder Go source exists; derive dependencies from actual imports.
- Other languages: document toolchain versions and build/test commands where those experiments are retained.

### Phase 4 — restore meaningful CI
Create separate workflows for supported modules. Each workflow should:
- run only when its module changes (or on scheduled/manual validation),
- install pinned or lockfile-resolved dependencies,
- run formatting/linting and tests,
- build only when an actual build target exists,
- use least-privilege permissions,
- avoid deploying from incomplete or unverified build output.

### Phase 5 — consolidate and document
- Resolve duplicate HTTP-client material after provenance and dependency review.
- Separate source from generated and machine-specific files.
- Retain useful notebooks and research artifacts with descriptions and reproducible setup instructions.
- Add license and attribution records for retained third-party material.
- Document supported modules, architecture, setup, testing, and release procedures.

### Phase 6 — release readiness
Require a clean checkout to install, test, and build each supported module. Verify secret scanning, dependency review, license inventory, workflow permissions, and deployment behavior before enabling production deployment.

## Validation limits

This audit used GitHub repository metadata, the recursive tracked-file tree, selected file contents, and workflow definitions. No local checkout or runtime environment was available in this pass, so Python, Node, Go, Metal, notebook, and deployment tests were not executed. No claim of successful compilation or test execution is made.

The credential values are intentionally excluded. The audit did not attempt to authenticate to external services using repository credentials.
