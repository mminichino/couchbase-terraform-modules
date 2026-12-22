locals {
  nodes = flatten([
    for group_index, spec in var.node_groups : [
      for node_index in range(spec.node_count) : {
        key          = "${group_index}-${node_index}"
        machine_type = spec.machine_type
        name         = "client${group_index}${node_index + 1}-${var.id}"
      }
    ]
  ])
  node_map = { for node in local.nodes : node.key => node }
  public_key = trimspace(file(pathexpand("~/.ssh/${var.public_key_file}")))
}

resource "azurerm_public_ip" "client" {
  for_each            = local.node_map
  name                = "pip-${each.value.name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_network_interface" "client" {
  for_each            = local.node_map
  name                = "nic-${each.value.name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.client[each.key].id
  }
}

resource "azurerm_linux_virtual_machine" "client" {
  for_each            = local.node_map
  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name
  size                = each.value.machine_type
  admin_username      = var.admin_username
  network_interface_ids = [
    azurerm_network_interface.client[each.key].id,
  ]
  custom_data = base64encode(file("${path.module}/scripts/client.sh"))
  tags        = var.tags

  admin_ssh_key {
    username   = var.admin_username
    public_key = local.public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
    disk_size_gb         = var.root_volume_size
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
}
