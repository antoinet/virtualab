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

Note: in order to connect to the hosts, you'll need to allow inbound traffic to port 22 (ssh).
Either manually add a firewall rule in the [digitalocean console](https://cloud.digitalocean.com/networking/firewalls),
or adapt [terraform/infra/network.tf](../terraform/infra/network.tf) accordingly, e.g.:

```terraform
resource "digitalocean_firewall" "labbox-acls" {
...
  # open ssh to the world
  inbound_rule {
    protocol    = "tcp"
    port_range  = "22"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }
...
```