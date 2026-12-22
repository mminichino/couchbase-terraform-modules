variable "location" {
  type    = string
  default = "eastus"
}

variable "public_key_file" {
  type    = string
  default = "mminichino-default-key-pair.pub"
}

variable "clients" {
  type = list(object({
    node_count   = number
    machine_type = string
  }))
  default = [{
    node_count   = 1
    machine_type = "Standard_D16as_v5"
  }]
}

variable "tags" {
  type    = map(string)
  default = {}
}
