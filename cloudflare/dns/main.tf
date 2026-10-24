terraform {
  required_version = ">= 1.8"

  backend "local" {}

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "5.28.0"
    }
    sops = {
      source  = "carlpett/sops"
      version = "1.4.1"
    }
  }

  encryption {
    key_provider "pbkdf2" "main" {
      passphrase = var.state_passphrase
    }

    method "aes_gcm" "main" {
      keys = key_provider.pbkdf2.main
    }

    state {
      method   = method.aes_gcm.main
      enforced = true
    }

    plan {
      method   = method.aes_gcm.main
      enforced = true
    }
  }
}

variable "state_passphrase" {
  type      = string
  sensitive = true
}

data "sops_file" "secrets" {
  source_file = "records.secret.sops.json"
}

data "sops_file" "cloudflare" {
  source_file = "../secret.sops.json"
}

locals {
  cloudflare = jsondecode(data.sops_file.cloudflare.raw)
  secrets    = jsondecode(data.sops_file.secrets.raw)
  # for_each rejects sensitive values; only the keys are unmarked, record values stay sensitive.
  record_keys = nonsensitive(toset(keys(local.secrets.records)))
}

provider "cloudflare" {
  api_token = local.cloudflare.api_token
}

data "cloudflare_zone" "this" {
  filter = {
    name = local.cloudflare.zone_name
  }
}
