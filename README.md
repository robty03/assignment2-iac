# Assignment 2 – IaC with Terraform

This assignment recreates a small AWS infrastructure using Terraform.
The goal was to provision two private EC2 instances that can communicate with each other using only private IP addresses.

## Infrastructure

The following resources are created:

* VPC: `10.10.0.0/16`
* Subnet A: `10.10.1.0/24` (eu-west-1a)
* Subnet B: `10.10.2.0/24` (eu-west-1b)
* Security Group allowing SSH only between the two subnets
* Two EC2 instances:

  * NodeA (Subnet A)
  * NodeB (Subnet B)

Both instances are `t3.micro` and do not have public IP addresses.

## Connection Test

After deployment, the private IPs were obtained from Terraform outputs.

From **NodeA** a connection to **NodeB** was tested using SSH over the private network:

ssh -i my-key.pem [ec2-user@10.10.2.x]

The connection was successful, proving that the instances can communicate internally within the VPC.

A screenshot of the connection test is included in the `screenshots` folder.

## Terraform vs CloudFormation

Terraform felt easier to read and organize because the configuration is more modular.
CloudFormation is more verbose, but it integrates directly with AWS services.

## Notes

All resources were destroyed after testing using:

terraform destroy

to avoid unnecessary costs.
