#############################################################################################################################
#                                         Security Group - Module
#############################################################################################################################

#Security groups
resource "aws_security_group" "website-monitoring-sg" {
  vpc_id = var.vpc-id
  ingress {
    from_port = var.ssh-port
    to_port = var.ssh-port
    protocol = "tcp"
    cidr_blocks = [ var.my-ip ]
    description = "Inbound rule for SSH connection from my IP Address"
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Outbount rule to open all ports for anywhere IP address"
  }
  tags = {
    Name = "Website Monitoring Security Group"
  }
}