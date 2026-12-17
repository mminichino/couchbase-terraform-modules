#

variable "region" {
  type    = string
  default = "us-east-2"
}

variable "vpc_cidr" {
  type    = string
  default = "10.81.0.0/16"
}

variable "public_key_secret_name" {
  description = "Name of the AWS Secrets Manager secret containing the SSH public key (JSON key: \"key\")"
  type        = string
  default     = null
}

variable "private_key_secret_name" {
  description = "Name of the AWS Secrets Manager secret containing the SSH private key (JSON key: \"key\")"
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
}

variable "password_secret" {
  description = "Name of the AWS Secrets Manager secret containing the cluster password (JSON key: \"key\"). Used when password is not set."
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

variable "cbctl_version" {
  description = "cbctl release tag installed from github.com/mminichino/cbctl"
  type        = string
  default     = "v0.5.0"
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

variable "root_volume_size" {
  description = "Root volume size in GB. IOPS are set from Couchbase Capella AWS gp3 defaults for this size."
  type        = number
  default     = 64
}

variable "data_volume_size" {
  description = "Data volume size in GB. IOPS are set from Couchbase Capella AWS gp3 defaults for this size."
  type        = number
  default     = 256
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
      machine_type = "m5.xlarge"
      services     = ["data", "index", "query"]
    }
  ]
}

variable "tags" {
  description = "Optional tags"
  type        = map(string)
  default     = {}
}
