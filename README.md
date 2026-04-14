# AWS Multi-Tier Architecture with Terraform

This project demonstrates the design and deployment of a scalable, highly available AWS infrastructure using Terraform.

The architecture evolved from a basic single-tier deployment into a production-style multi-tier system following system design principles.

---

# Project Overview

This project simulates a real-world startup environment where a web application infrastructure must be redesigned to improve scalability, availability, and security.

All infrastructure was provisioned using Terraform with modular architecture design.

---

# Architecture Features

The final infrastructure includes:

• Amazon VPC with public and private subnets
• Multi-AZ deployment
• Application Load Balancer (ALB)
• EC2 Auto Scaling Group
• Amazon RDS (MySQL)
• Amazon S3 for static content
• Amazon CloudFront for content delivery
• Security group chaining (ALB → EC2 → RDS)
• Terraform modular architecture
• Separate dev and prod environments

---

# Auto Scaling Configuration

The Auto Scaling Group was configured with:

* Minimum capacity: 2 instances
* Desired capacity: 2 instances
* Maximum capacity: 4 instances

This ensures baseline redundancy while supporting traffic growth.

---

# Security Design

Security was implemented using layered access control:

• ALB accepts public HTTP/HTTPS traffic
• EC2 instances accept traffic only from ALB
• RDS accepts traffic only from EC2
• Database deployed in private subnets

This architecture reduces exposure and enforces least privilege networking.

---

# Terraform Structure

The infrastructure is organized using reusable modules.

Example structure:

```
terraform/
│
├── modules/
│   ├── vpc/
│   ├── alb/
│   ├── ec2/
│   ├── rds/
│   ├── s3/
│   ├── cloudfront/
│   └── security_groups/
│
├── environments/
│   ├── dev/
│   └── prod/
│
└── main.tf
```

---

# Deployment Steps

Initialize Terraform:

```
terraform init
```

Preview changes:

```
terraform plan
```

Apply infrastructure:

```
terraform apply
```

Destroy infrastructure:

```
terraform destroy
```

---

# Architecture Evolution

This project includes two versions of the architecture:

**Initial Design**

* Single-AZ deployment
* Limited scalability
* Basic networking

**Improved Design**

* Multi-AZ deployment
* Auto Scaling
* Load balancing
* Modular Terraform
* Private subnet isolation

---

# Future Improvements

Potential enhancements:

• NAT Gateway implementation
• AWS WAF integration
• AWS Systems Manager (SSM) access
• CI/CD pipeline automation

---

# Learning Objectives

This project strengthened skills in:

• AWS architecture design
• Terraform Infrastructure as Code
• System design thinking
• Cloud security best practices
• High availability patterns

---

# Author

**Artem Saitov**

Cloud & DevOps Engineer (Learning Project)

Medium Article: *(Link will be added after publishing)*

---

# License

This project is for educational purposes.

