output "client_public_ip" {
  value = module.client.nodes[0].public_ip
}

output "cosmos_endpoint" {
  value = module.cosmos.endpoint
}

output "cosmos_primary_key" {
  value     = module.cosmos.primary_key
  sensitive = true
}
