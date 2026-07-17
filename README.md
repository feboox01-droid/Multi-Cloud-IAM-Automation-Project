# 🛡️ Multi-Cloud IAM Least-Privilege Automation

## 📌 Project Overview
This project demonstrates how to solve one of the biggest security risks in the cloud: **Over-privileged IAM Roles**. 

As a Cloud Security Engineer, I engineered a system that starts with a "Developer" role having broad permissions and uses **AWS IAM Access Analyzer** combined with **CloudTrail** logs to automatically generate and enforce a **Least-Privilege** policy.

## 🏗️ Architecture
1. **Provisioning**: IAM Role & Infrastructure deployed via **Terraform**.
2. **Logging**: **AWS CloudTrail** captures every API call made by the role and stores them in a secure **S3 Bucket**.
3. **Analysis**: **IAM Access Analyzer** monitors the logs to identify which permissions are actually being used.
4. **Remediation**: The broad `AdministratorAccess` is removed and replaced with a scoped-down JSON policy (Policy-as-Code).

## 🚀 Key Features
- **Infrastructure-as-Code (IaC)**: Entire stack (IAM, S3, CloudTrail) is automated via Terraform.
- **Continuous Monitoring**: Setup automated log aggregation for security auditing.
- **Security Best Practices**: Demonstrated the "Shift-Left" approach by refining policies based on real usage data.
- **Automated Scanning**: Integrated **GitHub Actions** to scan Terraform code for misconfigurations (Checkov/tfsec).

## 🛠️ Tools Used
- **Cloud**: AWS (IAM, CloudTrail, S3, Access Analyzer)
- **IaC**: Terraform
- **CI/CD**: GitHub Actions
- **Security Scanning**: Checkov

## 📈 Security Impact
- **Attack Surface Reduction**: Successfully moved from `AdministratorAccess` (full control) to granular S3 permissions.
- **Zero Trust**: Enforced the principle of Least Privilege (PoLP) automatically.
- **Audit Ready**: Centralized logging provides a full audit trail of IAM activities.

## 📖 How to Reproduce
1. Clone this repository.
2. Run `terraform init` and `terraform apply`.
3. Simulate activity using the created IAM role.
4. Use the generated policy from IAM Access Analyzer to update `main.tf`.
5. Re-apply Terraform to enforce the secure state.
