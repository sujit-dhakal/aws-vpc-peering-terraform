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
