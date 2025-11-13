#!/bin/bash

# Quick Start Script for CI/CD Pipeline Demo
# This script simulates the Jenkins pipeline locally

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}=========================================${NC}"
echo -e "${BLUE}CI/CD Pipeline - Local Execution${NC}"
echo -e "${BLUE}=========================================${NC}"
echo ""

# Stage 1: Checkout
echo -e "${YELLOW}Stage 1: Checkout${NC}"
echo "✓ Source code available"
echo ""

# Stage 2: Install Dependencies
echo -e "${YELLOW}Stage 2: Install Dependencies${NC}"
cd app
npm install
echo -e "${GREEN}✓ Dependencies installed${NC}"
echo ""

# Stage 3: Run Tests
echo -e "${YELLOW}Stage 3: Run Tests${NC}"
npm test
echo -e "${GREEN}✓ Tests passed${NC}"
echo ""

# Stage 4: Build
echo -e "${YELLOW}Stage 4: Build Application${NC}"
npm run build
echo -e "${GREEN}✓ Build completed${NC}"
echo ""

cd ..

# Stage 5: Package Docker Image
echo -e "${YELLOW}Stage 5: Package Docker Image${NC}"
docker build -t hello-world-react:latest .
echo -e "${GREEN}✓ Docker image created${NC}"
echo ""

# Stage 6: Deploy with Docker Compose
echo -e "${YELLOW}Stage 6: Deploy with Docker Compose${NC}"
docker-compose down 2>/dev/null || true
docker-compose up -d
echo "Waiting for application to start..."
sleep 15
echo -e "${GREEN}✓ Application deployed${NC}"
echo ""

# Stage 7: Health Check
echo -e "${YELLOW}Stage 7: Health Check${NC}"
./healthcheck.sh
echo ""

# Success
echo -e "${BLUE}=========================================${NC}"
echo -e "${GREEN}✓✓✓ PIPELINE SUCCESSFUL ✓✓✓${NC}"
echo -e "${BLUE}=========================================${NC}"
echo ""
echo "🎉 Application is running!"
echo "📱 Access at: http://localhost:3000"
echo "❤️  Health check: http://localhost:3000/health"
echo ""
echo "To stop the application:"
echo "  docker-compose down"
echo ""
