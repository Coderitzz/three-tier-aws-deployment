output "web_public_ip" {
  value = module.web.public_ip
}

output "db_private_ip" {
  value = module.db.private_ip
}
