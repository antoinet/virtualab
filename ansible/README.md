# Ansible

## Setup

```sh
# Install the necessary requirements
ansible-galaxy install -r requirements.yaml

# Test if the inventory gets generated correctly (need to have deployed infra already using terraform)
ansible-inventory --graph
```

## Run a playbook

```sh
ansible-playbook ping.yaml
```
