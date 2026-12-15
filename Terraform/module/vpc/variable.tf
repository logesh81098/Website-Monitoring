variable "vpc-cidr" {
  default = "10.0.0.0/16"
}

variable "public-subnet-cidr" {
  default = "10.0.1.0/24"
}

variable "az" {
  default = "ap-south-1a"
}

variable "private-subnet-cidr" {
  default = "10.0.4.0/24"
}

variable "private-infra-toggle" {
  type = bool
  description = "To control private facing infrastructure deployment"
  default = false
}