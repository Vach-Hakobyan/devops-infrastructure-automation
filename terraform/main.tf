terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_image" "ansible" {
  name = "ansible-node:1.0"
}

resource "docker_container" "web" {
  name  = "terraform-web"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = 8081
  }
}

resource "docker_container" "ansible_node" {
  name  = "ansible-node"
  image = docker_image.ansible.image_id

  ports {
    internal = 22
    external = 2225
  }

   ports {
    internal = 80
    external = 8082
}
}