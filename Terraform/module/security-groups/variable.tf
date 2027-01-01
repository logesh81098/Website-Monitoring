variable "vpc-id" {
  default = {}
}

variable "ssh-port" {
  default = "22"
}

variable "my-ip" {
  default = "49.37.207.217/32"
}

variable "prometheus-port" {
  default = "9090"
}

variable "blackbox-exporter-port" {
  default = "9115"
}

variable "grafana-port" {
  default = "3000"
}

variable "alertmanager-port" {
  default = "9093"
}