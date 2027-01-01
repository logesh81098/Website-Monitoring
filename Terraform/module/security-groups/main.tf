#############################################################################################################################
#                                         Security Group - Module
#############################################################################################################################

#Security groups
resource "aws_security_group" "website-monitoring-sg" {
  name = "Website Monitoring Server Security Group"
  description = "Security group of website monitoring server"
  vpc_id = var.vpc-id
  ingress {
    from_port = var.ssh-port
    to_port = var.ssh-port
    protocol = "tcp"
    cidr_blocks = [ var.my-ip ]
    description = "Inbound rule for SSH connection from my IP Address"
  }
  ingress {
    from_port = var.prometheus-port
    to_port = var.prometheus-port
    protocol = "tcp"
    cidr_blocks = [var.my-ip]
    description = "Inbound rule to access prometheus from my IP Address"
  }

  ingress {
    from_port = var.blackbox-exporter-port
    to_port = var.blackbox-exporter-port
    protocol = "tcp"
    cidr_blocks = [var.my-ip]
    description = "Inbound rule to access blackbox exporter from my IP Address"
  }

  ingress {
    from_port = var.grafana-port
    to_port = var.grafana-port
    protocol = "tcp"
    cidr_blocks = [var.my-ip]
    description = "Inbound rule to access grafana from my IP address"
  }

  ingress {
    from_port = var.alertmanager-port
    to_port = var.alertmanager-port
    protocol = "tcp"
    cidr_blocks = [var.my-ip]
    description = "Inbound rule to access alertmanaget from my IP address"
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