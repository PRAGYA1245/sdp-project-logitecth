variable "aws_region" {
  type    = string
  default = "ap-south-1"
}
variable "project_name" {
  type    = string
  default = "logifleet"
}
variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "image_repository" {
  description = "Public GHCR namespace, for example ghcr.io/your-github-user."
  type        = string
}
variable "image_tag" {
  type    = string
  default = "latest"
}
variable "mysql_root_password" {
  type      = string
  sensitive = true
}
variable "mysql_app_password" {
  type      = string
  sensitive = true
}
variable "app_jwt_secret" {
  type      = string
  sensitive = true
}

variable "allowed_cidr" {
  description = "CIDR allowed to reach the public frontend/API."
  type        = string
  default     = "0.0.0.0/0"
}
variable "ssh_cidr" {
  description = "Optional CIDR allowed SSH access. Empty means no SSH exposure."
  type        = string
  default     = ""
}
variable "key_name" {
  description = "Optional existing EC2 key pair; needed only with ssh_cidr."
  type        = string
  default     = ""
}
