variable "id" {
  type = string
}

variable "location" {
  type = string
}

variable "cidr_block" {
  type    = string
  default = "10.71.0.0/16"
}

variable "ssh_allowed_cidrs" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "tags" {
  type    = map(string)
  default = {}
}
