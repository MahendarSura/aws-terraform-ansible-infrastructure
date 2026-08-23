.PHONY: all init fmt validate test plan apply destroy help
AWS_ENV ?= dev
TF_DIR := terraform/environments/$(AWS_ENV)
ANSIBLE_INVENTORY := ansible/inventory/$(AWS_ENV)/hosts.yml

fmt:
	terraform -chdir=terraform fmt -recursive

validate:
	terraform -chdir=terraform init -backend=false
	terraform -chdir=terraform validate
	ansible-playbook --syntax-check -i ansible/inventory/dev/hosts.yml ansible/site.yml || true

test:
	bash scripts/validate.sh
