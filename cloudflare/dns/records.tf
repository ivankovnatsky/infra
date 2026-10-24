resource "cloudflare_dns_record" "this" {
  for_each = local.record_keys

  zone_id = data.cloudflare_zone.this.id
  # Cloudflare stores apex records under the full zone name; "@" forces replacement.
  name     = local.secrets.records[each.key].name == "@" ? local.cloudflare.zone_name : local.secrets.records[each.key].name
  type     = local.secrets.records[each.key].type
  content  = local.secrets.records[each.key].content
  ttl      = try(local.secrets.records[each.key].ttl, 1)
  priority = try(local.secrets.records[each.key].priority, null)
  proxied  = try(local.secrets.records[each.key].proxied, false)

  lifecycle {
    prevent_destroy = true
  }
}
