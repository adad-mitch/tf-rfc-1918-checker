locals {
  # RFC 1918 private IP ranges with their integer boundaries
  rfc_1918_ranges = {
    "10.0.0.0/8" = {
      start = 167772160   # 10.0.0.0
      end   = 184549375   # 10.255.255.255
    }
    "172.16.0.0/12" = {
      start = 2886729728  # 172.16.0.0
      end   = 2887778303  # 172.31.255.255
    }
    "192.168.0.0/16" = {
      start = 3232235520  # 192.168.0.0
      end   = 3232301055  # 192.168.255.255
    }
  }
  
  # Helper function to convert IP string to integer
  ip_to_int = {
    for ip_str in [cidrhost(var.cidr_block, 0), cidrhost(var.cidr_block, pow(2, 32 - tonumber(split("/", var.cidr_block)[1])) - 1)] :
    ip_str => sum([
      for i, octet in split(".", ip_str) :
      tonumber(octet) * pow(256, 3 - i)
    ])
  }
  
  # Get start and end IPs of the input CIDR range
  cidr_start_ip = cidrhost(var.cidr_block, 0)
  cidr_end_ip   = cidrhost(var.cidr_block, pow(2, 32 - tonumber(split("/", var.cidr_block)[1])) - 1)
  
  cidr_start_int = local.ip_to_int[local.cidr_start_ip]
  cidr_end_int   = local.ip_to_int[local.cidr_end_ip]
  
  # Check if the ENTIRE CIDR range falls within any RFC 1918 range
  rfc_1918_compliance_check = {
    for range_name, range_bounds in local.rfc_1918_ranges :
    range_name => (
      local.cidr_start_int >= range_bounds.start &&
      local.cidr_end_int <= range_bounds.end
    )
  }
  
  is_rfc_1918_compliant = anytrue(values(local.rfc_1918_compliance_check))
  
  # Determine which RFC 1918 range contains the entire CIDR
  rfc_1918_range = local.is_rfc_1918_compliant ? [
    for range_name, is_compliant in local.rfc_1918_compliance_check :
    range_name if is_compliant
  ][0] : null
}
