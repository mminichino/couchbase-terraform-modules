output "client_public_ip" {
  value = module.client.nodes[0].public_ip
}

output "region" {
  value = var.region
}

output "instance_profile_name" {
  value = module.dynamodb_access.instance_profile_name
}
