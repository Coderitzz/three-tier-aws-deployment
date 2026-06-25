#!/bin/bash
cd infra && terraform apply -auto-approve

WEB_IP=$(terraform output -raw web_public_ip)
DB_IP=$(terraform output -raw db_private_ip)

cd ../ansible
cat > inventory.ini << EOF
[webservers]
${WEB_IP} ansible_user=ec2-user ansible_ssh_private_key_file=~/.ssh/devops-key.pem

[dbservers]
${DB_IP} ansible_user=ec2-user ansible_ssh_private_key_file=~/.ssh/devops-key.pem ansible_ssh_common_args='-o ProxyJump=ec2-user@${WEB_IP}'
EOF

ansible-playbook -i inventory.ini site.yml --vault-password-file vault/.vault_pass
