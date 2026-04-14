variable "project_name" {
  type = string
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "block_public_policy" {
  type    = bool
  default = true
}

variable "restrict_public_buckets" {
  type    = bool
  default = true
}

variable "cloudfront_arn" {
  type    = string
  default = null
}
