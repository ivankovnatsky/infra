# infra

Infrastructure as code, managed with [OpenTofu](https://opentofu.org/).

## Layout

```
cloudflare/
  secret.sops.json  API token, account ID, zone name
  dns/              DNS zone records
  r2/               R2 bucket and its custom domain
.secrets/
  default.yaml      tofuStatePassphrase (state encryption)
.sops.yaml          sops recipients (main GPG key)
treefmt.toml        Formatters for Terraform, Markdown, JSON, YAML
```

Each stack is a directory with its own local, encrypted state and `.envrc`.
Secrets are sops-encrypted (`*secret.sops.json`, `.secrets/*.yaml`) and read
in Terraform via the
[carlpett/sops](https://registry.terraform.io/providers/carlpett/sops/latest/docs)
provider. Domains, record contents and tokens live only there.

## Setup

Tools: `tofu` (OpenTofu), `sops`, `direnv`, `gh`, and for formatting
`treefmt` and `prettier`. Optional: `cf-terraforming`, `flarectl`,
`cloudflare-cli`, `terraform-docs`.

```bash
direnv allow    # in each stack directory
```

Decryption needs the main GPG key in the local keyring.

Create the private GitHub repo and push:

```bash
gh repo create ivankovnatsky/infra --private --source=. --remote=origin --push
```

## Usage

Entering a stack directory runs `tofu init` (first time) and `tofu plan` via
its `.envrc`, which also exports the state passphrase. Then:

```bash
tofu apply
```

## Notes

- State is encrypted with OpenTofu state encryption and kept per stack in
  iCloud Drive (`Data/Infra/<stack>`); the path is set in each `.envrc`.
- Records and buckets have `prevent_destroy`.
- `_acme-challenge.*` TXT records change on every certificate renewal.

Format everything with `treefmt`.
