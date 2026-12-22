output "nodes" {
  value = [
    for node in local.nodes : {
      name       = node.name
      public_ip  = azurerm_public_ip.client[node.key].ip_address
      private_ip = azurerm_network_interface.client[node.key].private_ip_address
    }
  ]
}
