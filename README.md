cat << 'EOF' > README.md
# 🚀 Enterprise AWS Infrastructure Automation with Terraform & Ansible

![AWS](https://img.shields.io/badge/AWS-Cloud-232F3E?style=flat&logo=amazon-web-services)
![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?style=flat&logo=terraform)
![Ansible](https://img.shields.io/badge/Ansible-Config%20Mgmt-EE0000?style=flat&logo=ansible)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?style=flat&logo=docker)
![Nginx](https://img.shields.io/badge/Nginx-Reverse%20Proxy-009639?style=flat&logo=nginx)
![Checkov](https://img.shields.io/badge/Security-Checkov-red?style=flat)
![License](https://img.shields.io/badge/License-MIT-green?style=flat)

An enterprise-grade, multi-environment infrastructure automation platform. This project provisions multi-tier AWS infrastructure using **Modular Terraform** and configures production-ready application nodes with **Ansible** following CIS security benchmarks, container orchestration, and continuous compliance checks.

---

## 🏗️ Architecture

                              Internet
                                 |
                                 v
             +---------------------------------------+
             |       AWS Internet Gateway (IGW)      |
             +-------------------+-------------------+
                                 |
             +-------------------v-------------------+
             |    Public Subnets (NAT Gateway / ALB)  |
             |      CIDR: 10.0.1.0/24, 10.0.2.0/24   |
             +-------------------+-------------------+
                                 |
   +-----------------------------+-----------------------------+
   |                                                           |
+------v----------------------------------+       +----------------v-------------------------+
| Private App Subnet 1 (AZ-1a)            |       | Private App Subnet 2 (AZ-1b)             |
|  - EC2 App Node 1 (Ubuntu 22.04 LTS)    |       |  - EC2 App Node 2 (Ubuntu 22.04 LTS)     |
|  - SSH & UFW Firewall Hardening         |       |  - SSH & UFW Firewall Hardening          |
|  - Nginx Reverse Proxy (Port 80/443)    |       |  - Nginx Reverse Proxy (Port 80/443)     |
|  - Docker Container Runtime             |       |  - Docker Container Runtime              |
|  - Prometheus Node Exporter (Port 9100) |       |  - Prometheus Node Exporter (Port 9100)  |
+----------------------+------------------+       +-------------------+----------------------+
|                                              |
+----------------------+-----------------------+
|
+----------------v------------------+
| Private Database Subnets (Multi-AZ)|
|   - Amazon RDS PostgreSQL 15      |
|   - Encrypted gp3 Storage (Port 5432)|
+-----------------------------------+


---

## 🔄 Automated Provisioning & Configuration Flow

Developer / CI Trigger
|
v
GitHub Repository
|
v
GitHub Actions CI/CD Pipeline
- Terraform fmt & validate
- Checkov CIS Security Scan
- Ansible Syntax & Linting
|
v
Terraform Provisioning (AWS)
- Multi-AZ VPC & Isolated Subnets
- Security Groups & IAM Roles
- EC2 App Compute & RDS PostgreSQL
|
v
Ansible Configuration Orchestration
- System Hardening (SSH/UFW)
- Docker Engine & Nginx Reverse Proxy
- Prometheus Node Exporter Daemon


---

## 🛠️ Tech Stack

* **Cloud Provider:** AWS (VPC, EC2, RDS, IAM, CloudWatch, Internet Gateway)
* **Infrastructure as Code (IaC):** Terraform (Reusable Modules, Multi-Environment)
* **Configuration Management:** Ansible (Roles, Playbooks, Inventory, Handlers)
* **Containerization & Proxy:** Docker Engine, Nginx Web Server
* **Security & Compliance:** Checkov Static Analysis, CIS Benchmark Hardening, UFW
* **Monitoring & Telemetry:** Prometheus Node Exporter, CloudWatch Alarms
* **CI/CD Automation:** GitHub Actions, Shell Scripting, Makefile

---

## 📂 Repository Structure

```text
aws-terraform-ansible-infrastructure/
├── .github/
│   └── workflows/
│       ├── ci.yml                 # Terraform & Ansible automated linting/validation
│       └── security.yml           # Checkov static security analysis
│
├── ansible/
│   ├── ansible.cfg                # Optimized Ansible configuration
│   ├── requirements.yml           # External galaxy collection dependencies
│   ├── site.yml                   # Master configuration orchestration playbook
│   ├── group_vars/                # Multi-environment variable definitions (dev, staging, prod)
│   ├── inventory/                 # Dynamic and static host inventories
│   └── roles/
│       ├── common/                # System packages, APT cache, dependencies
│       ├── security/              # SSH hardening, UFW firewall enforcement
│       ├── docker/                # Docker engine & container runtime setup
│       ├── nginx/                 # Reverse proxy & custom routing configuration
│       └── monitoring/            # Prometheus Node Exporter service daemon
│
├── terraform/
│   ├── main.tf                    # Root composition calling core modules
│   ├── variables.tf               # Global input variable schema
│   ├── outputs.tf                 # Global outputs (VPC ID, IPs, DB Endpoint)
│   ├── environments/              # Isolated workspace configurations
│   │   ├── dev/                   # Dev environment root module & variables
│   │   ├── staging/               # Staging environment definitions
│   │   └── prod/                  # Production environment (Multi-AZ, high-availability)
│   └── modules/                   # Reusable, encapsulated IaC components
│       ├── vpc/                   # Multi-AZ networking topology
│       ├── compute/               # EC2 compute fleets with EBS encryption
│       ├── database/              # Amazon RDS PostgreSQL tier
│       ├── security/              # Security groups with least-privilege rules
│       └── monitoring/            # CloudWatch metric alarms & alerting
│
├── scripts/
│   ├── provision.sh               # Automated Terraform infrastructure provisioning
│   ├── configure.sh               # Automated Ansible configuration deployment
│   ├── validate.sh                # End-to-end linting & validation script
│   └── destroy.sh                 # Safe teardown orchestrator
│
├── security/
│   ├── checkov/config.yaml        # Security scanner configuration
│   └── policies/                  # Architecture security baselines
│
├── docs/                          # Runbooks and architecture documentation
├── Makefile                       # One-command operations manager
└── README.md                      # Project documentation
⚙️ Makefile Operations
Simplify end-to-end operations using the bundled Makefile:

Bash
# View available commands
make help

# Code Formatting & Validation
make fmt            # Recursively format Terraform files
make validate       # Validate Terraform syntax & Ansible playbooks
make lint           # Run Checkov security analysis

# Execution (Default environment: dev)
make plan AWS_ENV=dev        # Run Terraform Plan
make apply AWS_ENV=dev       # Provision AWS Infrastructure
make configure AWS_ENV=dev   # Run Ansible Configuration Management
make destroy AWS_ENV=dev     # Tear down infrastructure
🚀 Step-by-Step Deployment
1. Prerequisites
AWS CLI configured with appropriate credentials.

Terraform >= 1.5.0

Ansible >= 2.15.0

2. Validate Infrastructure Code
Bash
bash scripts/validate.sh
3. Provision Infrastructure with Terraform
Bash
cd terraform/environments/dev
terraform init
terraform plan
terraform apply -auto-approve
4. Configure Application Servers with Ansible
Bash
cd ../../../ansible
ansible-playbook -i inventory/dev/hosts.yml site.yml
🔐 Security & Compliance
CIS OS Hardening: Root SSH access disabled, password authentication blocked, maximum auth tries capped to 3.

Network Isolation: Compute and Database instances run inside private subnets with no direct public IPs.

Data Protection: EBS volumes and RDS database instances use AWS KMS encryption at rest.

Static Analysis: Automated Checkov scans prevent infrastructure misconfigurations before deployment.

📊 Monitoring & Observability
Prometheus Node Exporter: System-level telemetry (CPU, RAM, Disk I/O, Network) exported on port 9100.

CloudWatch Alarms: Automated alarms triggered on high CPU utilization (>80%) across compute instances.

Nginx Health Endpoints: Dedicated /healthz routing for continuous availability checks.

📚 Key Engineering Takeaways
Designed modular, reusable Terraform modules allowing consistent deployments across dev, staging, and prod.

Decoupled infrastructure lifecycle management (Terraform) from configuration and hardening (Ansible).

Implemented defense-in-depth security with automated Checkov policy enforcement in CI/CD.

Established consistent operational patterns using Makefile abstractions and self-healing bash orchestrators.

📄 License
This project is open source and available under the MIT License.
EOF

git add README.md
git commit -m "docs: enrich README with production architecture diagrams, flowcharts, and runbooks"
git push origin main
git push origin infrastructure-complete
