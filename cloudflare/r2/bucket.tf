resource "cloudflare_r2_bucket" "this" {
  account_id = local.cloudflare.account_id
  name       = local.secrets.bucket
  location   = "eeur"

  lifecycle {
    prevent_destroy = true
  }
}
