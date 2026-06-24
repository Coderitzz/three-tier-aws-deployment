output "vpc_id" {
value = aws_vpc.vpc1.id
}

output "public_subnet_id" {
 value = aws_subnet.subnet1.id
}

output "private_subnet_id" {
 value = aws_subnet.subnet2.id
}
