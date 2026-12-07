# DevOps Infrastructure Automation

A practical DevOps project demonstrating how Docker, Terraform, and Ansible work together to create and configure infrastructure.

## Overview

This project demonstrates infrastructure automation using three tools:

- **Docker** – runs containers and provides isolated environments.
- **Terraform** – creates and manages Docker images and containers.
- **Ansible** – connects to containers through SSH and configures services.

## Architecture

```text
                 Docker
                   |
       +-----------+-----------+
       |           |           |
    Website    Terraform    Ansible Node
    :8080        :8081          |
                              SSH :2225
                                 |
                              Ansible
                                 |
                              Nginx
                                 |
                              HTTP :8082
```

## Technologies

- Docker
- Docker Compose
- Terraform
- Ansible
- Ubuntu 24.04
- Nginx
- SSH

## Project Structure

```text
devops-infrastructure-automation/
├── ansible/
│   ├── inventory
│   └── playbook.yml
├── docker/
│   ├── Dockerfile
│   ├── ansible-node/
│   │   └── Dockerfile
│   ├── docker-compose.yml
│   ├── index.html
│   └── website/
│       └── index.html
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Services and Ports

| Service | Port | Description |
|---|---:|---|
| Docker Compose website | 8080 | Website running in Docker |
| Terraform Nginx | 8081 | Container managed by Terraform |
| Ansible SSH | 2225 | SSH connection to the Ansible node |
| Ansible Nginx | 8082 | Nginx configured by Ansible |

## Setup

### 1. Build the Ansible Node image

```bash
cd docker/ansible-node
docker build -t ansible-node:1.0 .
```

### 2. Start the Docker Compose website

```bash
cd ../
docker compose up -d
```

### 3. Create infrastructure with Terraform

```bash
cd ../terraform
terraform init
terraform plan
terraform apply
```

### 4. Configure SSH access

Generate an SSH key:

```bash
ssh-keygen -t ed25519 -f ~/.ssh/devops_ansible_key
```

Add the public key to the Ansible node:

```bash
ssh-copy-id -i ~/.ssh/devops_ansible_key.pub -p 2225 ansible@127.0.0.1
```

Configure the Ansible inventory to use the private key.

### 5. Configure Nginx with Ansible

```bash
cd ../ansible
ansible webservers -i inventory -m ping
ansible-playbook -i inventory playbook.yml
```

## Verification

Open the following addresses in your browser:

- http://localhost:8080
- http://localhost:8081
- http://localhost:8082

## What I Learned

- Building custom Docker images.
- Running containers with Docker Compose.
- Managing Docker infrastructure with Terraform.
- Using Terraform resources and state.
- Connecting to remote containers through SSH.
- Managing Linux services with Ansible.
- Writing and executing Ansible Playbooks.
- Using SSH key authentication.

## Security

- Terraform state files are excluded from Git.
- SSH private keys must never be committed.
- Credentials should not be stored in the repository.
