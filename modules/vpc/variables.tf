variable "vpc_cidr" {
    description = "CIDR block for VPC"
    type = string
}
variable "azs" {
    type = list(string)
}

variable "public_subnet_cidrs" {
    description = "Public subnet CIDRs"
    type = list(string)
}

variable "private_subnet_cidrs" {
    description = "Private subnet CIDRs"
    type = list(string)
}

variable "project_name" {
    description = "Project name for tagging"
    type = string
  
}