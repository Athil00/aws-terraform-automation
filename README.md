# AWS Infrastructure Automation Using Terraform & GitHub Actions

## Project Overview

This project automates AWS infrastructure provisioning using Terraform and implements CI/CD using GitHub Actions.

## Technologies Used

- AWS
- Terraform
- GitHub Actions
- GitHub OIDC
- Amazon S3
- Amazon EC2
- Nginx

## AWS Infrastructure

The project provisions the following resources:

- VPC with two public subnets
- Internet Gateway and Route Table
- Security Group
- EC2 instance
- Elastic IP
- S3 bucket with versioning and encryption
- IAM Role and Instance Profile

## Terraform Features

- Reusable Networking and Compute modules
- Variable-based configuration
- Remote state stored in Amazon S3
- State locking using S3 lockfile
- EC2 User Data to install and configure Nginx
- Custom web page deployed automatically

## CI/CD Pipeline

GitHub → GitHub Actions → Terraform Format and Validate → Terraform Plan → Plan Artifact → Manual Production Approval → Terraform Apply → Infrastructure Validation

AWS authentication uses GitHub OIDC without storing long-lived AWS access keys in GitHub.

## Deployment Verification

- Terraform deployment completed successfully.
- EC2 instance state verified as running.
- Application URL validation completed successfully.
- Custom Nginx landing page accessible through Elastic IP.
- S3 bucket security configuration verified.

## Application URL

http://15.207.60.204

## Conclusion

Successfully automated AWS infrastructure provisioning using Terraform and implemented a GitHub Actions CI/CD pipeline with remote state management, OIDC authentication, and manual production approval.