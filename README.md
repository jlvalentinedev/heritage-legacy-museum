# The Heritage & Legacy Museum

### An Automated DevOps Deployment and Recovery Project on AWS

## 1. Project Overview

The Heritage & Legacy Museum is a cloud-hosted museum website developed to demonstrate real-world DevOps engineering practices.

The project focuses on automating website deployment, infrastructure provisioning, continuous integration, continuous deployment (CI/CD), application testing, and recovery using AWS and modern DevOps tools.

The goal is to demonstrate how a single Git push can trigger an automated workflow that validates application code, deploys website updates, tests the live application, and supports recovery when deployment failures occur.

## 2. Project Objectives

- Build and host a professional museum website.
- Provision AWS cloud infrastructure using Terraform.
- Automate deployments using Bash scripts.
- Implement CI/CD pipelines using GitHub Actions.
- Configure Nginx as the web server.
- Secure website traffic using HTTPS.
- Implement automated application health checks.
- Demonstrate deployment rollback and recovery.
- Document the complete DevOps lifecycle.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud infrastructure and website hosting |
| Terraform | Infrastructure as Code |
| Linux Ubuntu | Server operating system |
| Nginx | Web server |
| Bash | Deployment automation |
| Git | Version control |
| GitHub | Source code repository |
| GitHub Actions | CI/CD automation |
| HTTPS | Secure website communication |
| Azure Front Door | Optional edge delivery and security |
| Claude AI | AI-assisted development and troubleshooting |

## 4. Project Architecture

The deployment workflow will follow this process:

1. Developer makes changes to the museum website.
2. Changes are committed and pushed to GitHub.
3. GitHub Actions automatically triggers the CI/CD pipeline.
4. Automated validation checks run against the project.
5. Terraform provisions and manages AWS infrastructure.
6. Bash scripts automate website deployment.
7. Nginx serves the updated website.
8. Automated health checks verify application availability.
9. Recovery scripts support rollback if deployment fails.

## 5. Repository Structure

```text
heritage-legacy-museum/
│
├── README.md
│
├── website/
│   ├── index.html
│   ├── assets/
│   └── images/
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── providers.tf
│
├── scripts/
│   ├── deploy.sh
│   ├── health-check.sh
│   └── rollback.sh
│
├── .github/
│   └── workflows/
│       └── deploy.yml
│
├── docs/
│   ├── architecture.md
│   └── deployment-guide.md
│
└── screenshots/
```

## 6. Implementation Phases

- [ ] Phase 1: GitHub repository setup
- [ ] Phase 2: Museum website development
- [ ] Phase 3: AWS infrastructure provisioning with Terraform
- [ ] Phase 4: Ubuntu server and Nginx configuration
- [ ] Phase 5: Bash deployment automation
- [ ] Phase 6: GitHub Actions CI/CD implementation
- [ ] Phase 7: Automated testing and health checks
- [ ] Phase 8: HTTPS and security configuration
- [ ] Phase 9: Deployment rollback and recovery testing
- [ ] Phase 10: Technical documentation and portfolio presentation

## 7. Security Considerations

Security will be incorporated throughout the project.

- Use AWS IAM permissions following least-privilege principles.
- Protect SSH access to the EC2 instance.
- Store deployment credentials in GitHub Actions Secrets.
- Avoid committing private keys, passwords, or credentials.
- Configure HTTPS for secure communication.
- Apply appropriate AWS security group rules.

## 8. Expected Learning Outcomes

This project will demonstrate practical experience in:

- AWS cloud infrastructure management
- Infrastructure as Code
- Linux server administration
- CI/CD pipeline development
- Deployment automation
- Web server configuration
- Application testing and monitoring
- Deployment recovery and troubleshooting
- Cloud security fundamentals

## 9. Project Status

**Current Status:** Initial repository setup

This project is being developed as a hands-on DevOps engineering portfolio project.

Future updates will include implementation details, architecture diagrams, deployment evidence, screenshots, and technical documentation.

---

**Author:** Jerrica Valentine

**Project Name:** The Heritage & Legacy Museum

**Repository:** heritage-legacy-museum
