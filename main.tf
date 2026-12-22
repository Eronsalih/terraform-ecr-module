provider "aws" {
  region = "eu-central-1"
}

module "ecr" {
  source = "./modules/ecr"
  name   = "erons-ecr-repo"
}

output "ecr_url" {
  value = module.ecr.repository_url
}