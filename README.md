- [**README**](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#)
- [svgCode of conduct](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#)
- [svgContributing](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#)
- [svgMIT license](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#)
- [svgSecurity](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#)

# 🚀 Enterprise AWS Infrastructure Automation with Terraform & Ansible

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-enterprise-aws-infrastructure-automation-with-terraform--ansible)

AWS Terraform Ansible GitHub Actions Security Monitoring

A production-style enterprise AWS infrastructure automation project using modern DevOps and Infrastructure as Code practices including:

- Infrastructure as Code with Terraform
- Configuration management with Ansible
- Multi-environment infrastructure provisioning
- AWS networking and compute automation
- IAM and security configuration
- Amazon RDS database infrastructure
- CloudWatch monitoring and logging
- Automated security validation
- CI/CD automation with GitHub Actions

# 🏗️ Architecture

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#%EF%B8%8F-architecture)

                     Developers
                          |
                          |
                   GitHub Repository
                          |
             -------------------------
             |                       |
      GitHub Actions             Manual CLI
             |                       |
             -----------+-------------
                        |
                Terraform Automation
                        |
          -----------------------------
          |            |              |
         VPC          IAM             EC2
          |                           |
   ----------------              Application
   |              |

Public Subnets Private Subnets
|
Amazon RDS
|
CloudWatch
Monitoring

                        |
                   Ansible
                        |
          -----------------------------
          |             |             |
        Common        Docker         Nginx
        Role          Role           Role
                        |
                   Monitoring
                      Role

**svg**

Terraform provisions the AWS infrastructure while Ansible performs configuration management and server provisioning.

The infrastructure follows an enterprise-oriented architecture with separate environments for:

Development → Dev Infrastructure

Staging → Staging Infrastructure

Production → Production Infrastructure

Terraform manages the cloud resources and Ansible configures the provisioned servers.

# 🔄 Infrastructure Automation Pipeline

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-infrastructure-automation-pipeline)


Developer Push
|
|
GitHub Repository
|
|
GitHub Actions
|
|
Security Validation
|
|
Terraform Init
|
|
Terraform Validate
|
|
Terraform Plan
|
|
Terraform Apply
|
|
AWS Infrastructure
|
|
Ansible Configuration
|
|
Server Provisioning
|
|
Monitoring & Security


**svg**

The automation pipeline validates infrastructure configuration before provisioning AWS resources.

The workflow separates infrastructure provisioning from server configuration:

Terraform → AWS Infrastructure Provisioning

Ansible → Server Configuration Management

GitHub Actions → CI/CD Automation

Security Workflows → Security Validation

# 🛠️ Tech Stack

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#%EF%B8%8F-tech-stack)

## Cloud Platform

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#cloud-platform)

Amazon Web Services (AWS)

Amazon VPC

Amazon EC2

Amazon RDS

AWS IAM

Amazon CloudWatch

## Infrastructure as Code

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#infrastructure-as-code)

Terraform

Terraform Modules

Terraform Environments

Terraform Provider

## Configuration Management

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#configuration-management)

Ansible

Ansible Roles

Ansible Inventory

Ansible Playbooks

Ansible Group Variables

## Automation & CI/CD

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#automation--cicd)

GitHub Actions

Shell Automation

Makefile

Infrastructure Validation

Automated Provisioning

## Monitoring & Security

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#monitoring--security)

Amazon CloudWatch

Infrastructure Logging

Security Automation

Terraform Validation

Security Workflows

Configuration Hardening

# 📂 Repository Structure

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-repository-structure)


aws-terraform-ansible-infrastructure/

├── .github/
│ └── workflows/
│ ├── ansible.yml
│ ├── security.yml
│ └── terraform.yml
│
├── ansible/
│ ├── inventory/
│ │ ├── dev/
│ │ ├── staging/
│ │ └── prod/
│ │
│ ├── group_vars/
│ │ ├── dev.yml
│ │ ├── staging.yml
│ │ └── prod.yml
│ │
│ ├── playbooks/
│ ├── roles/
│ │ ├── common/
│ │ ├── docker/
│ │ ├── monitoring/
│ │ └── nginx/
│ │
│ ├── ansible.cfg
│ ├── requirements.yml
│ └── site.yml
│
├── terraform/
│ ├── environments/
│ │ ├── dev/
│ │ ├── staging/
│ │ └── prod/
│ │
│ ├── modules/
│ │ ├── ec2/
│ │ ├── iam/
│ │ ├── monitoring/
│ │ ├── rds/
│ │ └── vpc/
│ │
│ ├── backend.tf
│ ├── main.tf
│ ├── outputs.tf
│ ├── providers.tf
│ └── variables.tf
│
├── security/
│
├── scripts/
│ ├── configure.sh
│ ├── destroy.sh
│ ├── provision.sh
│ └── validate.sh
│
├── tests/
│
├── build-infrastructure.sh
├── Makefile
├── README.md
├── SECURITY.md
└── LICENSE


**svg**

# 💻 Running the Infrastructure

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-running-the-infrastructure)

Clone repository:


git clone https://github.com/MahendarSura/aws-terraform-ansible-infrastructure.git

cd aws-terraform-ansible-infrastructure


**svg**

Initialize Terraform:


cd terraform

terraform init


**svg**

Validate Terraform configuration:


terraform validate


**svg**

Format Terraform configuration:


terraform fmt -recursive


**svg**

Review infrastructure changes:


terraform plan


**svg**

Deploy infrastructure:


terraform apply


# 🌎 Multi-Environment Infrastructure

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-multi-environment-infrastructure)

The project supports separate Terraform configurations for:

## Development


cd terraform/environments/dev

terraform init
terraform validate
terraform plan
terraform apply


## Staging


cd terraform/environments/staging

terraform init
terraform validate
terraform plan
terraform apply


## Production


cd terraform/environments/prod

terraform init
terraform validate
terraform plan
terraform apply


Each environment maintains its own configuration while reusing the same Terraform modules.

This provides:

✅ Environment isolation

✅ Reusable infrastructure modules

✅ Consistent infrastructure

✅ Easier environment management

# ⚙️ Terraform Modules

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#%EF%B8%8F-terraform-modules)

The Terraform infrastructure is organized into reusable modules.

## VPC

Creates the AWS networking infrastructure including:

- VPC
- Public subnets
- Private subnets
- Availability zones
- Route configuration
- Network security

## EC2

Manages application compute infrastructure including:

- EC2 instances
- Private subnet placement
- IAM role integration
- Security groups

## IAM

Manages AWS identity and access configuration including:

- IAM roles
- EC2 permissions
- Instance profiles

## RDS

Manages database infrastructure including:

- Amazon RDS
- Database subnet configuration
- Security groups
- Database connectivity

## Monitoring

Manages infrastructure observability including:

- CloudWatch log groups
- Infrastructure logs
- Application logs
- Security logs

# 🔧 Ansible Configuration Management

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-ansible-configuration-management)

Ansible is used after infrastructure provisioning to configure and manage servers.

Ansible roles include:

Common Role → Base server configuration

Docker Role → Docker installation and configuration

Nginx Role → Nginx installation and configuration

Monitoring Role → Monitoring configuration

The project maintains separate inventories for:


dev
staging
prod


This allows environment-specific server configuration while keeping reusable Ansible roles.

# 🔐 Security Implementation

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-security-implementation)

Implemented security practices:

✅ IAM-based AWS access control

✅ Private subnet deployment for sensitive resources

✅ Environment separation

✅ Infrastructure validation

✅ Automated security workflow

✅ Server configuration hardening

✅ Security-focused Ansible configuration

✅ Terraform security validation

✅ CloudWatch security logging

The infrastructure is designed following enterprise cloud security practices and AWS security principles.

# 📊 Monitoring & Observability

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-monitoring--observability)

Monitoring is implemented using Amazon CloudWatch and infrastructure logging.

The project maintains dedicated log groups for:

Infrastructure Logs

Application Logs

Security Logs

Provides:

Infrastructure visibility

Application monitoring

Security event visibility

Centralized logging

Operational troubleshooting

# 🧪 Testing & Validation

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-testing--validation)

Terraform validation:


terraform fmt -recursive

terraform validate


**svg**

Ansible validation:


ansible-playbook --syntax-check ansible/site.yml


**svg**

Repository validation:


./scripts/validate.sh


**svg**

The project uses automated validation to identify configuration and infrastructure issues before deployment.

# 🤖 Automation Scripts

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-automation-scripts)

The repository includes reusable automation scripts.

Infrastructure Provisioning:


./scripts/provision.sh


Configuration:


./scripts/configure.sh


Validation:


./scripts/validate.sh


Infrastructure Destruction:


./scripts/destroy.sh


These scripts simplify common infrastructure lifecycle operations.

# 🔄 Infrastructure Lifecycle

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-infrastructure-lifecycle)


Terraform
|
v
AWS Infrastructure
|
v
EC2 Instances
|
v
Ansible Configuration
|
v
Application Configuration
|
v
Monitoring & Security


The complete lifecycle is automated through Infrastructure as Code and configuration management.

# 📚 What I Learned

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-what-i-learned)

Building this project helped me understand real-world enterprise DevOps implementation:

- Designing AWS infrastructure using Terraform
- Creating reusable Terraform modules
- Managing multiple environments
- Automating EC2 and RDS infrastructure
- Implementing IAM-based access control
- Configuring servers using Ansible
- Building reusable Ansible roles
- Automating infrastructure validation
- Implementing monitoring and logging
- Integrating Terraform and Ansible with CI/CD
- Applying cloud security best practices

The biggest learning was separating infrastructure provisioning from configuration management.

Terraform manages the cloud infrastructure while Ansible manages server configuration, creating a clean and reusable enterprise automation workflow.

# 🤝 Contributions

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-contributions)

Feel free to fork this repository, raise issues, submit pull requests, and suggest improvements.

Contributions that improve infrastructure automation, security, monitoring, testing, and documentation are welcome.

# 📄 License

[svg](https://github.com/MahendarSura/aws-terraform-ansible-infrastructure#-license)

MIT License

⭐ If you find this project useful, consider giving it a star.
