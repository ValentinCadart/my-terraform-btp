
# Manage SAP BTP Trial Account with Terraform

[![SAPBTP][SAPBTP]][SAPBTP-url] &emsp; [![Terraform][Terraform]][Terraform-url] &emsp; [![Docker][Docker]][Docker-url] 


This project provides an automated approach to manage SAP BTP trial account using Terraform.
It leverages Dev Containers for a consistent development environment, Docker for isolation, and latest Terraform providers to manage SAP BTP and Cloud Foundry resources efficiently.

This project serves as a hands-on exercise after completing the Learning Journey: [Getting Started with Terraform on SAP BTP](https://learning.sap.com/learning-journeys/getting-started-with-terraform-on-sap-btp)

> [!IMPORTANT] 
> I was able to create a Cloud Foundry environment with an organization on an SAP BTP trial account using Terraform. However, I’m unable to provision memory to it. As a result, the project cannot currently be used to manage a trial account with Terraform in a functional way. If you have a solution to this issue, feel free to share it in the related [SAP Community Q&A thread](https://community.sap.com/t5/technology-q-a/how-to-set-the-org-memory-limit-for-a-cloud-foundry-instance-via-terraform/qaq-p/14225206). Otherwise, if this is a known limitation of trial accounts when using Terraform, a confirmation would be helpful.

## Prerequisites
- Docker is installed and running on your machine
- VS Code is installed with the following extensions:
  - [Terraform](https://marketplace.visualstudio.com/items?itemName=HashiCorp.terraform)  
  - [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)  

## Setup Instructions  

### Clone the repository
```bash
git clone https://github.com/ValentinCadart/my-terraform-btp.git
cd my-terraform-btp
```

### Create devcontainer.env
Inside the `.devcontainer` folder, add a file named `devcontainer.env` with the following variables:  

```
BTP_USERNAME=<your-btp-username>
BTP_PASSWORD=<your-btp-password>
CF_USER=<your-cf-username>
CF_PASSWORD=<your-cf-password>
```

### Launch the Dev Container  

1. In VS Code, choose `Reopen in Dev Container`.  
2. After the container starts, go to `File > Add Folder to Workspace` and select `/home/vscode`.  
3. Copy the `/Infrastructure` folders into the container.  

### Navigate to Root  
In the terminal inside the container, run:  
```bash
cd
```
This ensures you are at the container root.

### Update Providers version

Update the version in each provider file to the latest release:  
- [SAP BTP Provider](https://registry.terraform.io/providers/SAP/btp/latest/docs)  
- [Cloud Foundry Provider](https://registry.terraform.io/providers/cloudfoundry/cloudfoundry/latest/docs)  

### Set Up Your Variables

Update the `terraform.tfvars` file with your personal parameters.

## Run Terraform  

> [!IMPORTANT] 
> For initial creation ensure your BTP Global Account is empty (no subaccounts).  


Initialize the Terraform project and download provider plugins:
```bash
terraform init
```

Format Terraform files for consistent style:
```bash
terraform fmt
```

Validate the configuration for syntax and structure:
```bash
terraform validate
```

Preview the changes Terraform will make:
```bash
terraform plan
```

Apply the configuration to create/update infrastructure:
```bash
terraform apply
```

Optionally, display output values from the Terraform state:  
```bash
terraform output
```

---

## TODOs  
- Improve variable handling between Terraform modules
- Configure memory limits for the Cloud Foundry Org - [SAP Community Q&A](https://community.sap.com/t5/technology-q-a/how-to-set-the-org-memory-limit-for-a-cloud-foundry-instance-via-terraform/qaq-p/14225206)
- Set up IAS trust to enable subscription to SAP Build Work Zone

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->
<!-- https://simpleicons.org/ -->
[SAPBTP]: https://img.shields.io/badge/SAP%20BTP%20-0FAAFF?style=for-the-badge&logo=sap&logoColor=white  
[SAPBTP-url]: https://www.sap.com/france/products/technology-platform.html
[Terraform]: https://img.shields.io/badge/Terraform-844FBA?style=for-the-badge&logo=terraform&logoColor=white
[Terraform-url]: https://developer.hashicorp.com/terraform
[Docker]: https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white
[Docker-url]: https://www.docker.com/