# Jenkins on AWS with Terraform

This project provisions an Ubuntu 24.04 EC2 instance on AWS and automatically installs Jenkins using Terraform. It also creates an Elastic IP and opens ports for SSH and the Jenkins web interface.

## Architecture

- AWS provider in `eu-west-2` (London)
- Ubuntu 24.04 LTS EC2 AMI
- `t3.small` EC2 instance
- 20 GB `gp3` root volume
- Elastic IP for a stable public address
- Jenkins exposed on port `8080`
- SSH exposed on port `22`
- Jenkins installed with OpenJDK 21 and Git

## Files

| File | Purpose |
|---|---|
| `provider.tf` | Configures Terraform and the AWS provider |
| `ami.tf` | Finds the latest Ubuntu 24.04 AMI |
| `variables.tf` | Defines the EC2 key-pair name |
| `instance.tf` | Creates the EC2 instance and Elastic IP |
| `security_group.tf` | Allows SSH and Jenkins web traffic |
| `jenkins_install.sh` | Installs Java, Git, and Jenkins |
| `simple-jenkins.sh` | Example shell commands for a Jenkins job |
| `outputs.tf` | Displays the Jenkins URL and SSH command |

## Prerequisites

- An AWS account
- AWS credentials configured for Terraform
- Terraform installed
- An existing EC2 key pair
- Appropriate permissions to create EC2, security group, and Elastic IP resources

The default key-pair name is `kwam-key`. To use another key pair, change the default in `variables.tf` or pass `-var` when applying:

```bash
terraform apply -var="key_name=YOUR_KEY_PAIR_NAME"
```

## Deploy

Initialize Terraform:

```bash
terraform init
```

Review the planned resources:

```bash
terraform plan
```

Create the Jenkins server:

```bash
terraform apply
```

Terraform will output:

- `jenkins_url`: the Jenkins web address
- `ssh_command`: the command used to connect to the instance

## Configure Jenkins

1. Open the Jenkins URL displayed by Terraform.
2. Retrieve the initial administrator password:

   ```bash
   ssh -i kwam-key.pem ubuntu@YOUR_ELASTIC_IP
   sudo cat /var/lib/jenkins/secrets/initialAdminPassword
   ```

3. Enter the password in the Jenkins setup screen.
4. Install the suggested plugins or select the plugins you need.
5. Create an administrator account.
6. Confirm or update the Jenkins URL.

## Create a Simple Jenkins Job

A shell job can use `simple-jenkins.sh` as a starting point:

```bash
echo "Hello from Jenkins"
whoami
hostname
date
```

## Work Completed

- Provisioned the Jenkins server infrastructure with Terraform.
- Added automatic Jenkins installation through EC2 user data.
- Created and tested a simple Jenkins shell job.
- Created and tested a Jenkins pipeline job.
- Added Jenkins users and tested their access.

## Security Notes

The security group currently allows SSH and Jenkins traffic from any IPv4 address (`0.0.0.0/0`). For a production deployment, restrict the ingress CIDR ranges to trusted IP addresses and configure HTTPS and stronger Jenkins access controls.

## Destroy

Remove all resources created by Terraform:

```bash
terraform destroy
```
