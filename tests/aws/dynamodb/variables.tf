variable "region" {
  type    = string
  default = "us-east-2"
}

variable "public_key_file" {
  type    = string
  default = "mminichino-default-key-pair.pub"
}

variable "private_key_file" {
  type    = string
  default = "mminichino-default-key-pair.pem"
}

variable "clients" {
  type = list(object({
    node_count   = number
    machine_type = string
  }))
  default = [{
    node_count   = 1
    machine_type = "c6a.4xlarge"
  }]
}

variable "tags" {
  type    = map(string)
  default = {}
}
