output "valid_examples" {
  description = "Results for valid RFC 1918 CIDR blocks"
  value = {
    class_a_small = {
      cidr       = module.valid_class_a_small.cidr_block
      compliant  = module.valid_class_a_small.is_rfc_1918_compliant
      range      = module.valid_class_a_small.rfc_1918_range
      message    = module.valid_class_a_small.validation_message
    }
    class_a_large = {
      cidr       = module.valid_class_a_large.cidr_block
      compliant  = module.valid_class_a_large.is_rfc_1918_compliant
      range      = module.valid_class_a_large.rfc_1918_range
      message    = module.valid_class_a_large.validation_message
    }
    class_b_small = {
      cidr       = module.valid_class_b_small.cidr_block
      compliant  = module.valid_class_b_small.is_rfc_1918_compliant
      range      = module.valid_class_b_small.rfc_1918_range
      message    = module.valid_class_b_small.validation_message
    }
    class_b_edge = {
      cidr       = module.valid_class_b_edge.cidr_block
      compliant  = module.valid_class_b_edge.is_rfc_1918_compliant
      range      = module.valid_class_b_edge.rfc_1918_range
      message    = module.valid_class_b_edge.validation_message
    }
    class_c = {
      cidr       = module.valid_class_c.cidr_block
      compliant  = module.valid_class_c.is_rfc_1918_compliant
      range      = module.valid_class_c.rfc_1918_range
      message    = module.valid_class_c.validation_message
    }
    class_c_full = {
      cidr       = module.valid_class_c_full.cidr_block
      compliant  = module.valid_class_c_full.is_rfc_1918_compliant
      range      = module.valid_class_c_full.rfc_1918_range
      message    = module.valid_class_c_full.validation_message
    }
  }
}

output "invalid_examples" {
  description = "Results for invalid CIDR blocks"
  value = {
    public_ip = {
      cidr       = module.invalid_public_ip.cidr_block
      compliant  = module.invalid_public_ip.is_rfc_1918_compliant
      range      = module.invalid_public_ip.rfc_1918_range
      message    = module.invalid_public_ip.validation_message
    }
    class_a_too_broad = {
      cidr       = module.invalid_class_a_too_broad.cidr_block
      compliant  = module.invalid_class_a_too_broad.is_rfc_1918_compliant
      range      = module.invalid_class_a_too_broad.rfc_1918_range
      message    = module.invalid_class_a_too_broad.validation_message
    }
    class_b_outside_range = {
      cidr       = module.invalid_class_b_outside_range.cidr_block
      compliant  = module.invalid_class_b_outside_range.is_rfc_1918_compliant
      range      = module.invalid_class_b_outside_range.rfc_1918_range
      message    = module.invalid_class_b_outside_range.validation_message
    }
    class_b_too_broad = {
      cidr       = module.invalid_class_b_too_broad.cidr_block
      compliant  = module.invalid_class_b_too_broad.is_rfc_1918_compliant
      range      = module.invalid_class_b_too_broad.rfc_1918_range
      message    = module.invalid_class_b_too_broad.validation_message
    }
    class_c_outside_range = {
      cidr       = module.invalid_class_c_outside_range.cidr_block
      compliant  = module.invalid_class_c_outside_range.is_rfc_1918_compliant
      range      = module.invalid_class_c_outside_range.rfc_1918_range
      message    = module.invalid_class_c_outside_range.validation_message
    }
    class_c_too_broad = {
      cidr       = module.invalid_class_c_too_broad.cidr_block
      compliant  = module.invalid_class_c_too_broad.is_rfc_1918_compliant
      range      = module.invalid_class_c_too_broad.rfc_1918_range
      message    = module.invalid_class_c_too_broad.validation_message
    }
  }
}
