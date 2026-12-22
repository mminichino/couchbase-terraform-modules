provider "azurerm" {
  features {}
}

module "id" {
  source = "../../../modules/azure/components/id"
}

module "network" {
  source   = "../../../modules/azure/components/network"
  id       = module.id.id
  location = var.location
  tags     = var.tags
}

module "cosmos" {
  source              = "../../../modules/azure/components/cosmos"
  id                  = module.id.id
  resource_group_name = module.network.resource_group_name
  location            = module.network.location
  tags                = var.tags
}

module "client" {
  source              = "../../../modules/azure/components/client"
  id                  = module.id.id
  resource_group_name = module.network.resource_group_name
  location            = module.network.location
  subnet_id           = module.network.subnet_id
  node_groups         = var.clients
  public_key_file     = var.public_key_file
  tags                = var.tags
}
