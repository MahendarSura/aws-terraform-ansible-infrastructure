# Infrastructure Security Baseline

## Terraform
- Use private subnets for database resources.
- Enable encryption where supported.
- Restrict security group ingress.
- Avoid hardcoded credentials.
- Use IAM roles instead of static AWS keys.
- Enable logging and monitoring.

## Ansible
- Disable root SSH login.
- Disable password-based SSH authentication.
- Use least-privilege access.
- Keep secrets outside source control.
