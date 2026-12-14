terraform {
  required_version = ">= 1.6"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "app" {
  name = "ai-status-app:terraform"
  build {
    context = "${path.module}/.."
  }
}

resource "docker_container" "app" {
  name  = "ai-status-terraform"
  image = docker_image.app.image_id
  ports {
    internal = 8000
    external = var.host_port
  }
}

