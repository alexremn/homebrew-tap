# homebrew-tap

Homebrew tap for [@alexremn](https://github.com/alexremn)'s tools.

## Available casks

| Tool | Install | What it does |
|------|---------|--------------|
| [cardinalityd](https://github.com/alexremn/cardinalityd) | `brew install alexremn/tap/cardinalityd` | Find the metrics and labels driving Prometheus/OTel series count and cost; cardinality budgets as code |
| [finalizer-doctor](https://github.com/alexremn/finalizer-doctor) | `brew install alexremn/tap/finalizer-doctor` | Safely diagnose/clear finalizers on stuck-`Terminating` Kubernetes resources (`kubectl finalizer-doctor` / `kubectl fid`) |
| [fleet-bom](https://github.com/alexremn/fleet-bom) | `brew install alexremn/tap/fleet-bom` | Find where affected runtimes, deprecated cloud versions and removed Kubernetes feature gates run across your repositories, and who owns each place |
| [keyspan](https://github.com/alexremn/keyspan) | `brew install alexremn/tap/keyspan` | Secret blast-radius graph — "if I rotate this credential, what breaks and who owns it?" |
| [kubectl-agentguard](https://github.com/alexremn/kubectl-agentguard) | `brew install alexremn/tap/kubectl-agentguard` | Audit Kubernetes RBAC and EKS IAM for what a hijacked or buggy AI agent could do with its permissions |
| [kubectl-fieldlord](https://github.com/alexremn/kubectl-fieldlord) | `brew install alexremn/tap/kubectl-fieldlord` | Explain Server-Side Apply field ownership, drift, and clobber risk |
| [spendd](https://github.com/alexremn/spendd) | `brew install alexremn/tap/spendd` | AI spend by team, service and model from OpenTelemetry GenAI telemetry, reconciled against the provider bill |
| [tokencensus](https://github.com/alexremn/tokencensus) | `brew install alexremn/tap/tokencensus` | Inventory of AI-tool logins, MCP credentials, `.env` keys and CI tokens, scored by what to rotate first |

## How this tap is maintained

Casks under `Casks/` are generated and committed automatically by
[GoReleaser](https://goreleaser.com) from each project's release workflow on every
tagged release, except `cardinalityd` and `spendd`, whose own release workflows
write them (`tools/homebrew-cask.sh`). Do not edit them by hand.
