output "network_name" {
  value       = module.vpc.network_name
  description = "The name of the VPC being created"
}

output "subnet_name" {
  value       = module.vpc.subnets_names[0]
  description = "The name of the subnet being created"
}
