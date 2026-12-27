# Infrastructure Automation with Terraform, Docker and Ansible

## Project Overview

This project demonstrates Infrastructure as Code (IaC) and configuration
management by deploying an Nginx web server using Terraform, Docker and Ansible.

The deployment runs locally on Ubuntu and does not require cloud infrastructure.

## Architecture

- Terraform: Provisions Docker network, image and container.
- Docker: Runs the Nginx web server.
- Ansible: Deploys and manages custom website content on the Ubuntu host.
- Docker bind mount: Makes website content available inside the Nginx container.
- curl: Validates HTTP connectivity and application response.

## Technology Stack

- Ubuntu 24.04 LTS
- Terraform
- Docker Engine
- Ansible
- Nginx
- Git

## Project Structure

    .
    ├── ansible/
    │   ├── inventory.ini
    │   └── site.yml
    ├── nginx/
    │   └── index.html
    ├── terraform/
    │   ├── main.tf
    │   └── .terraform.lock.hcl
    ├── .gitignore
    └── README.md

## Prerequisites

- Ubuntu Linux
- Terraform
- Docker Engine
- Ansible
- Git

## Deployment Instructions

### 1. Clone the repository

    git clone https://github.com/pavithra-pvb/Hands-On.git
    cd terraform-docker-ansible

### 2. Initialize Terraform

    terraform -chdir=terraform init

### 3. Validate Terraform configuration

    terraform -chdir=terraform fmt
    terraform -chdir=terraform validate

### 4. Review infrastructure changes

    terraform -chdir=terraform plan

### 5. Provision Docker resources

    terraform -chdir=terraform apply

### 6. Configure website content using Ansible

    ansible-playbook -i ansible/inventory.ini ansible/site.yml

### 7. Verify deployment

    docker ps
    curl -I http://localhost:8080
    curl http://localhost:8080

## Expected Result

HTTP response:

    HTTP/1.1 200 OK

The Nginx server displays the custom DevOps Automation Demo webpage.

## Key Learning Outcomes

- Infrastructure provisioning using Terraform.
- Docker container and network management.
- Configuration management using Ansible.
- Ansible playbook execution and idempotency.
- Docker bind mounts.
- Infrastructure validation and HTTP testing.

## Cleanup

To remove Terraform-managed Docker resources:

    terraform -chdir=terraform destroy

Review the destruction plan and confirm when prompted.

## Author

DevOps Infrastructure Automation Portfolio Project
