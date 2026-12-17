# asdf-plugins

A unified asdf plugin repository for managing multiple development tools through a single plugin implementation.

## What is this?

This repository provides an asdf plugin that can install and manage multiple tools. Instead of maintaining separate plugin repositories for each tool, this unified plugin uses a dispatcher pattern to route installation requests to tool-specific implementations.

**Security Note:** We self-manage these plugins instead of using third-party asdf plugin repositories to guard against supply chain attacks. All tool implementations are maintained in this repository and download binaries directly from official source repositories (GitHub releases, official distribution sites, etc.).

## Supported Tools

**JSON/YAML Processing:**
- `jq` - Command-line JSON processor
- `yq` - YAML processor

**Kubernetes:**
- `kubectl` - Kubernetes command-line tool
- `kubectl-slice` - Split Kubernetes multi-YAML manifests into individual files
- `argocd` - Argo CD command-line tool for managing Kubernetes applications
- `kustomize` - Kubernetes native configuration management
- `kops` - Kubernetes Operations
- `kubeseal` - Sealed Secrets client-side utility
- `kubeconform` - Kubernetes manifest validation
- `minikube` - Run Kubernetes locally

**AWS:**
- `awscli` - AWS Command Line Interface
- `aws-iam-authenticator` - AWS IAM Authenticator for Kubernetes
- `amazon-ecr-credential-helper` - Amazon ECR Docker Credential Helper
- `aws-vault` - Securely store AWS credentials and serve short-lived session credentials via a local endpoint (uses the [ByteNess fork](https://github.com/ByteNess/aws-vault))

**Development Tools:**
- `nodejs` - JavaScript runtime (corepack automatically enabled, supports default npm packages)
- `github-cli` - GitHub's official command line tool (gh)
- `jwt-cli` - JWT encode/decode/sign tool
- `tmux` - Terminal multiplexer
- `overmind` - Process manager for Procfile-based applications
- `shellcheck` - Shell script analysis tool
- `shfmt` - Shell script formatter
- `ripgrep` - Fast recursive grep alternative (rg)
- `ast-grep` - A fast and polyglot tool for code searching, linting, rewriting at scale (sg)
- `mergiraf` - Syntax-aware merge driver for git
- `promtool` - Prometheus configuration checking tool
- `tempo` - Grafana Tempo configuration validation and `tempo-cli` query/debug tools (Linux amd64/arm64)
- `rtk` - Rust Token Killer: CLI proxy that reduces LLM token consumption
- `harnx` - Agent harness runner ([dobesv/harnx](https://github.com/dobesv/harnx))
- `luchta` - Worker orchestration tool ([dobesv/luchta](https://github.com/dobesv/luchta))
- `tsgolint` - Type-aware linting binary for `oxlint --type-aware` ([oxlint-tsgolint](https://github.com/robinnagpal-newsela/oxlint-tsgolint))
- `reviewdog` - Automated code review tool integrated with any code analysis tools ([reviewdog/reviewdog](https://github.com/reviewdog/reviewdog))
- `dyff` - YAML and Kubernetes manifest comparison tool ([homeport/dyff](https://github.com/homeport/dyff))
- `fallow` - Codebase analysis for TypeScript/JavaScript: unused code, duplication, circular deps, complexity hotspots; also installs companion binaries like `fallow-lsp` and `fallow-mcp` ([fallow-rs/fallow](https://github.com/fallow-rs/fallow))

**Atlassian:**
- `acli` - Atlassian CLI (always installs latest version)

**Other:**
- `caddy` - Fast web server with automatic HTTPS
- `sinker` - Container image sync tool
- `rclone` - Sync files and directories to and from cloud storage

## Installation

### Quick Install (All Tools)

Install all supported tools with a single command:

```bash
curl -fsSL https://raw.githubusercontent.com/SmartestEdu/asdf-plugins/main/install-all.sh | bash
```

Or download and run the script:

```bash
wget https://raw.githubusercontent.com/SmartestEdu/asdf-plugins/main/install-all.sh
chmod +x install-all.sh
./install-all.sh
```

### Manual Installation

Install tools individually by adding this plugin with the tool name:

```bash
# Add the plugin for each tool you want to use
asdf plugin add jq https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add kubectl https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add nodejs https://github.com/SmartestEdu/asdf-plugins.git
# ... etc
```

Then install specific versions:

```bash
# List all available versions
asdf list all jq

# Install a specific version
asdf install jq 1.7.1

# Set as global version for your user
asdf set -u jq 1.7.1

# Or set version for current directory
asdf set jq 1.7.1
```

## Quick Setup for All Tools

To install all supported tools at once:

```bash
# Add all plugins
asdf plugin add jq https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add yq https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add kubectl https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add kubectl-slice https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add argocd https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add github-cli https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add awscli https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add kustomize https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add kops https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add kubeseal https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add aws-iam-authenticator https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add aws-vault https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add minikube https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add kubeconform https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add caddy https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add amazon-ecr-credential-helper https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add jwt-cli https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add overmind https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add sinker https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add tmux https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add nodejs https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add shellcheck https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add shfmt https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add promtool https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add tempo https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add ripgrep https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add ast-grep https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add acli https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add mergiraf https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add rtk https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add harnx https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add luchta https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add rclone https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add tsgolint https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add reviewdog https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add dyff https://github.com/SmartestEdu/asdf-plugins.git
asdf plugin add fallow https://github.com/SmartestEdu/asdf-plugins.git
```

## How It Works

The plugin uses a dispatcher pattern:
1. When you run `asdf plugin add <tool-name> <repo-url>`, asdf creates a directory named after the tool
2. The plugin's scripts detect which tool is being installed by examining the directory name
3. The request is routed to the appropriate tool-specific implementation in `lib/tools/<tool-name>.bash`

This approach allows one repository to support many tools while sharing common code for downloads, extraction, platform detection, and more.

## Platform Support

Most tools support:
- **OS**: macOS (darwin), Linux
- **Architecture**: x86_64 (amd64), ARM64 (arm64)

Some tools may have limited platform support. Check tool-specific documentation for details.

## System Dependencies

Most tools are distributed as pre-built binaries and require no system dependencies.

### Tempo

The `tempo` plugin installs both `tempo` and `tempo-cli` from official
[Grafana Tempo releases](https://github.com/grafana/tempo/releases).
Configuration validation uses the `tempo` binary:

```bash
asdf plugin add tempo https://github.com/SmartestEdu/asdf-plugins.git
asdf install tempo 2.10.7
asdf set tempo 2.10.7
tempo -config.file=tempo.yaml -config.verify=true
```

Use the same version as your deployed Tempo. The k8s-manifests repository pins
this version in `.tool-versions`; its `tools/scripts/validate-tempo-config.sh`
automatically uses `tempo` from `PATH` to validate rendered TempoStack configs.

This plugin supports Linux amd64 and arm64. Current upstream releases do not
publish macOS binaries; on macOS, use the validator's Docker fallback.

### tmux
tmux is compiled from source and bundles its dependencies (libevent and ncurses). Only basic build tools are required:
- `gcc`, `make`, `pkg-config`, `autoconf`, `automake`

**Install build tools:**
```bash
# Ubuntu/Debian
sudo apt-get install build-essential pkg-config autoconf automake

# macOS
xcode-select --install
brew install pkg-config autoconf automake
```

## Environment Variables

### GitHub API Token
Set `GITHUB_API_TOKEN` to avoid rate limiting when querying GitHub releases:
```bash
export GITHUB_API_TOKEN=your_token_here
```

### tsgolint (oxlint --type-aware)
oxlint does **not** discover `tsgolint` on `PATH`. Point oxlint at the installed
binary by exporting `OXLINT_TSGOLINT_PATH` so `oxlint --type-aware` uses it:
```bash
export OXLINT_TSGOLINT_PATH="$(asdf where tsgolint)/bin/tsgolint"
```
Add that to your shell profile (or your repo's lint script).

### Node.js Default Packages
Node.js installations can automatically install global npm packages. Create a file listing packages to install:

**File location:** `$HOME/.default-npm-packages` (or set `ASDF_NPM_DEFAULT_PACKAGES_FILE` to use a custom path)

**File format:**
```
# Comments start with #
typescript
eslint

# Package-specific flags are preserved
zx --registry=https://example.com/
```

Each package is installed one at a time, and installation failures are reported as warnings without failing the Node.js installation.

### Node.js Custom Build (Compile from Source)

To compile Node.js from source with custom build options, set any of these environment variables before installing:

| Variable | Purpose |
|---|---|
| `NODE_CONFIGURE_OPTS` | Additional `./configure` flags |
| `NODE_MAKE_OPTS` | Additional `make` flags |
| `NODE_MAKE_INSTALL_OPTS` | Additional `make install` flags |

When any of these are set, the plugin uses [node-build](https://github.com/nodenv/node-build) to compile from source instead of downloading a precompiled binary.

**Example — enable pointer compression:**
```bash
NODE_CONFIGURE_OPTS="--experimental-enable-pointer-compression" asdf install nodejs 22.14.0
```

Note: Compiling from source requires build tools (`gcc`, `make`, `python3`, etc.) and takes significantly longer than a binary install.

## License

MIT
