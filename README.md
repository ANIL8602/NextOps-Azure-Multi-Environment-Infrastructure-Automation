<div align="center">

![NextOps Cloud Infrastructure Automation](assets/nextops-banner.svg)

</div>

# NextOps — Cloud Infrastructure Automation

**Infrastructure as Code • Azure • Terraform • CI/CD**

NextOps is an Azure infrastructure automation project for a multi-environment cloud setup. It uses reusable Terraform configurations and an Azure DevOps YAML pipeline to provision and manage infrastructure across **Development, QA, and Production** environments.

## Project overview

The repository brings together:
- Modular Terraform code for Azure infrastructure.
- Separate environment configurations for Dev, QA, and Prod.
- Azure Storage remote state backend configuration.
- An Azure DevOps pipeline with Terraform initialization, validation, planning, manual approval, and apply stages.
- A dashboard application folder (frontend source completeness needs verification; see the current repository note below).

## Architecture

```mermaid
flowchart TD
    A[Developer] --> B[Git Repository]
    B --> C[Azure DevOps YAML Pipeline]
    C --> D[Terraform Init & Validate]
    D --> E[Terraform Plan]
    E --> F{Manual Approval}
    F -->|Approved| G[Terraform Apply]
    F -->|Rejected| H[Stop Deployment]
    G --> I[Azure Resource Group]
    I --> J[Virtual Network]
    J --> K[Subnets]
    I --> L[Network Security Group]
    I --> M[Linux Virtual Machine]
    N[Azure Storage] -. Remote State .-> D
```

## Technology stack

| Area | Tools |
|---|---|
| Cloud | Microsoft Azure |
| Infrastructure as Code | Terraform |
| CI/CD | Azure DevOps YAML Pipelines |
| Source control | Git, GitHub |
| State management | Azure Storage remote backend |
| Compute | Azure Linux Virtual Machines |
| Networking | Virtual Networks, Subnets, Network Security Groups |

## Repository structure

```text
.
├── Anil_info/
│   ├── environment/
│   │   ├── dev/
│   │   ├── qa/
│   │   └── prod/
│   ├── modules/
│   └── infra_pipeline.yml
├── NextOps-dashboard-main/
└── README.md
```

The dashboard directory is currently named `NextOps-dashboard-main`. It can be renamed to `app` after checking the complete frontend source and deployment references.

## Infrastructure components

The Terraform project is organized around reusable modules and environment-specific input values. The intended infrastructure includes:

- Azure Resource Groups
- Azure Virtual Networks and Subnets
- Network Security Groups and inbound rules
- Linux Virtual Machines

Each environment has its own configuration under `Anil_info/environment/`.

## CI/CD workflow

Pipeline definition: `Anil_info/infra_pipeline.yml`

The YAML pipeline is designed with these stages:

1. **Init and Validate** — initialize the AzureRM backend and validate Terraform configuration.
2. **Plan** — generate a Terraform execution plan and publish it as a pipeline artifact.
3. **Manual Approval** — pause for a human review before deployment.
4. **Apply** — download and apply the approved plan.

The pipeline is parameterized for `dev`, `qa`, and `prod`.

> **Configuration check required:** The current YAML references `$(Build.SourcesDirectory)/environment/<environment>`, while the repository's environment folders are under `Anil_info/environment/<environment>`. Update the pipeline working-directory paths before running it from this repository. Also verify the Azure DevOps service connection and remote backend settings in your own project.

## Run Terraform locally

From the repository root, move into the required environment directory. For example:

```powershell
cd Anil_info/environment/dev
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

Run `terraform apply` only after reviewing the plan and confirming the target subscription and environment.

## Security

- Never commit real VM passwords, client secrets, access tokens, or private keys.
- Store sensitive values in Azure DevOps secret variables, variable groups, or a secure secret store.
- Keep Terraform state files and plan files out of Git.
- Restrict SSH (port 22) to a trusted public IP, VPN, or a managed access path. Do not expose SSH to the entire internet.
- Rotate any credential that has previously been committed to a public repository. Removing it from the latest commit does not remove it from Git history.

## Current repository checks

The dashboard folder is present, but the GitHub tree currently does not show its expected `src/` application source directory. Verify and push the missing frontend source before treating the dashboard as build-ready.

The Terraform environment variable files currently contain credentials. These must be moved to a secure input method and removed from the public repository; use the Security section above as the priority.

## Author

**Anil Kumar Kushwaha**  
DevOps / Azure Cloud • Terraform • CI/CD

- GitHub: [ANIL8602](https://github.com/ANIL8602)
- LinkedIn: [Anil Kumar Kushwaha](https://www.linkedin.com/in/anil2003/)
- Portfolio: [DevOps Portfolio](https://anil8602.github.io/anil-devops-portfolio/)

---
