terraform {
  required_version = ">= 1.7.0, < 2.0.0"
}
module "design" {
  source = "./modules/design"
}
output "design" {
  value = module.design.plan
}
