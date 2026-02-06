# Task 4 – Deploy Strapi on AWS with Terraform

## Objective
Provision AWS infrastructure using **Terraform** to run **Strapi** on a private EC2 instance, exposed via a **public ALB**.  

---

## Architecture
- **VPC** with custom CIDR  
- **2 public subnets** (ALB)  
- **1 private subnet** (EC2 + Strapi via Docker)  
- **Internet Gateway** + **NAT Gateway**  
- **Security Groups** for controlled access  

**Flow:** User → ALB → EC2 (Private) → Docker → Strapi  

---

## Repo Structure
Terraform_files/ ├── provider.tf ├── variables.tf ├── main.tf ├── outputs.tf ├── environments/dev.tfvars └── modules/ ├── vpc/ ├── ec2/ └── alb/


---

## Usage
```bash
terraform init
terraform validate
terraform plan --var-file=environments/dev.tfvars
terraform apply --var-file=environments/dev.tfvars