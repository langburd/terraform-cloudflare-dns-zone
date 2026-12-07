# Terraform Cloudflare DNS Zones module example

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.8.0 |
| <a name="requirement_cloudflare"></a> [cloudflare](#requirement\_cloudflare) | ~> 5.30 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_cloudflare_dns"></a> [cloudflare\_dns](#module\_cloudflare\_dns) | ../../ | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_cloudflare_api_token"></a> [cloudflare\_api\_token](#input\_cloudflare\_api\_token) | The API token for your Cloudflare account. | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_cloudflare_created_zones"></a> [cloudflare\_created\_zones](#output\_cloudflare\_created\_zones) | Cloudflare created DNS zones. |
| <a name="output_cloudflare_existing_zones"></a> [cloudflare\_existing\_zones](#output\_cloudflare\_existing\_zones) | Cloudflare existing DNS zones. |
<!-- END_TF_DOCS -->
