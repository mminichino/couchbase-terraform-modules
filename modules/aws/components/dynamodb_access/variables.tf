variable "id" {
  description = "Deployment ID"
  type        = string
}

variable "table_prefix" {
  description = "DynamoDB table name prefix the client may manage"
  type        = string
  default     = "usertable"
}

variable "vpc_id" {
  description = "VPC that receives the DynamoDB gateway endpoint"
  type        = string
}

variable "route_table_ids" {
  description = "Route tables associated with the DynamoDB gateway endpoint"
  type        = list(string)
}

variable "region" {
  description = "AWS region of the DynamoDB endpoint and table ARNs"
  type        = string
}

variable "tags" {
  description = "Optional tags"
  type        = map(string)
  default     = {}
}
