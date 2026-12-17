#

variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
}

variable "gcp_region" {
  type    = string
  default = "us-central1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.81.0.0/16"
}

variable "public_key_secret_name" {
  description = "Name of the Secret Manager secret containing the SSH public key (JSON key: \"key\")"
  type        = string
  default     = null
}

variable "private_key_secret_name" {
  description = "Name of the Secret Manager secret containing the SSH private key (JSON key: \"key\")"
  type        = string
  default     = null
}

variable "public_key_file" {
  description = "SSH public key filename in ~/.ssh (e.g. id_rsa.pub). Used instead of public_key_secret_name when set."
  type        = string
  default     = null
}

variable "private_key_file" {
  description = "SSH private key filename in ~/.ssh (e.g. id_rsa). Used instead of private_key_secret_name when set."
  type        = string
  default     = null
}

variable "password" {
  description = "Couchbase cluster admin password"
  type        = string
  default     = null
  sensitive   = true
}

variable "password_secret" {
  description = "Name of the Secret Manager secret containing the cluster password (JSON key: \"password\"). Used when password is not set."
  type        = string
  default     = null
}

variable "software_version" {
  description = "Couchbase Enterprise GA version. Set exactly one of software_version or software_package_file."
  type        = string
  default     = null
}

variable "software_package_file" {
  description = "Path to a local Couchbase Server .deb package to upload and install instead of a GA release. Set exactly one of software_version or software_package_file."
  type        = string
  default     = null
}

variable "cluster_name" {
  description = "Couchbase cluster name"
  type        = string
  default     = "cbserver"
}

variable "data_path" {
  description = "Couchbase data path on each node"
  type        = string
  default     = "/cbdata"
}

variable "data_volume_size" {
  description = "The data volume size in GB"
  default     = 256
  type        = number
}

variable "data_volume_type" {
  description = "The data volume type"
  default     = "hyperdisk-balanced"
  type        = string
}

variable "root_volume_size" {
  description = "The root volume size in GB"
  default     = 64
  type        = number
}

variable "root_volume_type" {
  description = "The root volume type"
  default     = "hyperdisk-balanced"
  type        = string
}

variable "node_groups" {
  type = list(object({
    node_count   = number
    machine_type = string
    services     = list(string)
  }))
  default = [
    {
      node_count   = 3
      machine_type = "n4-standard-8"
      services     = ["data", "index", "query"]
    }
  ]
}

variable "labels" {
  description = "Optional resource labels"
  type        = map(string)
  default     = {}
}
