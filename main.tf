terraform {
  required_version = ">= 1.6"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.7"
    }
  }
}

provider "docker" {

}

resource "docker_image" "cen4802_app" {
  name = "cen4802-app:latest"
  build {
    context    = path.module
    dockerfile = "Dockerfile"
  }
}

resource "docker_container" "cen4802_app" {
  name  = "cen4802-app"
  image = docker_image.cen4802_app.image_id

  ports {
    internal = 8080
    external = 8081
  }

}