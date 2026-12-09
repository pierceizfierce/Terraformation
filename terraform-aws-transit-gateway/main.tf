terraform {
  required_version = ">= 1.7.0, < 2.0.0"
}
module "design" {
  source = "./modules/address-plan"
}
# A credential-free route design. The native module consumes the same outputs.
output "routes" {
  value = module.design.routes
}
output "subnets" {
  value = module.design.subnets
}
