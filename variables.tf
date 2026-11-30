variable "image" {
  description = "Docker image to use"
  type        = string
  default     = "nginx:latest"
}

variable "memory" {
  description = "Container memory in MB"
  type        = number
  default     = 128
}

variable "privileged" {
  description = "Run container in privileged mode"
  type        = bool
  default     = false
}

variable "container_count" {
  description = "Number of containers to create"
  type        = number
  default     = 3
}

variable "starting_port" {
  description = "First external port to use"
  type        = number
  default     = 3000
}

variable "container_name" {
  description = "Container name prefix"
  type        = string
  default     = "nginx-lab2"
}
