output "vpc_id" {
  description = "VPC ID"
  value       = module.this.vpc_id
}

output "private_subnets" {
  description = "Private subnet IDs"
  value       = module.this.private_subnets
}

output "public_subnets" {
  description = "Public subnet IDs"
  value       = module.this.public_subnets
}

output "azs" {
  description = "Availability zones used"
  value       = local.azs
}

output "private_route_table_ids" {
  description = "Private route table IDs"
  value       = module.this.private_route_table_ids
}

output "s3_endpoint_id" {
  description = "S3 VPC Gateway Endpoint ID"
  value       = try(aws_vpc_endpoint.s3[0].id, null)
}

output "dynamodb_endpoint_id" {
  description = "DynamoDB VPC Gateway Endpoint ID"
  value       = try(aws_vpc_endpoint.dynamodb[0].id, null)
}
