# Terraform EC2 Practice

**Overview**
- **Project**: Simple Terraform configuration to provision an AWS EC2 instance, create a key-pair, and open a basic security group. The instance runs a user-data script to install and start Nginx.

**Files**
- `provider.tf`: AWS provider configuration (region set to `eu-west-1`).
- `variables.tf`: Variable definitions for AMI, instance type and root volume size.
- `ec2.tf`: Key pair, default VPC, security group, and EC2 instance resources. User data points to `install-ngnix.sh`.
- `install-ngnix.sh`: Simple script that updates apt and installs/enables Nginx.
- `output.tf`: Outputs (note: current `public_ip` output actually returns the instance `private_ip`).
- `ec2-terra-key` / `ec2-terra-key.pub`: SSH keypair files (public key used by Terraform).

**Defaults & important values**
- Region: `eu-west-1` (from `provider.tf`).
- Default AMI: value in `variables.tf` (`ami-03446a3af42c5e74e`).
- Default instance type: `t3.micro`.
- Security group: opens TCP ports **22**, **80**, and **423** to `0.0.0.0/0` and allows all egress.

**Prerequisites**
- Install Terraform (recommended >= 1.0).
- Configure AWS credentials with sufficient IAM permissions to create EC2 resources and key pairs (e.g., via `aws configure` or environment variables).
- Ensure the private key file `ec2-terra-key` exists locally and has permission `600` if you intend to SSH into the instance.

**Usage**
1. Initialize Terraform:

```bash
terraform init
```

2. (Optional) Review plan:

```bash
terraform plan -out=tfplan
```

3. Apply:

```bash
terraform apply "tfplan"
# or directly
terraform apply -auto-approve
```

4. After apply, view outputs (example):

```bash
terraform output
```

To override defaults you can pass `-var` flags or create a `terraform.tfvars` file, for example:

```bash
terraform apply -var='ec2_type=t2.micro' -auto-approve
```

**SSH / Connect**
- The Terraform resource creates a key pair named `ec2-terra-key` from the `ec2-terra-key.pub` file. Use the private key `ec2-terra-key` to SSH:

```bash
chmod 600 ec2-terra-key
ssh -i ec2-terra-key ubuntu@<public-ip>
```

Note: the current `output.tf` sets an output named `public_ip` to `aws_instance.ec2.private_ip`. If you need the actual public IP, reference `aws_instance.ec2.public_ip` in outputs or run `terraform state show aws_instance.ec2`.

**Cleanup**

```bash
terraform destroy -auto-approve
```

**Notes & tips**
- `install-ngnix.sh` installs and enables Nginx on instance boot via `user_data`.
- If you change AMI or region, ensure the AMI ID is valid for that region.
- Consider tightening security group CIDR ranges for production use.

If you want, I can (a) correct the `output.tf` to return the actual public IP, (b) add a `terraform.tfvars.example`, or (c) add README examples — tell me which you'd like next.
