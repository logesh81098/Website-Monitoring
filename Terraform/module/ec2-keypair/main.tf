#############################################################################################################################
#                                           Keypair Module
#############################################################################################################################

#private key
resource "tls_private_key" "private-key" {
  algorithm = "RSA"
  rsa_bits = 4098
}


#EC2 Keypair
resource "aws_key_pair" "website-monitoring-server-keypair" {
  key_name = "Website Monitoring Keypair"
  public_key = tls_private_key.private-key.public_key_openssh
}


#Downloading private key to my PC
resource "local_file" "private-key-download" {
  filename = "website-monitoring-keypair.pem"
  content = tls_private_key.private-key.private_key_openssh
  file_permission = 400
}