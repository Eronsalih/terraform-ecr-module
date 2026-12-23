# Moduli ECR

Krijon nje ECR repository me lifecycle policy.

## Perdorimi

module "ecr" {
  source = "./modules/ecr"
  name   = "erons-ecr-repo"
}
