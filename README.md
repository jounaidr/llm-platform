# llm-platform

Self-hosted LLM stack on an OpenStack GPU VM. Provisions infrastructure with OpenTofu and configures services with Ansible.

## Structure

```
tofu/
├── main.tf                         # VM, volumes, security groups
├── variables.tf
├── outputs.tf
└── terraform.tfvars.example

ansible/
├── playbook.yml
├── group_vars/all/main.yml         # all shared config
└── roles/
    ├── base/                       # Docker, volume mounts
    ├── nvidia/                     # drivers, container toolkit
    ├── model_server/               # Ollama/vLLM
    │   ├── tasks/ollama.yml
    │   └── tasks/vllm.yml
    ├── monitoring/                 # DCGM, Prometheus, Grafana
    ├── webui/                      # Open WebUI
    └── proxy/                      # Caddy, TLS
```

## Deploy

Copy and fill in your values:

```
cp tofu/terraform.tfvars.example tofu/terraform.tfvars
```

Provision infrastructure:

```
cd tofu && tofu init && tofu apply
```

Configure the VM (inventory is generated automatically by tofu apply):

```
cd ansible && ansible-playbook playbook.yml --private-key /path/to/key
```

## Access

Open WebUI is available at `https://<vm-ip>` and Grafana at `https://<vm-ip>/grafana`. Accept the self-signed certificate on first visit.
