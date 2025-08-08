# DevOps Challenge - Beginner Level

## Overview
This challenge focuses on containerizing a Node.js application and deploying it to AWS using Terraform and LocalStack.

## Setup Instructions

### Prerequisites
- Docker and Docker Compose
- Node.js and npm
- Terraform

### Getting Started
1. Install dependencies: `npm install`
2. Start LocalStack: `npm run localstack:start`
3. Build the application: `npm run docker:build`
4. Deploy infrastructure: `cd terraform && terraform init && terraform apply`

## Your Tasks

### 1. Fix Docker Configuration
- [ ] Optimize Dockerfile for better caching
- [ ] Add security improvements (non-root user)
- [ ] Add health check configuration

### 2. Complete Terraform Infrastructure
- [ ] Add VPC and networking components
- [ ] Complete ECS task definition
- [ ] Add ECS service configuration
- [ ] Configure security groups

### 3. Fix Deployment Scripts
- [ ] Add proper error handling
- [ ] Add health checks
- [ ] Improve logging

## Testing
- Application health check: `curl http://localhost:3000/health`
- LocalStack services: `curl http://localhost:4566`

## Success Criteria
- [ ] Docker container builds and runs successfully
- [ ] Terraform deploys infrastructure to LocalStack
- [ ] Application is accessible through ECS
- [ ] All health checks pass