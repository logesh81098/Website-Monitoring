###############################################################################################################################
#                                          EC2 Keypair Module
###############################################################################################################################

#Key gerenation
resource "tls_private_key" "website-monitoring-server-key" {
  algorithm = "RSA"
  rsa_bits = 4098
}


#EC2-keypair
resource "aws_key_pair" "website-monitoring-server-keypair" {
  key_name = "Website Monitoring Server Keypair"
  public_key = tls_private_key.website-monitoring-server-key.public_key_openssh
}


#Download PEM locally
resource "local_file" "pem-file" {
  filename = "website-monitoring-server-private-key.pem"
  content = tls_private_key.website-monitoring-server-key.private_key_openssh
}
