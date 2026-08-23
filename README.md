# 🚀 **Enterprise AWS Infrastructure Automation with Terraform & Ansible**

[![AWS](https://img.shields.io/badge/AWS-Cloud-232F3E?style=for-the-badge&logo=amazon-web-services&logoColor=white)](https://aws.amazon.com/)
[![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Ansible](https://img.shields.io/badge/Ansible-Automation-EE0000?style=for-the-badge&logo=ansible&logoColor=white)](https://www.ansible.com/)
[![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com/)
[![Security](https://img.shields.io/badge/Security-Checkov-red?style=for-the-badge)](https://www.checkov.io/)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)

---

## 📌 **Project Overview**

An enterprise-style **AWS infrastructure automation platform** using **Terraform** for infrastructure provisioning and **Ansible** for server configuration, application-node automation, security hardening, and monitoring.

The platform supports separate **Development, Staging, and Production environments** using reusable Terraform modules and structured Ansible roles.

The project follows modern **Infrastructure as Code (IaC)** and **Configuration Management** practices to provide consistent, repeatable, secure, and automated AWS infrastructure deployments.

---

## 🏗️ **Architecture**

```text
                              INTERNET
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
          +---------------------+       +----------------------+
          | Public / Network    |       | Private Application  |
          | Tier                |       | Tier                 |
          |                     |       |                      |
          | AWS Networking      |       | EC2 Application      |
          | Internet Gateway    |       | Nodes                |
          +---------------------+       +----------+-----------+
                                                  |
                              +-------------------+-------------------+
                              |                   |                   |
                              v                   v                   v
                         +---------+         +---------+        +-------------+
                         | Nginx   |         | Docker  |        | Monitoring  |
                         | Reverse |         | Engine  |        | Node        |
                         | Proxy   |         |         |        | Exporter    |
                         +---------+         +---------+        +-------------+
                              |                   |                   |
                              +-------------------+-------------------+
                                                  |
                                                  v
                                      +----------------------+
                                      | Private Database     |
                                      | Tier                 |
                                      |                      |
                                      | Amazon RDS            |
                                      +----------------------+

                    Terraform provisions AWS infrastructure

                                      |
                                      v

                    Ansible configures application nodes
                    after infrastructure provisioning
```

### 🧩 **Architecture Components**

| **Layer** | **Components** |
|---|---|
| ☁️ Cloud | AWS |
| 🌐 Networking | VPC, Subnets, Multi-AZ Networking |
| ⚖️ Traffic | AWS Load Balancer / Network Routing |
| 💻 Compute | Amazon EC2 |
| 🗄️ Database | Amazon RDS |
| 🐳 Containers | Docker |
| 🌐 Reverse Proxy | Nginx |
| 🏗️ Infrastructure | Terraform |
| ⚙️ Configuration | Ansible |
| 🔐 Security | IAM, Security Groups, SSH Hardening, UFW |
| 📊 Monitoring | Prometheus Node Exporter, CloudWatch |
| 🚀 CI/CD | GitHub Actions |

---

## 🔄 **Infrastructure Automation Flow**

```text
                              DEVELOPER
                                  |
                                  v
                         +------------------+
                         | GitHub Repository|
                         +--------+---------+
                                  |
                                  v
                         +------------------+
                         | GitHub Actions   |
                         +--------+---------+
                                  |
                  +---------------+---------------+
                  |               |               |
                  v               v               v
          Terraform          Ansible          Security
          Validation         Validation         Checks
                  |               |               |
                  +---------------+---------------+
                                  |
                                  v
                         +------------------+
                         |    Terraform     |
                         +--------+---------+
                                  |
          +-----------------------+-----------------------+
          |           |           |           |           |
          v           v           v           v           v
        VPC       Security      EC2         RDS      Monitoring
                  Groups       Compute    Database
          |           |           |           |           |
          +-----------+-----------+-----------+-----------+
                                  |
                                  v
                         AWS Infrastructure
                                  |
                                  v
                         +------------------+
                         |     Ansible      |
                         |   Configuration  |
                         +--------+---------+
                                  |
              +-------------------+-------------------+
              |                   |                   |
              v                   v                   v
        Common Config        Docker Engine       Nginx
              |                   |                   |
              +-------------------+-------------------+
                                  |
                                  v
                         Monitoring Agent
                                  |
                                  v
                    +----------------------------+
                    | Configured AWS             |
                    | Infrastructure             |
                    +----------------------------+
```

---

## 🛠️ **Technology Stack**

| **Category** | **Tools / Services** |
|---|---|
| ☁️ **Cloud Platform** | AWS VPC, EC2, RDS, IAM, CloudWatch, Internet Gateway |
| 🏗️ **Infrastructure as Code** | Terraform |
| ⚙️ **Configuration Management** | Ansible |
| 🐳 **Application Infrastructure** | Docker, Nginx, Ubuntu Linux |
| 🔐 **Security** | Checkov, Security Groups, SSH Hardening, UFW |
| 📊 **Monitoring** | Prometheus Node Exporter, CloudWatch |
| 🚀 **CI/CD & Automation** | GitHub Actions, Bash, Makefile |
| 🌎 **Environment Management** | Development, Staging, Production |

---

## ☁️ **AWS Infrastructure**

The AWS infrastructure is provisioned and managed using **Terraform**.

### 🏗️ **Infrastructure Components**

- 🌐 Amazon VPC
- 🔀 Multi-AZ networking
- 🌍 Public and private subnets
- 🛡️ Security Groups
- 💻 Amazon EC2
- 🗄️ Amazon RDS
- 🔑 IAM configuration
- 🌉 Internet Gateway
- 📊 CloudWatch monitoring
- 🔐 Infrastructure security controls
- ⚙️ Environment-specific infrastructure

Terraform configurations are organized into reusable modules and environment-specific configurations to improve:

- ♻️ Reusability
- 🧩 Maintainability
- 🔐 Security
- 📈 Scalability
- 🚀 Deployment consistency

---

## 🏗️ **Terraform Infrastructure as Code**

Terraform is used to define AWS infrastructure declaratively.

### 📁 **Terraform Structure**

```text
terraform/
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
├── modules/
└── environments/
```

### 🔧 **Terraform Workflow**

```text
Terraform Configuration
        |
        v
terraform init
        |
        v
terraform validate
        |
        v
terraform plan
        |
        v
terraform apply
        |
        v
AWS Infrastructure
```

Terraform enables infrastructure changes to be version-controlled and reviewed through Git-based workflows.

---

## 🐳 **Docker & Containerization**

Docker is used to package application components into **portable, consistent, and deployable containers**.

### 📦 **Containerization Includes**

- 🐳 Docker build configurations
- 📦 Containerized application components
- 💻 Application source code
- ⚙️ Environment-specific configuration
- 🚀 CI/CD container image workflows
- 🔄 Automated container workflows

### 🔄 **Container Workflow**

```text
Application Source
       |
       v
Dockerfile
       |
       v
Docker Build
       |
       v
Container Image
       |
       v
Container Registry
       |
       v
Application Infrastructure
```

Containerization provides consistent application environments across development, staging, and production workflows.

---

## ⚙️ **Ansible Configuration Management**

Ansible is used after Terraform infrastructure provisioning to configure and manage application nodes.

### 🔧 **Ansible Automation Includes**

- ⚙️ Common server configuration
- 🐳 Docker Engine installation
- 🌐 Nginx Reverse Proxy configuration
- 📊 Monitoring agent installation
- 🔐 Security hardening
- 🔥 UFW firewall configuration
- 🔑 SSH configuration
- 🌎 Environment-specific configuration

Ansible roles are designed to be **reusable and idempotent**, allowing infrastructure configuration to be safely repeated.

---

## 🌐 **Nginx Reverse Proxy**

Nginx is used as a reverse proxy layer for application traffic.

```text
                     Internet
                         |
                         v
                  +-------------+
                  |    Nginx    |
                  | Reverse     |
                  | Proxy       |
                  +------+------+
                         |
                         v
                  +-------------+
                  | Application |
                  |    Nodes    |
                  +-------------+
```

Nginx provides:

- 🌐 Reverse proxy functionality
- 🔀 Application traffic routing
- ❤️ Health and service monitoring
- 🔐 Secure traffic handling
- ⚙️ Application-node integration

---

## 🗄️ **Amazon RDS**

Amazon RDS provides the managed database layer inside the private database tier.

```text
                  Private Application Tier
                             |
                             v
                     Application Nodes
                             |
                             v
                       Amazon RDS
                             |
                             v
                      Database Layer
```

The database infrastructure is provisioned through Terraform and is isolated from the public network layer.

---

## 📂 **Repository Structure**

```text
aws-terraform-ansible-infrastructure/
│
├── .github/
│   └── workflows/
│       └── CI/CD automation workflows
│
├── ansible/
│   ├── ansible.cfg
│   ├── requirements.yml
│   ├── site.yml
│   │
│   ├── group_vars/
│   │   ├── dev.yml
│   │   ├── staging.yml
│   │   └── prod.yml
│   │
│   ├── inventory/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   │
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
│   │
│   ├── environments/
│   │   ├── dev/
│   │   ├── staging/
│   │   └── prod/
│   │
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
│
├── Makefile
├── build-infrastructure.sh
├── SECURITY.md
└── README.md
```

---

## 🌎 **Environment Strategy**

The infrastructure is organized into three environments:

| **Environment** | **Purpose** |
|---|---|
| 🟢 **dev** | Development and infrastructure testing |
| 🟡 **staging** | Pre-production validation |
| 🔴 **prod** | Production infrastructure |

### 🔄 **Environment Flow**

```text
                     DEVELOPMENT
                           |
                           v
                       STAGING
                           |
                           v
                       PRODUCTION
```

Each environment has its own:

- 🏗️ Terraform configuration
- ⚙️ Ansible inventory
- 🔧 Environment-specific variables
- ☁️ Infrastructure configuration
- 🖥️ Application-node configuration

Environment isolation helps reduce configuration conflicts and deployment risk.

---

## ⚙️ **Makefile Operations**

The project provides a Makefile to simplify common infrastructure and automation operations.

### 📋 **View Available Operations**

```bash
make help
```

### 🧹 **Terraform Formatting & Validation**

```bash
make fmt
make validate
```

### 🔍 **Security Analysis**

```bash
make lint
```

### 🚀 **Infrastructure Lifecycle**

```bash
make plan AWS_ENV=dev
make apply AWS_ENV=dev
```

### ⚙️ **Ansible Configuration**

```bash
make configure AWS_ENV=dev
```

### 🗑️ **Infrastructure Teardown**

```bash
make destroy AWS_ENV=dev
```

---

## 🚀 **Deployment Workflow**

### 1️⃣ **Validate the Project**

```bash
bash scripts/validate.sh
```

The validation process checks infrastructure and configuration before deployment.

### 2️⃣ **Provision AWS Infrastructure**

Navigate to the required Terraform environment:

```bash
cd terraform/environments/dev
```

Initialize Terraform:

```bash
terraform init
```

Review the infrastructure plan:

```bash
terraform plan
```

Provision the infrastructure:

```bash
terraform apply
```

### 3️⃣ **Configure Application Nodes**

Navigate to the Ansible directory:

```bash
cd ../../../ansible
```

Run the Ansible playbook:

```bash
ansible-playbook \
  -i inventory/dev/hosts.yml \
  site.yml
```

Ansible then configures the provisioned application nodes.

---

## 🔐 **Security & DevSecOps**

Security is incorporated throughout both the **infrastructure provisioning** and **server configuration** lifecycle.

### 🛡️ **Security Controls**

- 🔐 IAM-based access control
- 🛡️ Security Group based network controls
- 🔑 SSH hardening
- 🔥 UFW firewall configuration
- 🔍 Infrastructure security scanning with Checkov
- 🌎 Environment separation
- 🔐 Encrypted AWS resources where configured
- 👤 Least-privilege access principles
- 🔒 Secure infrastructure configuration
- 🛡️ Host-level security hardening

Security-related resources are maintained under:

```text
security/
```

---

## 🔍 **Security Scanning with Checkov**

Checkov is used to identify potential security and compliance issues in Infrastructure as Code.

```text
Terraform Configuration
        |
        v
     Checkov
        |
        +---- Security Checks
        |
        +---- Policy Validation
        |
        +---- Misconfiguration Detection
        |
        v
   Secure Infrastructure
```

---

## 📊 **Monitoring & Observability**

The monitoring layer provides visibility into AWS infrastructure and application nodes.

### 📈 **Monitoring Components**

- 📈 Prometheus Node Exporter
- ☁️ Amazon CloudWatch
- 🌐 Nginx health monitoring
- 💻 EC2 system metrics
- 📊 Infrastructure resource monitoring
- ❤️ Application-node health visibility

### 🔭 **Monitoring Flow**

```text
                    EC2 Application Node
                             |
              +--------------+--------------+
              |                             |
              v                             v
      Node Exporter                    Nginx
              |                             |
              +--------------+--------------+
                             |
                             v
                    Monitoring Layer
                             |
                             v
                      CloudWatch /
                   Prometheus Metrics
```

---

## 🧪 **Validation**

Infrastructure and configuration changes can be validated before deployment using project validation scripts and CI/CD workflows.

### ✅ **Project Validation**

```bash
bash scripts/validate.sh
```

### 🧹 **Terraform Formatting**

```bash
terraform fmt -recursive
```

### 🔎 **Terraform Validation**

```bash
terraform validate
```

### ⚙️ **Ansible Syntax Validation**

```bash
ansible-playbook --syntax-check \
  -i ansible/inventory/dev/hosts.yml \
  ansible/site.yml
```

---

## 🔄 **CI/CD Automation**

GitHub Actions can be used to automate infrastructure validation and security checks.

```text
                    Developer
                        |
                        v
                 GitHub Repository
                        |
                        v
                 GitHub Actions
                        |
          +-------------+-------------+
          |             |             |
          v             v             v
      Terraform      Ansible       Security
      Validation     Validation      Checks
          |             |             |
          +-------------+-------------+
                        |
                        v
                Deployment Ready
```

The CI/CD workflow helps detect infrastructure, configuration, and security issues before changes are deployed.

---

## 📚 **Key Engineering Practices**

This project demonstrates practical implementation of:

- ☁️ AWS cloud infrastructure automation
- 🏗️ Modular Terraform infrastructure design
- ⚙️ Ansible configuration management
- 🌎 Environment-based infrastructure management
- 🔄 Separation of infrastructure provisioning and configuration management
- ♻️ Idempotent Ansible configuration
- 🛡️ Automated infrastructure validation
- 🔍 Security scanning through CI/CD
- 🐳 Docker-based application infrastructure
- 🌐 Nginx reverse proxy configuration
- 📊 Infrastructure monitoring
- 🔧 Reusable shell automation
- 🚀 Consistent DevOps workflows across environments

---

## 🎯 **Project Objectives**

The main objectives of this project are:

```text
        Infrastructure as Code
                |
                v
        Automated Provisioning
                |
                v
        Configuration Management
                |
                v
        Security Hardening
                |
                v
        Monitoring & Observability
                |
                v
        Environment Isolation
                |
                v
        Repeatable Deployments
```

The overall platform is designed to make AWS infrastructure **repeatable, maintainable, secure, and easier to operate**.

---

## 🏆 **What This Project Demonstrates**

### ☁️ **Cloud**

- AWS VPC
- EC2
- RDS
- IAM
- CloudWatch
- Internet Gateway

### 🏗️ **Infrastructure**

- Terraform
- Modular Infrastructure
- Environment Separation
- Infrastructure Lifecycle Management

### ⚙️ **Automation**

- Ansible
- Bash
- Makefile
- GitHub Actions

### 🐳 **Application Infrastructure**

- Docker
- Nginx
- Ubuntu Linux

### 🔐 **Security**

- Checkov
- Security Groups
- SSH Hardening
- UFW
- Least Privilege

### 📊 **Monitoring**

- Prometheus Node Exporter
- CloudWatch
- Nginx Monitoring

---

## 📄 **License**

This project is licensed under the **MIT License**.

See the [LICENSE](LICENSE) file for details.

---

## ⭐ **Project**

If you find this project useful, consider giving the repository a ⭐ and exploring the implementation.

**Enterprise AWS Infrastructure Automation with Terraform & Ansible**

---

### 🚀 **Happy Automating!**
