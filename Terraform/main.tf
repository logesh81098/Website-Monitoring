module "vpc" {
  source = "./module/vpc"
}

module "security-groups" {
  source = "./module/security-groups"
  vpc-id = module.vpc.vpc-id
}

module "ec2-keypair" {
  source = "./module/ec2-keypair"
}

module "iam" {
  source = "./module/iam"
}