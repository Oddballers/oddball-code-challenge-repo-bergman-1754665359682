#!/bin/bash
set -e

echo "🚀 Starting DevOps Challenge Deployment"

# TODO: Add error checking
# TODO: Add logging

# Start LocalStack
echo "📦 Starting LocalStack..."
npm run localstack:start

# Wait for LocalStack to be ready
echo "⏳ Waiting for LocalStack to be ready..."
sleep 10

# Build Docker image
echo "🐳 Building Docker image..."
npm run docker:build

# Initialize and apply Terraform
echo "🏗️  Initializing Terraform..."
cd terraform
npm run terraform:init

echo "📋 Planning Terraform deployment..."
npm run terraform:plan

echo "🚀 Applying Terraform configuration..."
npm run terraform:apply

echo "✅ Deployment completed successfully!"
echo "🌐 Application should be accessible through LocalStack ECS"

# TODO: Add health checks
# TODO: Add rollback functionality