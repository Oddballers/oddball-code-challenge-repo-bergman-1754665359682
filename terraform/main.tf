terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure AWS Provider for LocalStack
provider "aws" {
  access_key                  = "test"
  secret_key                  = "test"
  region                      = "us-east-1"
  s3_use_path_style          = true
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ecs = "http://localhost:4566"
    ec2 = "http://localhost:4566"
    iam = "http://localhost:4566"
    logs = "http://localhost:4566"
    s3  = "http://localhost:4566"
  }
}

# TODO: Create VPC
# TODO: Create security group
# TODO: Create ECS cluster
# TODO: Create task definition
# TODO: Create ECS service

# Basic ECS cluster
resource "aws_ecs_cluster" "main" {
  name = "devops-challenge"
}

# TODO: Complete the task definition
resource "aws_ecs_task_definition" "app" {
  family                   = "devops-challenge-app"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = 256
  memory                   = 512

  container_definitions = jsonencode([
    {
      name  = "app"
      image = "devops-challenge:latest"
      # TODO: Add port mappings
      # TODO: Add environment variables
      # TODO: Add health check
    }
  ])
}

# Output the cluster name
output "cluster_name" {
  value = aws_ecs_cluster.main.name
}