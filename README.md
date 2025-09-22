# my-terraform-btp

start Docker on the machine 
add VSCode extensions "Terraform" and "Dev container"

clone the repo
add a devcontainer.env file under .devcontainer folder with :
BTP_USERNAME=<>
BTP_PASSWORD=<>
CF_USER=<>
CF_PASSWORD=<>

Chose "reopen in dev container" -- with env configuration 
then file > add folder to the workspace "home/vscode" 

put in the container the two BTP and Cloud Foundry folders 

then in  a terminal entre : cd 
in order to be at the root of container 

then ls to see the 2 folders
entre BTP cd BTP 

ensure BTP global account in empty (no subbaccount)

replace the provider with the last version : https://registry.terraform.io/providers/SAP/btp/latest/docs

replace in the tfvars file the correct subdomain
then in the console
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply

then run 
terraform outputs 

entre CloudFoundry cd CloudFoundry 
replace the provider with the last version : https://registry.terraform.io/providers/cloudfoundry/cloudfoundry/latest/docs

replace in the tfvars file the correct outputs infos
then in the console
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply


--------------------

all in infrasturucture to launch
TODO : 
- Better way to pass variable between modules 
- Check if hana instance is mapped to Cloud Foundry
- Config Cloud FOundry Org memory limit
- Trust with IAS to setup BWZ
- Rewrite clean readme.me
- Timeout creation instance hana 