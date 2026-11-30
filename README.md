[![Deploy Nuxt site to Pages](https://github.com/qubuhuborg/Qubuhuborg/actions/workflows/nuxtjs.yml/badge.svg)](https://github.com/qubuhuborg/Qubuhuborg/actions/workflows/nuxtjs.yml)
[![Go](https://github.com/qubuhuborg/Qubuhuborg/actions/workflows/go.yml/badge.svg)](https://github.com/qubuhuborg/Qubuhuborg/actions/workflows/go.yml)

# Qubuhuborg 

is an experimental Web4 publishing repository that combines decentralized content, static Nuxt pages, Python networking experiments, and AI/code-generation notebooks.

The live GitHub Pages deployment is available at <https://auraecosystem.github.io/Qubuhuborg/>.

## Features

- MDX-based decentralized publications and documentation
- Nuxt static-site deployment to GitHub Pages
- Web4 publishing pipeline and local-node assets
- Python HTTP and WebSocket networking experiments
- Concept-first code-generation notebook using code embeddings
- Benchmark trajectories for evaluating AI-generated technical architecture
- GitHub Actions builds for Nuxt and Go sources

## Repository layout

```text
.github/workflows/  Nuxt Pages and Go CI workflows
content/            MDX publications, including welcome.mdx
Pages/              Web4 publication pages and metadata
Notebook/           Concept-first code-generation Jupyter notebook
Benchmark/          ATIF benchmark trajectories and evaluation results
server/             Vendored aiohttp HTTP/WebSocket client implementation
Core/               Parser, publisher, and routing placeholders
Noble/              Reserved Go module area
dist/               Static build output and publishing assets
build/              Publishing shell scripts
qubuhub-publish/    Local Web4 publishing command assets
src/                Source metadata and data areas
tests/              XCTest configuration
```

## Getting started

### Requirements

- Node.js 18 or newer
- npm
- Python 3.11 or newer for the networking and notebook experiments
- Go 1.20 or newer for Go builds
- Jupyter Notebook or JupyterLab for `Notebook/code-execution.ipynb`

### Clone the repository

```bash
git clone https://github.com/auraecosystem/Qubuhuborg.git
cd Qubuhuborg
```

## Nuxt site

The repository currently contains an empty root `package.json`, so the Nuxt workflow cannot run successfully until the project dependencies and scripts are defined.

To prepare a Nuxt project:

```bash
npm install
```

A complete package configuration should provide at least:

```json
{
  "scripts": {
    "generate": "nuxt generate"
  },
  "devDependencies": {
    "nuxt": "latest"
  }
}
```

Then build the static site:

```bash
npm run generate
```

The GitHub Actions workflow generates `dist/` and deploys it to GitHub Pages.

## Web4 publication

Example publication content is stored in:

- `Pages/inddx.mdx`
- `content/welcome.mdx`
- `dist/Init.ash`

The publishing example can be invoked conceptually with:

```bash
qubuhub-publish ./dist --gateway local
```

The precise publishing command depends on whether `qubuhub-publish` is available on the local system.

## Go components

The Go CI workflow runs:

```bash
go build -v ./...
go test -v ./...
```

At present, most top-level Go files are placeholders or contain no implementation.

## Python networking module

`server/aiohttp.py` is a vendored Python implementation of an aiohttp HTTP and WebSocket client. It includes:

- Asynchronous HTTP sessions
- HTTP redirects and authentication
- Proxy support
- Cookie management
- Request tracing
- WebSocket handshakes
- Connection pooling
- HTTP timeout controls

A standalone implementation and test entry point is not currently present, so the file should be treated as an imported library module rather than a ready-to-run service.

## Code-generation notebook

Open the concept-first code-generation experiment:

```bash
jupyter lab Notebook/code-execution.ipynb
```

The notebook explores:

- Code embedding with Salesforce SFR models
- Text-to-code retrieval
- JEPA-style concept prediction
- Contrastive training with InfoNCE loss
- Concept-conditioned code generation with Qwen Coder models
- Evaluation against direct code generation

GPU support is recommended. The notebook can download datasets and multi-billion-parameter models from Hugging Face.

## Tests and validation

The repository includes a generated XCTest run file:

```bash
tests/iOSApp_iphonesimulator.xctestrun
```

A complete cross-platform test command is not yet established.

Run the currently available Go checks with:

```bash
go test -v ./...
```

## Deployment

Every push to `main` triggers the Nuxt Pages workflow:

1. Detect npm or another package manager
2. Install dependencies
3. Run `npm run generate`
4. Upload `dist/`
5. Deploy to the `github-pages` environment

The repository requires GitHub Pages and the Actions Pages permissions to be enabled.

## Contributing

Contributions are welcome for:

- Completing the Nuxt application and package configuration
- Implementing the Web4 publishing pipeline
- Adding package manifests and dependency declarations
- Replacing placeholder source files with implemented modules
- Expanding test coverage
- Documenting environment variables and deployment requirements

Please open an issue before making substantial architectural changes.

## License

No license file is currently included. All rights remain with the repository owner unless a license is added.
