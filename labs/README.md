# IaC Cloud Engineering Labs

This directory contains the hands-on labs in their recommended learning order.

| Lab | Topic | Status |
|---|---|---|
| [01 — Git Fundamentals](01-git-fundamentals/README.md) | Version control, branching, pull requests, and history | Complete |
| [02 — Terraform Fundamentals](02-terraform-fundamentals/README.md) | AWS provisioning, state, variables, outputs, and modules | Complete |
| 03 — Terraform Testing | Native Terraform tests and provider mocks | Planned |
| 04 — Infrastructure Drift | Detecting configuration drift | Planned |
| 05 — Configuration Automation | Ansible configuration management | Planned |
| 06 — Image Building | Repeatable machine images with Packer | Planned |
| 07 — Container Basics | Docker application packaging and runtime | Planned |
| 08 — Kubernetes Deployment | Kubernetes manifests and Helm | Planned |
| 09 — CI/CD Validation | Automated tests and security checks | Planned |
| 10 — Policy as Code | Infrastructure policy enforcement | Planned |
| 11 — Python Cloud Automation | AWS automation with Boto3 | Planned |
| 12 — Serverless Experiment | Event-driven cloud functions | Planned |

## Lab layout

Each implemented lab should keep its instructions and supporting files together:

```text
labs/
└── NN-topic-name/
    ├── README.md
    ├── source and configuration files
    ├── tests/
    └── docs/ or lessons learned
```
