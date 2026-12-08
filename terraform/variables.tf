variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/24"
}

variable "vpc_name" {
  type    = string
  default = "jerney"
}

variable "cluster_name" {
  type    = string
  default = "jerney"
}

variable "k8s_version" {
  type    = string
  default = "1.37"
}

locals {
  azs             = slice(data.aws_availability_zones.available.names, 0, 3) # get only first three
  private_subnets = [for k, v in local.azs : cidrsubnet(var.vpc_cidr, 3, k)]
  public_subnets  = [for k, v in local.azs : cidrsubnet(var.vpc_cidr, 3, k + 4)]
}