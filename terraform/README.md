# Analytics Umami Terraform

This folder contains all the terraform code to deploy the required resources for the Umami Server.

## Architecture

It is composed of 5 files :
- main.tf
- network.tf
- server.tf
- outputs.tf
- variable.tf

I chose not to put the state in a S3 bucket because it is a small project, which i'm working alone on, with only one VM even if i loose the state it's not a big deal.

## Resources

The final elements deployed are :
- A VM
- A Public IP address

The docs about the hetzner terraform provider can be found [here](https://registry.terraform.io/providers/hetznercloud/hcloud/latest/docs/resources/server)
