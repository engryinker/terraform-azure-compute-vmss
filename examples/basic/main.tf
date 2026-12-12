terraform {
  required_version = ">= 1.7.0"
}

module "compute-vmss" {
  source = "../.."

  resource_group_name = "rg-example"
  location            = "eastus"

  workload    = "example"
  env         = "dev"
  owner       = "cloud-ops@copeland.com"
  cost_center = "CC-7200"

  virtual_machine_scale_sets = {} # see README Inputs table / upstream module docs for the per-entry schema
}
