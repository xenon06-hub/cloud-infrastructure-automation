# ☁️ AWS Cloud Infrastructure Automation — Terraform

This project provisions a secure, production-style AWS infrastructure using Terraform.

## 🚀 Architecture

- Custom VPC
- Public & Private Subnets (Multi-AZ)
- EC2 Application Server (public)
- RDS MySQL (private)
- IAM Role (least privilege)
- Automated DB Snapshots (Lambda + CloudWatch)

## 🛠 Tools Used

- Terraform
- AWS (VPC, EC2, RDS, IAM, Lambda, CloudWatch)
- Git / GitHub

## ▶️ How to Deploy

```bash
terraform init
terraform plan
terraform apply
