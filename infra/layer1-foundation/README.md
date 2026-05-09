# Azodha Layer 1 Foundation (VPC Infrastructure)

This repository contains the Layer 1 foundation infrastructure for the Azodha project. This layer establishes the core networking components required for higher-level applications and services.

## Architecture

*(Placeholder for Draw.io Architecture Diagram)*
![Architecture Diagram](<link-or-path-to-your-drawio-image>)

## Overview

The infrastructure is provisioned using [Terraform](https://www.terraform.io/) and follows an enterprise-grade workflow designed to decouple configuration data (YAML) from Terraform execution logic.

### Key Components

*   **VPC**: Secure, scalable Virtual Private Cloud.
*   **Subnets**: Configured for high availability across multiple availability zones.
*   **DNS & IPv6**: Out-of-the-box support for internal DNS resolution and IPv6 configurations.
*   **IPAM**: Native integration with AWS IPAM (optional).

## Workflow: YAML to Module Validation

We utilize Terraform's native `yamldecode()` function to read human-readable YAML configurations directly into Terraform `locals`. These locals are then passed directly to the underlying Terraform modules. 

This architecture provides the best of both worlds:
1. **Clean Configuration**: Developers interface with simple YAML files in the `environments/` directory.
2. **Strict Validation**: The underlying Terraform modules (e.g., `modules/vpc/variables.tf`) enforce strict type validation and defaults on the inputs they receive.

### 1. Configuration (YAML)
All environment-specific variables are managed within the `environments/` directory.

Example (`environments/dev.yaml`):
```yaml
aws_region: "us-east-1"
environment: "dev"
vpc:
  cidr_block: "10.0.0.0/16"
  enable_dns_support: true
```

### 2. Execution Workflow
Because the YAML decoding is native to Terraform, there are no custom scripts or build steps required! Simply run Terraform as usual.

```bash
# 1. Initialize Terraform
terraform init

# 2. Plan Deployment
terraform plan

# 3. Apply Changes
terraform apply
```

## Structure
```text
.
├── environments/
│   └── dev.yaml               # Environment configurations
├── modules/
│   └── vpc/                   # Reusable VPC module
├── main.tf                    # Root module invocation
├── providers.tf               # AWS provider configuration
├── variables.tf               # Root variables (deprecated, see YAML)
└── outputs.tf                 # Root outputs
```
