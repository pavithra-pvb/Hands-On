terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_network" "portfolio" {
  name = "portfolio-network"
}

resource "docker_image" "nginx" {
  name         = "nginx:alpine"
  keep_locally = true
}

resource "docker_container" "nginx" {
  name  = "portfolio-nginx"
  image = docker_image.nginx.image_id

  mounts {
    target = "/usr/share/nginx/html"
    source = abspath("${path.module}/../nginx")
    type   = "bind"
  }

  ports {
    internal = 80
    external = 8080
  }

  networks_advanced {
    name = docker_network.portfolio.name
  }
}

output "nginx_url" {
  description = "Local URL for the Nginx web server"
  value       = "http://localhost:8080"
}
