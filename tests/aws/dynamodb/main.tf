provider "aws" {
  region = var.region
}

module "id" {
  source = "../../../modules/aws/components/id"
}

module "vpc" {
  source     = "../../../modules/aws/components/vpc"
  id         = module.id.id
  cidr_block = "10.61.0.0/16"
  tags       = var.tags
}

module "key_pair" {
  source           = "../../../modules/aws/components/key_pair"
  id               = module.id.id
  public_key_file  = var.public_key_file
  private_key_file = var.private_key_file
  tags             = var.tags
}

module "dynamodb_access" {
  source          = "../../../modules/aws/components/dynamodb_access"
  id              = module.id.id
  vpc_id          = module.vpc.vpc_id
  route_table_ids = [module.vpc.route_table_id]
  region          = var.region
  tags            = var.tags
}

module "client" {
  source               = "../../../modules/aws/components/client"
  id                   = module.id.id
  tags                 = var.tags
  private_key          = module.key_pair.private_key
  node_groups          = var.clients
  aws_key_pair         = module.key_pair.key_name
  aws_subnet_id_list   = module.vpc.subnet_id_list
  aws_vpc_cidr         = module.vpc.vpc_cidr
  aws_vpc_id           = module.vpc.vpc_id
  iam_instance_profile = module.dynamodb_access.instance_profile_name
}
