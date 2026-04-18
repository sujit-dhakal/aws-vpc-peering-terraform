output "primary_vpc_id" {
  value = aws_vpc.primary_vpc.id
}

output "secondary_vpc_id" {
  value = aws_vpc.secondary_vpc.id
}

output "primary_vpc_cidr" {
  value = aws_vpc.primary_vpc.cidr_block
}

output "secondary_vpc_cidr" {
  value = aws_vpc.secondary_vpc.cidr_block
}

output "vpc_peering_connection_id" {
  value = aws_vpc_peering_connection.vpc_peering.id
}

output "vpc_peering_status" {
  value = aws_vpc_peering_connection.vpc_peering.accept_status
}

output "primary_instance_id" {
  value = aws_instance.primary_instance.id
}

output "secondary_instance_id" {
  value = aws_instance.secondary_instance.id
}

output "primary_instance_public_ip" {
  value = aws_instance.primary_instance.public_ip
}

output "secondary_instance_public_ip" {
  value = aws_instance.secondary_instance.public_ip
}

output "primary_instance_private_ip" {
  value = aws_instance.primary_instance.private_ip
}

output "secondary_instance_private_ip" {
  value = aws_instance.secondary_instance.private_ip
}
