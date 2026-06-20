# AWS Three-Tier Architecture Using Terraform

## Overview

This project provisions a simple AWS three-tier architecture using Terraform.

The infrastructure includes:

* VPC
* Public and Private Subnets
* Internet Gateway
* NAT Gateway
* Route Tables
* Security Groups
* EC2 Instance (Web Server)
* RDS MySQL Database
* Application Load Balancer (ALB)

The goal of this project is to learn Infrastructure as Code (IaC) concepts using Terraform while building a real-world AWS environment.

---

## Architecture

```text
Internet
    |
    v
Application Load Balancer
    |
    v
EC2 Web Server
    |
    v
RDS MySQL Database
```

---

## AWS Services Used

| Service          | Purpose                                 |
| ---------------- | --------------------------------------- |
| VPC              | Isolated Network                        |
| Subnets          | Network Segmentation                    |
| Internet Gateway | Internet Access                         |
| NAT Gateway      | Outbound Internet for Private Resources |
| Security Groups  | Firewall Rules                          |
| EC2              | Web Application Hosting                 |
| RDS MySQL        | Database                                |
| ALB              | Traffic Distribution                    |

---

## Project Structure

```text
.
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── vpc.tf
├── security-group.tf
├── ec2.tf
├── rds.tf
├── alb.tf
├── outputs.tf
└── README.md
```

---

## Infrastructure Components

### Networking

* Custom VPC
* Two Public Subnets
* Two Private Subnets
* Internet Gateway
* NAT Gateway
* Public Route Table
* Private Route Table

### Security

* Web Server Security Group
* RDS Security Group
* ALB Security Group

### Compute

* Ubuntu EC2 Instance
* Apache Web Server installed using user_data

### Database

* Amazon RDS MySQL
* Private Subnet Deployment
* Security Group Restriction

### Load Balancing

* Application Load Balancer
* Target Group
* Listener
* Health Checks

---

## Prerequisites

* AWS Account
* Terraform Installed
* AWS CLI Configured
* SSH Key Pair

Verify installation:

```bash
terraform version
aws --version
```

---

## Deployment

Initialize Terraform:

```bash
terraform init
```

Validate Configuration:

```bash
terraform validate
```

Review Execution Plan:

```bash
terraform plan
```

Deploy Infrastructure:

```bash
terraform apply
```

Destroy Infrastructure:

```bash
terraform destroy
```

---

## Outputs

After deployment Terraform provides:

* VPC ID
* Public Subnet IDs
* Private Subnet IDs
* EC2 Public IP
* SSH Command
* RDS Endpoint
* ALB DNS Name

Example:

```bash
terraform output
```

---

## SSH Access

```bash
ssh -i ~/.ssh/id_ed25519 ubuntu@<EC2_PUBLIC_IP>
```

## Learning Outcomes

Through this project I learned:

* AWS Networking Fundamentals
* Public vs Private Subnets
* NAT Gateway Usage
* Security Group Design
* EC2 Deployment
* RDS Configuration
* Application Load Balancer Setup
* Infrastructure as Code using Terraform