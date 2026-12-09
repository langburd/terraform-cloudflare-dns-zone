mock_provider "cloudflare" {}

variables {
  zones_file = "tests/fixtures/zones.yaml"
}

run "record_keys" {
  command = plan

  assert {
    condition = toset(keys(cloudflare_dns_record.dns_records)) == toset([
      "at",
      "empty",
      "relative",
      "upper-trailing-dot",
      "zone-name",
      "zone-name-trailing-dot",
      "qualified",
      "zone-suffix-without-dot",
      "multi-label",
      "wildcard",
      # Unkeyed records: the 1.x key, computed independently of main.tf.
      "example.com_a_ftp_0ad85ab46fd7a1d576d",
      "example.com_a_a-very-long-record-n_0def56b885b7865eb61",
      "example.com_txt_@_672bfbbf102e0393a92",
      "some-example-domain._cname_www_f97958b83ec49ba83df",
    ])
    error_message = "Record keys changed: ${jsonencode(sort(keys(cloudflare_dns_record.dns_records)))}"
  }
}

run "zone_outputs" {
  command = plan

  assert {
    condition = toset(keys(output.existing_zones["example.com"])) == toset([
      "id", "name", "status", "type", "paused", "account_id", "name_servers",
    ])
    error_message = "existing_zones fields changed: ${jsonencode(sort(keys(output.existing_zones["example.com"])))}"
  }
}

run "record_names" {
  command = plan

  assert {
    condition = {
      for key, record in cloudflare_dns_record.dns_records : key => record.name
      } == {
      "at"                                                     = "example.com"
      "empty"                                                  = "example.com"
      "relative"                                               = "www.example.com"
      "upper-trailing-dot"                                     = "www.example.com"
      "zone-name"                                              = "example.com"
      "zone-name-trailing-dot"                                 = "example.com"
      "qualified"                                              = "mail.example.com"
      "zone-suffix-without-dot"                                = "notexample.com.example.com"
      "multi-label"                                            = "a.b.example.com"
      "wildcard"                                               = "*.example.com"
      "example.com_a_ftp_0ad85ab46fd7a1d576d"                  = "ftp.example.com"
      "example.com_a_a-very-long-record-n_0def56b885b7865eb61" = "a-very-long-record-name-here.example.com"
      "example.com_txt_@_672bfbbf102e0393a92"                  = "example.com"
      "some-example-domain._cname_www_f97958b83ec49ba83df"     = "www.some-example-domain.com"
    }
    error_message = "Record names changed: ${jsonencode({ for key, record in cloudflare_dns_record.dns_records : key => record.name })}"
  }
}
