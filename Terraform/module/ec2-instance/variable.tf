variable "ami-id" {
  default = "ami-0b536f690ea18620e"
}

variable "instance-type" {
  default = "t3.small"
}

variable "public-subnet-id" {
  default = {}
}

variable "security-group" {
  default = {}
}

variable "keypair-name" {
  default = {}
}

variable "instance-profile" {
  default = {}
}