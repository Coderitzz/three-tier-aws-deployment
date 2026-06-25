# Three-Tier AWS Deployment using Terraform, Ansible & Docker

This project automates the deployment of a **Three-Tier Application Architecture on AWS** using **Terraform** for infrastructure provisioning and **Ansible** for configuration management.

The application consists of:

* **Presentation Layer → Nginx**
* **Application Layer → Flask API (Dockerized)**
* **Database Layer → PostgreSQL**

Infrastructure and application setup are fully automated through scripts and configuration files.

---

## Architecture Overview

```text
                    Internet
                        │
                        ▼
                ┌────────────────┐
                │   Web Server    │
                │  Public Subnet  │
                │-----------------│
                │ Nginx           │
                │ Flask API       │
                │ Docker          │
                └────────┬────────┘
                         │
                         │ PostgreSQL
                         ▼
                ┌────────────────┐
                │ Database Server │
                │ Private Subnet  │
                │-----------------│
                │ PostgreSQL      │
                └────────────────┘

Terraform → Infrastructure Provisioning
Ansible → Server Configuration
Docker → Application Deployment
S3 → Terraform Remote State
```

---

## Technologies Used

| Layer            | Technology                    |
| ---------------- | ----------------------------- |
| Infrastructure   | Terraform                     |
| Cloud Provider   | AWS                           |
| Networking       | VPC, Public & Private Subnets |
| Compute          | EC2                           |
| Configuration    | Ansible                       |
| Containerization | Docker, Docker Compose        |
| Backend          | Flask (Python)                |
| Database         | PostgreSQL                    |
| Reverse Proxy    | Nginx                         |
| State Management | AWS S3                        |

---

## Project Structure

```plaintext
three-tier-aws-deployment/
│
├── infra/
│   ├── main.tf
│   ├── variable.tf
│   ├── outputs.tf
│   └── modules/
│       ├── vpc/
│       ├── sg/
│       ├── ec2/
│       └── s3/
│
├── ansible/
│   ├── inventory.ini
│   ├── site.yml
│   ├── roles/
│   │   ├── common/
│   │   ├── docker/
│   │   ├── web/
│   │   └── db/
│   └── vault/
│
├── app/
│   ├── docker-compose.yml
│   ├── api/
│   └── nginx/
│
└── deploy.sh
```

---

# Features

✔ Infrastructure as Code using Terraform
✔ Automated EC2 provisioning
✔ VPC with Public & Private Subnet design
✔ Security Groups configuration
✔ Remote Terraform state using S3
✔ Automated server configuration using Ansible
✔ Dockerized Flask application deployment
✔ PostgreSQL database setup and initialization
✔ Nginx reverse proxy configuration

---

# Prerequisites

Install:

* Terraform
* AWS CLI
* Ansible
* SSH Key Pair
* Docker (handled automatically on deployment server)

Configure AWS credentials:

```bash
aws configure
```

Provide:

```text
AWS Access Key
AWS Secret Key
Default Region
```

---

# Step 1: Clone Repository

```bash
git clone https://github.com/Coderitzz/three-tier-aws-deployment.git

cd three-tier-aws-deployment
```

---

# Step 2: Configure Terraform Variables

Go to:

```plaintext
infra/
```

Create:

```bash
terraform.tfvars
```

Example:

```hcl
aws_region   = "us-east-1"

cidr_block   = "10.10.0.0/16"

subnet_id1   = "10.10.10.0/24"
subnet_id2   = "10.10.20.0/24"

my_ip        = "YOUR_PUBLIC_IP/32"

ami_id       = "ami-xxxxxxxx"

instance_type = "t2.micro"

bucket_name  = "your-unique-tfstate-bucket"
```

---

# Step 3: Configure SSH Key

Place your AWS EC2 private key:

```plaintext
~/.ssh/devops-key.pem
```

Update permission:

```bash
chmod 400 ~/.ssh/devops-key.pem
```

---

# Step 4: Configure Secrets

Open:

```plaintext
ansible/vault/secrets.yml
```

Store database credentials.

Example:

```yaml
db_name: appdb
db_user: admin
db_password: securepassword
```

(Optional)

Encrypt:

```bash
ansible-vault encrypt secrets.yml
```

---

# Step 5: Deploy Infrastructure

Run:

```bash
./deploy.sh
```

The deployment script performs:

### Terraform

```bash
terraform apply -auto-approve
```

Creates:

* VPC
* Public subnet
* Private subnet
* Internet Gateway
* NAT Gateway
* Security Groups
* EC2 Instances
* S3 Bucket

---

### Ansible

Automatically:

* Generates inventory
* Configures web server
* Configures database server
* Installs Docker
* Builds Flask container
* Starts application
* Initializes PostgreSQL

---

# Step 6: Access Application

Open browser:

```text
http://<WEB_SERVER_PUBLIC_IP>
```

Available endpoints:

### Health Check

```text
/health
```

Example:

```json
{
  "status": "ok"
}
```

---

### Users Endpoint

```text
/users
```

Example:

```json
[
  {
    "id": 1,
    "name": "Alice"
  },
  {
    "id": 2,
    "name": "Bob"
  }
]
```

---

# Terraform Outputs

Get generated IPs:

```bash
terraform output -raw web_public_ip

terraform output -raw db_private_ip
```

---

# Security Design

### Web Server

Allowed:

* HTTP (80)
* SSH (22) from your IP

### Database Server

Allowed:

* PostgreSQL (5432)
* Access only from Web Server

---

# Cleanup

Destroy infrastructure:

```bash
cd infra

terraform destroy --auto-approve
```

---

# Project Purpose

This project demonstrates:

* Three-Tier Architecture
* Infrastructure as Code
* Automated Provisioning
* Configuration Management
* Containerized Application Deployment
* Secure AWS Networking

---

# Outcome

After successful deployment:

✔ Public Web Server running Nginx
✔ Dockerized Flask API deployed
✔ PostgreSQL database running privately
✔ Fully automated infrastructure provisioning
✔ Production-style deployment workflow

---
