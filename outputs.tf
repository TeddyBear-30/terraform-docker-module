output "container_names" {
  description = "Names of created containers"
  value       = docker_container.app[*].name
}

output "container_ports" {
  description = "External ports of containers"
  value = [
    for container in docker_container.app :
    container.ports[0].external
  ]
}

output "container_urls" {
  description = "URLs to access containers locally"
  value = [
    for container in docker_container.app :
    "http://localhost:${container.ports[0].external}"
  ]
}
