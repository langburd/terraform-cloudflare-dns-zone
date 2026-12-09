# Terraform Cloudflare DNS Zone Module

This Terraform module manages Cloudflare DNS zones and records.
It provides functionality to both create new DNS zones and manage records within existing zones using one YAML file.
The module is published in both [Terraform](https://registry.terraform.io/modules/langburd/dns-zone/cloudflare) and [OpenTofu](https://search.opentofu.org/module/langburd/dns-zone/cloudflare) registries.

## Features

- Create new Cloudflare DNS zones
- Manage existing Cloudflare DNS zones
- Create and manage DNS records of various types
- Supports multiple DNS records across different zones

## Usage

```terraform
module "cloudflare_dns" {
  source  = "langburd/dns-zone/cloudflare"
  version = "~> 2.0"

  # Path to your YAML configuration file
  zones_file = "./zones.yaml"
}
```

Example of `zones.yaml` (filename could be arbitrary):

```yaml
---
# zones.yaml
dns_zones:
  - name: some-example-domain.com
    create: true
    default_ttl: 3600
    records:
      A:
        - name: '@'
          content: 5.6.7.8
        - name: ftp
          comment: 'FTP server'
          content: 1.2.3.4
          ttl: 600
      CNAME:
        - name: www
          key: some-example-domain.com/CNAME/www
          content: some-example-domain.com
          proxied: true
          ttl: 1
        - name: mail
          content: ghs.googlehosted.com
      MX:
        - name: '@'
          content: aspmx.l.google.com
          priority: 10
        - name: '@'
          content: alt1.aspmx.l.google.com
          priority: 20
      TXT:
        - name: '@'
          comment: 'Google site verification'
          content: v=spf1 include:_spf.google.com ~all
        - name: '@'
          comment: 'Azure domain verification'
          content: MS=ms18454532
```

### Record fields

| Field | Required | Description |
|-------|:--------:|-------------|
| `name` | yes | Record name: relative to the zone (`www`), `@` for the zone apex, or fully qualified. The module always sends the fully qualified name, which is what Cloudflare stores. |
| `content` | yes | Record content. |
| `comment` | no | Free-text comment. |
| `priority` | no | Priority, for MX records. |
| `proxied` | no | Whether the record is proxied by Cloudflare. A proxied record always uses TTL `1` (automatic). |
| `ttl` | no | TTL in seconds. Falls back to the zone's `default_ttl`, then to `1` (automatic). |
| `key` | no | Unique identifier of the record across the whole file. When set, it is the record's state address (`dns_records["<key>"]`), so changing `content` is an in-place update. When omitted, the address is derived from the zone, type, name and a hash of `content`, so changing `content` recreates the record. |

## Upgrading from 1.x

1. Use Terraform 1.8+, or OpenTofu 1.11.12+ / 1.12.4+. Cross-type `moved` blocks
   need them; older OpenTofu releases pass the wrong source provider address to the
   provider and the move fails with "Unable to Move Resource State"
   ([opentofu/opentofu#4352](https://github.com/opentofu/opentofu/issues/4352)).
2. Run module 1.x with Cloudflare provider `4.52.5` and apply once, as the
   [Cloudflare v5 migration guide](https://github.com/cloudflare/terraform-provider-cloudflare/blob/main/docs/guides/version-5-migration.md) requires.
3. Upgrade to module 2.x. Its `moved` block carries every record from
   `cloudflare_record` to `cloudflare_dns_record`. Records show as moves with no
   destroys. Zones managed with `create: true` may show in-place updates of
   computed attributes.
4. The outputs change shape. `dns_records` returns provider v5 record objects.
   `created_zones` and `existing_zones` return only `id`, `name`, `status`,
   `type`, `paused`, `account_id` and `name_servers` for each zone; the
   provider's deprecated zone attributes are left out, so passing these outputs
   on raises no deprecation warnings. Callers that read them need these changes:

   | 1.x attribute | 2.x attribute |
   |---------------|---------------|
   | `dns_records["<key>"].hostname` | `dns_records["<key>"].name` |
   | `dns_records["<key>"].name` (relative) | `dns_records["<key>"].name` (fully qualified) |
   | `dns_records["<key>"].value` | `dns_records["<key>"].content` |
   | `created_zones["<zone>"].zone` | `created_zones["<zone>"].name` |
   | Other zone attributes | Not exported |

5. Adding `key` to an existing record changes its state address, so the record is
   recreated unless you add a `moved` block from the old address to the new one.
   Find the old address with `terraform state list` (or `tofu state list`):

   ```console
   $ tofu state list | grep dns_records
   module.cloudflare_dns.cloudflare_dns_record.dns_records["some-example-domain._cname_www_f97958b83ec49ba83df"]
   ```

   Then add the block next to the module call:

   ```terraform
   moved {
     from = module.cloudflare_dns.cloudflare_dns_record.dns_records["some-example-domain._cname_www_f97958b83ec49ba83df"]
     to   = module.cloudflare_dns.cloudflare_dns_record.dns_records["some-example-domain.com/CNAME/www"]
   }
   ```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.8.0 |
| <a name="requirement_cloudflare"></a> [cloudflare](#requirement\_cloudflare) | >= 5.30.0, < 6.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_cloudflare"></a> [cloudflare](#provider\_cloudflare) | >= 5.30.0, < 6.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [cloudflare_dns_record.dns_records](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/dns_record) | resource |
| [cloudflare_zone.created_zones](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/zone) | resource |
| [cloudflare_accounts.current](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/data-sources/accounts) | data source |
| [cloudflare_zone.existing_zones](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/data-sources/zone) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_zones_file"></a> [zones\_file](#input\_zones\_file) | Path to the YAML file containing DNS zones and records. | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_created_zones"></a> [created\_zones](#output\_created\_zones) | Cloudflare DNS zones created by the module, by name: id, name, status, type, paused, account\_id and name\_servers. |
| <a name="output_dns_records"></a> [dns\_records](#output\_dns\_records) | Cloudflare DNS records. |
| <a name="output_existing_zones"></a> [existing\_zones](#output\_existing\_zones) | Existing Cloudflare DNS zones, by name: id, name, status, type, paused, account\_id and name\_servers. |
<!-- END_TF_DOCS -->

## Notes

- The module automatically handles TXT record content formatting by adding required quotes
- Zone IDs are automatically looked up and managed internally
- Record names are automatically formatted to ensure uniqueness

## Contributing

Contributions are welcome! This project uses pre-commit hooks to ensure code quality. Please make sure to install and run pre-commit before submitting any changes.

The tests in `tests/` run against a mocked Cloudflare provider and need no credentials: `terraform test` (or `tofu test`).

## License

<a href="https://opensource.org/license/mit"><img src="https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge" alt="MIT License"></a>

<details>
<summary>MIT License</summary>
<br/>
<br/>

Complete license is available in the [`LICENSE`](LICENSE) file.

```text
Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

</details>

## Trademarks

All other trademarks referenced herein are the property of their respective owners.

## Copyrights

Copyright © 2024-2025 [Avi Langburd](https://github.com/langburd)
