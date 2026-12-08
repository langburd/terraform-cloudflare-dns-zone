locals {
  zones = yamldecode(file(var.zones_file))["dns_zones"]

  records = flatten([
    for zone in local.zones : [
      for record_type, records_of_type in zone.records : [
        for rec in records_of_type : {
          comment      = lookup(rec, "comment", null)
          content      = rec.content
          create_zone  = lookup(zone, "create", false)
          key          = lookup(rec, "key", null)
          name         = rec.name
          name_trimmed = lower(trimsuffix(rec.name, "."))
          priority     = lookup(rec, "priority", null)
          proxied      = lookup(rec, "proxied", null)
          record_type  = record_type
          ttl          = lookup(rec, "ttl", lookup(zone, "default_ttl", null))
          zone         = zone.name
        }
      ]
    ]
  ])

  zone_ids = merge(
    { for zone_name, zone in cloudflare_zone.created_zones : zone_name => zone.id },
    { for zone_name, zone in data.cloudflare_zone.existing_zones : zone_name => zone.id }
  )
}

data "cloudflare_accounts" "current" {}

data "cloudflare_zone" "existing_zones" {
  for_each = {
    for zone in local.zones : zone.name => zone if !lookup(zone, "create", false)
  }

  filter = {
    name = each.value.name
  }
}

resource "cloudflare_zone" "created_zones" {
  for_each = {
    for zone in local.zones : zone.name => zone if lookup(zone, "create", false)
  }

  name = each.value.name
  account = {
    id = data.cloudflare_accounts.current.result[0].id
  }
}

resource "cloudflare_dns_record" "dns_records" {
  for_each = {
    for record in local.records : coalesce(record.key, "${substr(lower(record.zone), 0, 20)}_${substr(lower(record.record_type), 0, 5)}_${substr(lower(record.name), 0, 20)}_${substr(md5(record.content), 0, 19)}") => record
  }

  comment = each.value.comment
  content = each.value.record_type == "TXT" ? "\"${each.value.content}\"" : lower(each.value.content)
  # Provider v5 stores the fully qualified name and warns about relative ones.
  name = (
    contains(["", "@"], each.value.name_trimmed) ? lower(each.value.zone) :
    each.value.name_trimmed == lower(each.value.zone) ? each.value.name_trimmed :
    endswith(each.value.name_trimmed, ".${lower(each.value.zone)}") ? each.value.name_trimmed :
    "${each.value.name_trimmed}.${lower(each.value.zone)}"
  )
  priority = each.value.priority
  proxied  = each.value.proxied
  ttl      = each.value.proxied == true ? 1 : coalesce(each.value.ttl, 1)
  type     = each.value.record_type
  zone_id  = local.zone_ids[each.value.zone]
}

moved {
  from = cloudflare_record.dns_records
  to   = cloudflare_dns_record.dns_records
}
