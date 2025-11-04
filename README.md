# RFC 1918 CIDR Checker Module

This is a "data" Terraform module to validate whether a given CIDR block complies with RFC 1918 private IP address ranges. By "data", I mean that the module acts like more of a data source; it doesn't actually provision anything, and is provider-agnostic.

This is useful for validating your IP address ranges when provisioning things like AWS VPCs, etc. There are very few (read: maybe BYOIP on the cloud, not much else) instances in which you'd want to use a non-RFC-1918-compliant range for your private networks — even if you never want to publicly route to them. I have personally lost some considerable time dealing with poor IPAM in environments managed by Terraform, so this seemed like a useful thing to have.

## RFC 1918 Private IP Ranges

- `10.0.0.0/8` (10.0.0.0 - 10.255.255.255)
- `172.16.0.0/12` (172.16.0.0 - 172.31.255.255)  
- `192.168.0.0/16` (192.168.0.0 - 192.168.255.255)

## Usage

### Basic Usage

```hcl
module "rfc_1918_check" {
  source     = "./rfc-1918-checker"
  cidr_block = "10.0.0.0/16"
}

output "is_compliant" {
  value = module.rfc_1918_check.is_rfc_1918_compliant
}
```

### With Validation in terraform_data

```hcl
module "vpc_cidr_check" {
  source     = "./rfc-1918-checker"
  cidr_block = var.vpc_cidr
}

resource "terraform_data" "vpc_cidr_validation" {
  lifecycle {
    precondition {
      condition     = module.vpc_cidr_check.is_rfc_1918_compliant
      error_message = module.vpc_cidr_check.validation_message
    }
  }
}

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  
  depends_on = [terraform_data.vpc_cidr_validation]
}
```

## Inputs

| Name | Description | Type | Required |
|------|-------------|------|----------|
| cidr_block | The CIDR block to check for RFC 1918 compliance | string | yes |

## Outputs

| Name | Description |
|------|-------------|
| is_rfc_1918_compliant | Boolean indicating whether the CIDR block is RFC 1918 compliant |
| rfc_1918_range | The RFC 1918 range that contains this CIDR (if compliant) |
| cidr_block | The input CIDR block that was checked |
| validation_message | Human-readable validation message |

## Validation Logic

This module validates that the **entire CIDR range** falls within RFC 1918 boundaries, not just the network address. For example:

- `10.0.0.0/7` would be **invalid** because it spans `10.0.0.0` to `11.255.255.255`, extending beyond the `10.0.0.0/8` RFC 1918 range
- `172.15.0.0/16` would be **invalid** because `172.15.x.x` is outside the RFC 1918 `172.16.0.0/12` range

## Examples

### Valid RFC 1918 CIDRs
- `10.0.0.0/16` ✅ (10.0.0.0 - 10.0.255.255, within 10.0.0.0/8)
- `172.16.0.0/24` ✅ (172.16.0.0 - 172.16.0.255, within 172.16.0.0/12)
- `192.168.1.0/24` ✅ (192.168.1.0 - 192.168.1.255, within 192.168.0.0/16)
- `10.255.255.0/24` ✅ (10.255.255.0 - 10.255.255.255, within 10.0.0.0/8)

### Invalid CIDRs
- `8.8.8.0/24` ❌ (Public IP range)
- `172.15.0.0/16` ❌ (172.15.x.x is outside RFC 1918 range)
- `192.169.0.0/16` ❌ (192.169.x.x is outside RFC 1918 range)
- `10.0.0.0/7` ❌ (Spans 10.0.0.0-11.255.255.255, extends beyond 10.0.0.0/8)
- `172.16.0.0/11` ❌ (Spans 172.16.0.0-172.31.255.255 + 172.32.0.0-172.47.255.255, extends beyond 172.16.0.0/12)
