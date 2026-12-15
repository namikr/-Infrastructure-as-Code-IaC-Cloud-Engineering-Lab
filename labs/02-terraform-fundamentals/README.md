# ☁️ Lab 02 — Terraform Fundamentals

**Infrastructure as Code | Cloud Provisioning | Automation | AWS**

Learn • Provision • Configure • Validate • Manage • Automate

---

## 🎯 Lab Overview

This lab introduces **Terraform**, an Infrastructure as Code (IaC) tool used to provision, manage, and automate cloud infrastructure through declarative configuration files.

The objective is to build a small AWS cloud environment while exploring providers, resources, variables, outputs, state management, and reusable modules.

**Primary goal:** Understand how to define, provision, manage, and safely destroy cloud infrastructure using Terraform.

## Learning Objectives

- Understand Terraform architecture and core components.
- Configure providers and cloud authentication.
- Provision AWS infrastructure using declarative configuration.
- Work with variables, outputs, and data types.
- Understand Terraform state and resource lifecycle management.
- Organize infrastructure using reusable modules.
- Use Terraform plan, apply, destroy, and validation workflows.
- Apply basic security and infrastructure management practices.

## 🧰 Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure provisioning and automation |
| AWS | Cloud infrastructure provider |
| AWS CLI | Cloud authentication and management |
| HCL | Terraform configuration language |
| Git / GitHub | Version control and documentation |
| VS Code | Infrastructure development environment |

## 🏗️ Planned Lab Architecture

The target environment is intentionally small and designed for experimentation.

| AWS Resource | Purpose |
|---|---|
| VPC | Isolated virtual network |
| Public subnet | Network segment for the workload |
| Internet gateway | Internet connectivity |
| Route table | Network traffic routing |
| Security group | Network access control |
| EC2 instance | Small Linux cloud instance |

```text
                 Internet
                    |
             Internet Gateway
                    |
              AWS VPC
             10.0.0.0/16
                    |
              Public Subnet
             10.0.1.0/24
                    |
              Security Group
                    |
               EC2 Instance
              Amazon Linux
```

> Cost and security note: AWS resources may incur charges. Use a small instance, restrict inbound access to your own trusted IP, and destroy resources when finished.

## 📚 Core Terraform Concepts

### Providers

Providers allow Terraform to interact with external platforms and services. This lab uses the AWS provider.

### Resources

Resources represent infrastructure components managed by Terraform, such as VPCs, subnets, security groups, and EC2 instances.

### Variables

Input variables make configurations reusable and configurable without hardcoding values throughout the project.

### Outputs

Outputs expose useful information generated during deployment, such as resource IDs and an instance's public IP address.

### State

Terraform state maps configuration to real infrastructure and tracks resources Terraform manages. State may contain sensitive information; never commit state files to Git.

### Modules

Modules group related resources into reusable components. This lab will separate network and compute resources.

## 📁 Project Structure

```text
02-terraform-fundamentals/
├── README.md
├── versions.tf
├── provider.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── .gitignore
├── modules/
│   ├── network/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── docs/
    ├── architecture.md
    ├── terraform-state.md
    └── lessons-learned.md
```

## 🚀 Implementation Workflow

### 1. Prepare the environment

Install Terraform CLI and AWS CLI. Configure AWS authentication using an IAM identity with least-privilege permissions.

```bash
terraform version
aws --version
aws sts get-caller-identity
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Format and validate

```bash
terraform fmt -recursive
terraform validate
```

### 4. Review the execution plan

```bash
terraform plan
```

Review proposed changes before applying them.

### 5. Provision infrastructure

```bash
terraform apply
```

### 6. Inspect outputs and state

```bash
terraform output
terraform state list
terraform state show <resource-address>
```

### 7. Explore modules

Refactor related resources into the `network` and `compute` modules. Pass configuration through input variables and expose useful values through outputs.

### 8. Destroy lab resources

```bash
terraform plan -destroy
terraform destroy
```

Verify that the lab's billable resources have been removed from AWS.

## 🔐 Security & Best Practices

- Use IAM identities with least-privilege permissions.
- Never hardcode AWS access keys or secrets.
- Do not expose SSH access to `0.0.0.0/0`; restrict it to a trusted IP.
- Do not commit Terraform state, credentials, or secret variable files.
- Protect sensitive Terraform variables.
- Review plans before applying changes.
- Pin provider versions and commit `.terraform.lock.hcl`.
- Understand local versus remote state and the implications for collaboration.
- Remove unused cloud resources after testing.

## 🧪 Hands-On Exercises

| Exercise | Objective |
|---|---|
| 01 — Provider Configuration | Configure the AWS provider |
| 02 — Resource Provisioning | Create VPC and network resources |
| 03 — Variables | Replace hardcoded values with input variables |
| 04 — Outputs | Export useful infrastructure information |
| 05 — Terraform State | Inspect and understand state management |
| 06 — Infrastructure Changes | Modify configuration and review plans |
| 07 — Modules | Separate network and compute configurations |
| 08 — Resource Cleanup | Destroy infrastructure safely |

## 📈 Lab Completion Checklist

- [ ] Terraform installed and configured.
- [ ] AWS CLI installed and authenticated.
- [ ] AWS provider configured.
- [ ] Terraform initialized and configuration validated.
- [ ] VPC, subnet, routing, and security group provisioned.
- [ ] EC2 instance provisioned.
- [ ] Input variables implemented.
- [ ] Terraform outputs configured.
- [ ] Terraform state inspected.
- [ ] Network module created.
- [ ] Compute module created.
- [ ] Infrastructure successfully destroyed.
- [ ] Lessons learned documented.

## 🧠 Key Takeaways

This lab demonstrates how Terraform transforms manual cloud provisioning into repeatable, version-controlled infrastructure automation.

Key concepts include declarative infrastructure, cloud resource provisioning, variables and outputs, state and lifecycle management, reusable modules, and security-conscious deployment workflows.

## 🔭 What's Next?

**Lab 03 — Terraform Testing**

The next lab will explore Terraform's native testing framework, test files (`.tftest.hcl`), assertions, mock providers, and automated validation strategies.

## 📚 References & Learning Resources

- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Terraform Language](https://developer.hashicorp.com/terraform/language)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform State](https://developer.hashicorp.com/terraform/language/state)
- [Terraform Modules](https://developer.hashicorp.com/terraform/language/modules)
- [AWS Documentation](https://docs.aws.amazon.com/)
- [AWS Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html)

---

**Infrastructure should be declarative, repeatable, testable, and secure.**

Build it as code. Validate it. Deploy it. Understand it. Improve it.

*Personal Cloud Engineering & Infrastructure as Code Learning Lab — Lab 02.*

---

[⬆ Back to Lab Index](../../README.md)
