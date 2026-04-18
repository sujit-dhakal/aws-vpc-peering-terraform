# AWS VPC Peering Terraform

This project provisions two AWS VPCs in different regions, creates a VPC peering connection between them, updates routing on both sides, and launches one Ubuntu EC2 instance in each VPC for connectivity testing.

## What This Creates

- One primary VPC in `var.primary_provider`
- One secondary VPC in `var.secondary_provider`
- One public subnet in each VPC
- One internet gateway and route table per VPC
- One cross-region VPC peering connection
- Peering routes in both route tables
- One security group per VPC
- One Ubuntu 24.04 EC2 instance per VPC
- Simple Apache web server setup through EC2 user data

## Architecture

The configuration is designed for cross-region VPC peering.

- The primary VPC is created with the `aws.primary` provider alias.
- The secondary VPC is created with the `aws.secondary` provider alias.
- The peering request is created from the primary region.
- The peering request is accepted from the secondary region.
- Each VPC gets a route to the other VPC CIDR through the peering connection.
- Security groups allow SSH from anywhere and TCP/ICMP traffic between the two VPC CIDR blocks.

## Project Files

- `main.tf`: core networking, peering, security groups, and EC2 instances
- `providers.tf`: AWS provider configuration for both regions
- `variables.tf`: input variables
- `data.tf`: availability zone and Ubuntu AMI lookups
- `local.tf`: EC2 user data scripts
- `output.tf`: useful infrastructure outputs
- `backend.tf`: remote Terraform state configuration
- `terraform.tfvars.example`: sample variable file

## Prerequisites

- Terraform `>= 1.5` recommended
- AWS credentials configured locally
- Existing EC2 key pairs in both target regions
- Permission to create VPC, subnet, route table, internet gateway, security group, EC2, and VPC peering resources
- Access to the S3 bucket configured in `backend.tf`, or you should update/remove that backend configuration before running

## Inputs

The project currently expects these variables:

| Variable                | Description                                        |
| ----------------------- | -------------------------------------------------- |
| `primary_provider`      | AWS region for the primary VPC                     |
| `secondary_provider`    | AWS region for the secondary VPC                   |
| `primary_vpc_cidr`      | CIDR block for the primary VPC                     |
| `secondary_vpc_cidr`    | CIDR block for the secondary VPC                   |
| `primary_subnet_cidr`   | CIDR block for the primary subnet                  |
| `secondary_subnet_cidr` | CIDR block for the secondary subnet                |
| `instance_type`         | EC2 instance type for both instances               |
| `primary_key_name`      | Existing EC2 key pair name in the primary region   |
| `secondary_key_name`    | Existing EC2 key pair name in the secondary region |

Example values from `terraform.tfvars`:

```hcl
primary_provider      = "ap-south-1"
secondary_provider    = "us-east-1"
primary_vpc_cidr      = "10.0.0.0/16"
secondary_vpc_cidr    = "10.1.0.0/16"
primary_subnet_cidr   = "10.0.1.0/24"
secondary_subnet_cidr = "10.1.1.0/24"
instance_type         = "t3.micro"
primary_key_name      = "vpc-peering-demo"
secondary_key_name    = "vpc-peering-demo"
```

## Backend

This repository is configured to use an S3 backend:

```hcl
bucket = "static-website-terraform-state-sujit"
key    = "vpc/terraform.tfstate"
region = "ap-south-1"
```

Before running Terraform, make sure one of these is true:

1. The S3 bucket already exists and you have access to it.
2. You update `backend.tf` to use your own bucket and state path.
3. You temporarily remove or comment out the backend block if you want to test with local state.

## Usage

1. Initialize Terraform:

```bash
terraform init
```

2. Create a variables file if needed:

```bash
cp terraform.tfvars.example terraform.tfvars
```

3. Update `terraform.tfvars` with your AWS regions, CIDR ranges, instance type, and key pair names.

4. Review the execution plan:

```bash
terraform plan
```

5. Apply the configuration:

```bash
terraform apply
```

6. When you are done, destroy the infrastructure:

```bash
terraform destroy
```

## Outputs

After apply, Terraform returns outputs including:

- VPC IDs
- VPC CIDR blocks
- VPC peering connection ID
- Peering status
- EC2 instance IDs
- Public IPs of both instances
- Private IPs of both instances

You can inspect them anytime with:

```bash
terraform output
```

## Connectivity Notes

- The instances are placed in public subnets and receive public IPs.
- Apache is installed automatically on both instances.
- Security groups allow SSH from anywhere.
- The VPC-to-VPC rules allow ICMP and all TCP traffic between the two VPC CIDR ranges, which makes ping and service testing easy after peering is active.
