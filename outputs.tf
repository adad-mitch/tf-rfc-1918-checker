output "is_rfc_1918_compliant" {
  description = "Whether the CIDR block is RFC 1918 compliant (true/false)."
  value       = local.is_rfc_1918_compliant
}

output "rfc_1918_range" {
  description = "The RFC 1918 range that contains this CIDR (if compliant)."
  value       = local.rfc_1918_range
}

output "cidr_block" {
  description = "The input CIDR block that was checked."
  value       = var.cidr_block
}

output "validation_message" {
  description = "A friendly (or not so friendly) validation message (this can be bubbled up to validation logic you expose to your own module consumers)."
  value = local.is_rfc_1918_compliant ? "CIDR ${var.cidr_block} is RFC 1918 compliant (within ${local.rfc_1918_range})" : "CIDR ${var.cidr_block} is NOT RFC 1918 compliant - must be within 10.0.0.0/8, 172.16.0.0/12, or 192.168.0.0/16"
}
