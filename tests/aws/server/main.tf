#

provider "aws" {
  region = var.region
}

module "server" {
  source                  = "../../../modules/aws/server"
  tags                    = var.tags
  software_version        = var.software_version
  software_package_file   = var.software_package_file
  node_groups             = var.nodes
  private_key_secret_name = var.private_key_secret_name
  public_key_secret_name  = var.public_key_secret_name
}
