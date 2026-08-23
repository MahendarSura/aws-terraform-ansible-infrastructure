# Terraform Tests

Terraform validation is performed through the CI pipeline.

Local validation:

    terraform -chdir=terraform fmt -check -recursive
    terraform -chdir=terraform init -backend=false
    terraform -chdir=terraform validate
