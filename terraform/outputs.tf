# give cluster name
output "cluster_name" {
  value = module.eks.cluster_name
}

# aws region to apply changes
output "region" {
  value = "ap-south-1"
}

# vpc id
output "vpc_id" {
  value = module.jerney_vpc.default_vpc_id
}

# cluster_endpoint
output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}