# Happy Path Examples - Valid RFC 1918 CIDRs
module "valid_class_a_small" {
  source     = "../"
  cidr_block = "10.0.0.0/16"
}

module "valid_class_a_large" {
  source     = "../"
  cidr_block = "10.255.0.0/16"
}

module "valid_class_b_small" {
  source     = "../"
  cidr_block = "172.16.0.0/24"
}

module "valid_class_b_edge" {
  source     = "../"
  cidr_block = "172.31.255.0/24"
}

module "valid_class_c" {
  source     = "../"
  cidr_block = "192.168.1.0/24"
}

module "valid_class_c_full" {
  source     = "../"
  cidr_block = "192.168.0.0/16"
}

# Unhappy Path Examples - Invalid CIDRs
module "invalid_public_ip" {
  source     = "../"
  cidr_block = "8.8.8.0/24"
}

module "invalid_class_a_too_broad" {
  source     = "../"
  cidr_block = "10.0.0.0/7"
}

module "invalid_class_b_outside_range" {
  source     = "../"
  cidr_block = "172.15.0.0/16"
}

module "invalid_class_b_too_broad" {
  source     = "../"
  cidr_block = "172.16.0.0/11"
}

module "invalid_class_c_outside_range" {
  source     = "../"
  cidr_block = "192.169.0.0/16"
}

module "invalid_class_c_too_broad" {
  source     = "../"
  cidr_block = "192.168.0.0/15"
}
