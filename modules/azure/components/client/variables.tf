variable "id" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "node_groups" {
  type = list(object({
    node_count   = number
    machine_type = string
  }))
}

variable "admin_username" {
  type    = string
  default = "ubuntu"
}

variable "public_key_file" {
  description = "SSH public key filename under ~/.ssh"
  type        = string
}

variable "root_volume_size" {
  type    = number
  default = 64
}

variable "tags" {
  type    = map(string)
  default = {}
}
