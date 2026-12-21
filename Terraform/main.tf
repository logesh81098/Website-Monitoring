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
  subnet-id = module.vpc.public-subnet-id
  security-groups = module.security-groups.security-group-id
  keypairs = module.ec2-keypair.keypair-name
  iam-instance-profile = module.iam.iam-instance-profile
}
