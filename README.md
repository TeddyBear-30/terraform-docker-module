# Terraform Docker Module

This Terraform module deploys multiple Docker containers using the kreuzwerker/docker provider.

## Configurable parameters

| Variable | Default |
|---|---|
| image | nginx:latest |
| memory | 128 |
| privileged | false |
| container_count | 3 |
| starting_port | 3000 |
| container_name | nginx-lab2 |

## Requirements

- Terraform
- Docker Engine
- Access to the Docker socket

## Features

- Configurable Docker image
- Configurable container memory
- Optional privileged mode
- Dynamic container creation
- Automatically generated container names
- Sequential external ports

## Outputs

- Container names
- Container ports
- Container URLs
