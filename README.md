# Terraform AWS Sample Project

This Terraform project creates a simple AWS infrastructure:
- VPC with public and private subnets
- Internet Gateway and public route table
- Security Group allowing SSH from your IP (variable) and HTTP from anywhere
- An EC2 `t2.micro` instance in the public subnet with `terraform-key` as default key name
- The EC2 instance automatically installs NGINX via `user-data.sh`

Files:
- `providers.tf` - AWS provider + backend example
- `main.tf` - Terraform settings and tags
- `vpc.tf` - VPC, subnets, IGW, route table
- `security-group.tf` - SG allowing SSH & HTTP
- `ec2.tf` - EC2 instance + user-data
- `variables.tf` - Configurable variables
- `outputs.tf` - Outputs
- `user-data.sh` - Script to install NGINX

Quick start
1. (Optional) Configure an AWS profile or environment variables
2. Adjust `variables.tf` defaults or pass variables at runtime
3. Initialize and run Terraform:

```bash
terraform init
terraform plan -var 'my_ip=1.2.3.4/32' -out plan.out
terraform apply "plan.out"
```

To destroy:
```bash
terraform destroy -var 'my_ip=1.2.3.4/32'
```

Remote backend example: see `backend-example.tf` and `backend-resources.tf` for S3 + DynamoDB config for storing state and locks.

Note: Replace the IP `my_ip` variable with your current machine IP in CIDR format (example: `203.0.113.10/32`). You can obtain it using `curl ifconfig.co`.

Full step-by-step (recommended):

1) Ensure AWS credentials are configured (environment variables or named profile)

```powershell
# Windows example - set environment variables for session
$env:AWS_ACCESS_KEY_ID = "YOUR_KEY"
$env:AWS_SECRET_ACCESS_KEY = "YOUR_SECRET"
$env:AWS_DEFAULT_REGION = "us-east-1"
```

2) (Optional) Create an S3 bucket and DynamoDB table for remote state locks (example resource definitions are in `backend-resources.tf`).

3) Initialize Terraform (if you configured a remote backend, `terraform init` will configure it):

```bash
terraform init
```

4) Plan (replace with your public IP in CIDR format):

```bash
terraform plan -var 'my_ip=203.0.113.11/32' -out plan.tfplan
```

5) Apply the plan (shows outputs, including the EC2 public IP):

```bash
terraform apply "plan.tfplan"
```

6) When finished, destroy resources:

```bash
terraform destroy -var 'my_ip=203.0.113.11/32'
```

Important notes:
- The `my_ip` variable is REQUIRED (validation will fail if left blank). This restricts SSH to your IP only.
- The example backend configuration in `providers.tf` is commented out. If you enable it, ensure the S3 bucket name is globally unique and the DynamoDB table exists for locking.
- You must have a keypair in the target region named `terraform-key` (or set `-var 'key_name=YOUR_KEY_NAME'`).

Troubleshooting Tips:
- If you get permission errors creating resources, confirm your AWS credentials and IAM policies.
- If using a remote backend, initialize with the chosen backend values before applying.

That's it — follow the steps above to stand up the environment and check the `instance_public_ip` output.