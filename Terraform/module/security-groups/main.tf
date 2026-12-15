###############################################################################################################################
#                                            Security Group Module
###############################################################################################################################

#Security Group
resource "aws_security_group" "website-monitoring-server-sg" {
  name = "Website Monitoring Server SG"
  description = "Security Group created for website monitoring server"
  vpc_id = var.vpc-id
  ingress {
    from_port = var.ssh-port
    to_port = var.ssh-port
    protocol = "tcp"
    cidr_blocks = [var.my-ip]
    description = "SSH access from my IP Address"
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Outbound traffic from anywhere on any ip address"
  }
  tags = {
    Name = "Website Monitoring Server SG"
  }
}