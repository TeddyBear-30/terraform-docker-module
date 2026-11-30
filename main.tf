resource "docker_image" "app" {
  name = var.image
}

resource "docker_container" "app" {
  count = var.container_count

  name       = "${var.container_name}-${count.index + 1}"
  image      = docker_image.app.image_id
  memory     = var.memory
  privileged = var.privileged

  ports {
    internal = 80
    external = var.starting_port + count.index
  }
}
