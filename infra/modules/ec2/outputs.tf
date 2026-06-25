output "instance_id" {
 description = "This is insta1"
 value = aws_instance.server.id
 }

# modules/ec2/outputs.tf
output "public_ip" {
  value = aws_instance.server.public_ip
}

output "private_ip" {
  value = aws_instance.server.private_ip
}
