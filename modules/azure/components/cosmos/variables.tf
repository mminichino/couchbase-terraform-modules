variable "id" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "consistency_level" {
  type    = string
  default = "Session"
}

variable "tags" {
  type    = map(string)
  default = {}
}
