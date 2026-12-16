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
  ingress {
    from_port = var.prometheus-port
    to_port = var.prometheus-port
    protocol = "tcp"
    cidr_blocks = [var.my-ip]
    description = "To prometheus service from my IP Address"
  }
  ingress {
    from_port = var.blackbox-exporter-port
    to_port = var.blackbox-exporter-port
    protocol = "tcp"
    cidr_blocks = [var.my-ip]
    description = "To access blackbox service from my IP Address"
  }
  ingress {
    from_port = var.grafana-port
    to_port = var.grafana-port
    protocol = "tcp"
    cidr_blocks = [var.my-ip]
    description = "To access grafana service from my IP Address"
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