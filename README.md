# EC2 + NGINX Reverse Proxy

## What This Builds
A production-style web server on AWS using Terraform — NGINX reverse proxy in front of a Node.js app on EC2.

## Architecture
```
Internet → EC2 (t2.micro) → NGINX (port 80) → Node App (port 3000, localhost only)
```

## Infrastructure (Terraform)
- VPC with public subnet, internet gateway, route table
- Security group: SSH locked to single IP, HTTP/HTTPS open
- EC2 Ubuntu 22.04, key pair authentication
- All resources tagged and named

## Stack
- AWS EC2 (t2.micro, free tier)
- NGINX 1.18 (reverse proxy)
- Node.js (app server, systemd managed)
- Terraform (IaC)

## Security
- SSH access restricted to provisioner IP only (/32)
- App bound to 127.0.0.1 — not directly internet-accessible
- No hardcoded credentials

## Deploy
```bash
terraform init
terraform plan
terraform apply
```