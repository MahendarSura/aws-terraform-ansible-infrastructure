cd /workspaces/aws-terraform-ansible-infrastructure && \
cat << 'EOF' > README.md
# 🚀 Enterprise AWS Infrastructure Automation with Terraform & Ansible

[![AWS](https://img.shields.io/badge/AWS-Cloud-232F3E?style=flat&logo=amazon-web-services)](https://aws.amazon.com/)
[![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?style=flat&logo=terraform)](https://www.terraform.io/)
[![Ansible](https://img.shields.io/badge/Ansible-Automation-EE0000?style=flat&logo=ansible)](https://www.ansible.com/)
[![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?style=flat&logo=docker)](https://www.docker.com/)
[![Security](https://img.shields.io/badge/Security-Checkov-red?style=flat)
[![License](https://img.shields.io/badge/License-MIT-green?style=flat)](LICENSE)

An enterprise-style AWS infrastructure automation platform using **Terraform** for infrastructure provisioning and **Ansible** for server configuration, application-node automation, security hardening, and monitoring.

The platform supports separate **development, staging, and production environments** using reusable Terraform modules and structured Ansible roles.

---

## 🏗️ Architecture

```text
                         Internet
                            |
                            v
                 +----------------------+
                 |       AWS VPC        |
                 |    Multi-AZ Network  |
                 +----------+-----------+
                            |
              +-------------+-------------+
              |                           |
              v                           v
       Public / Network Tier       Private Application Tier
              |                           |
        AWS Networking             EC2 Application Nodes
                                          |
                         +----------------+----------------+
                         |                |                |
                       Nginx            Docker        Monitoring
                         |                |          Node Exporter
                         +----------------+----------------+
                                          |
                                          v
                              Private Database Tier
                                          |
                                    Amazon RDS

Terraform provisions the AWS infrastructure, while Ansible configures and manages the application nodes after infrastructure provisioning.

🔄 Infrastructure Automation Flow
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions
    |
    +-- Terraform Validation
    +-- Ansible Validation
    +-- Security Checks
    |
    v
Terraform
    |
    +-- VPC & Networking
    +-- Security Groups
    +-- EC2 Compute
    +-- Database Infrastructure
    +-- Monitoring
    |
    v
AWS Infrastructure
    |
    v
Ansible Configuration
    |
    +-- Common Configuration
    +-- Docker Engine
    +-- Nginx Reverse Proxy
    +-- Monitoring Agent
    |
    v
Configured AWS Infrastructure
🛠️ Technology Stack
Cloud: AWS VPC, EC2, RDS, IAM, CloudWatch, Internet Gateway
Infrastructure as Code: Terraform
Configuration Management: Ansible
Application Infrastructure: Docker, Nginx, Ubuntu Linux
Security: Checkov, Security Groups, SSH Hardening, UFW
Monitoring: Prometheus Node Exporter, CloudWatch
CI/CD & Automation: GitHub Actions, Bash, Makefile
📂 Repository Structure
aws-terraform-ansible-infrastructure/
├── .github/
│   └── workflows/
│
├── ansible/
│   ├── ansible.cfg
│   ├── requirements.yml
│   ├── site.yml
│   ├── group_vars/
│   │   ├── dev.yml
│   │   ├── staging.yml
│   │   └── prod.yml
│   ├── inventory/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   └── roles/
│       ├── common/
│       ├── docker/
│       ├── nginx/
│       └── monitoring/
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── environments/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   └── modules/
│       ├── vpc/
│       ├── ec2/
│       └── monitoring/
│
├── scripts/
│   ├── provision.sh
│   ├── configure.sh
│   ├── validate.sh
│   └── destroy.sh
│
├── security/
├── Makefile
├── build-infrastructure.sh
├── SECURITY.md
└── README.md
🌎 Environment Strategy

The infrastructure is organized into three environments:

Environment	Purpose
dev	Development and infrastructure testing
staging	Pre-production validation
prod	Production infrastructure

Each environment has its own Terraform configuration and Ansible inventory to provide environment isolation and reduce configuration conflicts.

⚙️ Makefile Operations
# View available operations
make help

# Terraform formatting and validation
make fmt
make validate

# Security analysis
make lint

# Infrastructure lifecycle
make plan AWS_ENV=dev
make apply AWS_ENV=dev

# Ansible configuration
make configure AWS_ENV=dev

# Infrastructure teardown
make destroy AWS_ENV=dev
🚀 Deployment Workflow
1. Validate the Project
bash scripts/validate.sh
2. Provision AWS Infrastructure
cd terraform/environments/dev

terraform init
terraform plan
terraform apply
3. Configure Application Nodes
cd ../../../ansible

ansible-playbook -i inventory/dev/hosts.yml site.yml
🔐 Security

The project incorporates infrastructure and host-level security practices including:

Security group based network controls
SSH hardening
UFW firewall configuration
Infrastructure security scanning with Checkov
Environment separation
Encrypted AWS resources where configured
Least-privilege access principles
📊 Monitoring & Observability
Prometheus Node Exporter for host-level system metrics
CloudWatch for AWS infrastructure monitoring
Nginx health and service monitoring
Environment-specific monitoring configuration
🧪 Validation

Infrastructure and configuration changes can be validated before deployment using the project validation scripts and CI/CD workflows.

bash scripts/validate.sh

Terraform formatting and validation:

terraform fmt -recursive
terraform validate

Ansible syntax validation:

ansible-playbook --syntax-check \
  -i ansible/inventory/dev/hosts.yml \
  ansible/site.yml
📚 Key Engineering Practices
Modular Terraform infrastructure design
Environment-based infrastructure management
Separation of infrastructure provisioning and configuration management
Idempotent Ansible configuration
Automated infrastructure validation
Security scanning through CI/CD
Reusable shell automation
Consistent DevOps workflows across environments
📄 License

This project is licensed under the MIT License.

EOF

git add README.md
git commit -m "docs: finalize production README"
git push origin main
