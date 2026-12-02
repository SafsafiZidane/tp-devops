terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}   # empty = uses the local Docker socket

resource "docker_image" "nginx" {
  name = "nginx:latest"   # image to download
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id   # refers to the image above
  name  = "nginx-terraform"
  ports {
    internal = 80
    external = 8080
  }
}