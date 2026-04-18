variable "primary_provider" {
  description = "Primary AWS provider alias"
  type        = string
}

variable "secondary_provider" {
  description = "Secondary AWS provider alias"
  type        = string
}

variable "primary_vpc_cidr" {
  description = "CIDR block for primary vpc"
  type        = string
}

variable "secondary_vpc_cidr" {
  description = "CIDR block for secondary vpc"
  type        = string
}

variable "primary_subnet_cidr" {
  description = "CIDR block for primary subnet"
  type        = string
}

variable "secondary_subnet_cidr" {
  description = "CIDR block for secondary subnet"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "primary_key_name" {
  description = "Primary EC2 key name"
  type        = string
}

variable "secondary_key_name" {
  description = "Secondary EC2 key name"
  type        = string
}
