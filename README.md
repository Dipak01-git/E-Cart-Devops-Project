# E-Cart DevOps Project

Terraform provisions an AWS environment with a Docker-ready EC2 host. A GitHub Actions workflow checks Terraform formatting and configuration on pushes and pull requests to main.

## What is included

- VPC, internet gateway, public subnet, route table, and association
- Security group for HTTP (80) and HTTPS (443)
- Amazon Linux 2023 EC2 instance with Docker and Git installed at launch
- EC2 IAM role and instance profile for AWS Systems Manager Session Manager
- Encrypted 10 GB gp3 root volume and IMDSv2 metadata tokens
- GitHub Actions Terraform CI workflow at .github/workflows/terraform-ci.yml

The repository contains infrastructure code. The original E-Cart application source is not included. The Docker storefront currently running on EC2 is a demo workload created for deployment verification.

## Repository layout

text
.
├── .github/
│   └── workflows/
│       └── terraform-ci.yml
├── ec2.tf
├── iam.tf
├── provider.tf
├── security-group.tf
├── subnet.tf
├── variable.tf
├── vpc.tf
├── readme.md
└── .gitignore


Terraform files stay at the repository root so the CI workflow can validate them without extra working-directory configuration.

## Prerequisites

- Terraform CLI
- AWS credentials configured locally with permission to manage the resources in this project
- AWS region us-east-1 (the configured default)

Do not commit AWS credentials, *.tfvars, .terraform/, or Terraform state files.

## Run Terraform locally

From the repository root:

bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan


Review the plan before applying. To create or update the infrastructure:

bash
terraform apply


Terraform CI runs formatting, initialization, and validation automatically. It does not run terraform apply or automatically deploy changes to AWS.

## Connect to the EC2 instance

In the AWS Console, open *Systems Manager → Session Manager*, select the EC2 instance, and start a session. Verify Docker:

bash
docker --version
sudo systemctl is-active docker
sudo docker run --rm hello-world


The Docker demo is served over HTTP on port 80. Find the instance's current public IPv4 address in the EC2 Console and open http://<public-ip> in a browser. The public IP can change if the instance is stopped and started.

## Clean up

When the environment is no longer needed, review the resources first, then run:

bash
terraform plan -destroy
terraform destroy


This removes the Terraform-managed AWS infrastructure, including the EC2 instance.
