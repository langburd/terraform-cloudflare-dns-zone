output "existing_zones" {
  description = "Existing Cloudflare DNS zones, by name: id, name, status, type, paused, account_id and name_servers."
  value = { for name, zone in data.cloudflare_zone.existing_zones : name => {
    id           = zone.id
    name         = zone.name
    status       = zone.status
    type         = zone.type
    paused       = zone.paused
    account_id   = zone.account.id
    name_servers = zone.name_servers
  } }
}

output "created_zones" {
  description = "Cloudflare DNS zones created by the module, by name: id, name, status, type, paused, account_id and name_servers."
  value = { for name, zone in cloudflare_zone.created_zones : name => {
    id           = zone.id
    name         = zone.name
    status       = zone.status
    type         = zone.type
    paused       = zone.paused
    account_id   = zone.account.id
    name_servers = zone.name_servers
  } }
}

output "dns_records" {
  description = "Cloudflare DNS records."
  value       = cloudflare_dns_record.dns_records
}
