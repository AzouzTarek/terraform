terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock" # si terraform executé sur la VM
}

resource "docker_image" "moncv" {
  name = "azouztarek/moncv:20"
  keep_locally = false
}

resource "docker_container" "moncv" {
  name  = "moncv"
  image = docker_image.moncv.name
  ports {
    internal = 80
    external = 8585
  }
  restart = "unless-stopped"
}
