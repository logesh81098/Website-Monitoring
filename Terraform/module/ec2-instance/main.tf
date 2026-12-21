#############################################################################################################################
#                                         EC2 Instance- Module
#############################################################################################################################

#EC2 Instance
resource "aws_instance" "website-monitoring-server" {
  ami = var.ami-id
  instance_type = var.instance-type
  subnet_id = var.subnet-id
  vpc_security_group_ids = [var.security-groups]
  key_name = var.keypairs
  iam_instance_profile = var.iam-instance-profile
  tags = {
    Name = "Website Monitoring Server"
  }
}
