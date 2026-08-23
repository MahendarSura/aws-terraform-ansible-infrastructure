# Ansible Tests

Ansible syntax validation is performed through CI.

Local validation:

    ansible-playbook --syntax-check \
      -i ansible/inventory/dev/hosts.yml \
      ansible/site.yml
