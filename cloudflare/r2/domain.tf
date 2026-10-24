resource "cloudflare_r2_custom_domain" "this" {
  account_id  = local.cloudflare.account_id
  bucket_name = cloudflare_r2_bucket.this.name
  zone_id     = data.cloudflare_zone.this.id
  domain      = "${local.secrets.bucket}.${local.cloudflare.zone_name}"
  enabled     = true
  min_tls     = "1.2"

  lifecycle {
    prevent_destroy = true
  }
}
