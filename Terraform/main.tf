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

module "ec2-instance" {
  source = "./module/ec2-instance"
  public-subnet-id = module.vpc.public-subnet-id
  security-group = module.security-groups.security-group-id
  keypair-name = module.ec2-keypair.keypair-name
  instance-profile = module.iam.iam-instance-profile
}