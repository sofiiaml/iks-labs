terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_network" "ansible_net" {
  name = "ansible-net"
}

resource "docker_image" "ubuntu_node" {
  name         = "ubuntu-ansible-node:latest"
  keep_locally = true
}

variable "nodes" {
  default = ["lb01", "app01", "app02"]
}

resource "docker_container" "cluster" {
  for_each = toset(var.nodes)
  name     = each.key
  hostname = each.key
  image    = docker_image.ubuntu_node.image_id

  networks_advanced {
    name = docker_network.ansible_net.name
  }

  dynamic "ports" {
    for_each = each.key == "lb01" ? [1] : []
    content {
      internal = 80
      external = 8080
    }
  }
}

output "node_ips" {
  value = {
    for k, v in docker_container.cluster : k => v.network_data[0].ip_address
  }
}
