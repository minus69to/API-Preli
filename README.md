# CI/CD Pipeline Demo - Hello World React App

A complete CI/CD deployment pipeline demonstration featuring a React application with automated build, test, package, deploy, and health check stages.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Pipeline Stages](#pipeline-stages)
- [Running Locally](#running-locally)
- [Jenkins Setup](#jenkins-setup)
- [Docker-in-Docker (Bonus)](#docker-in-docker-bonus)
- [Troubleshooting](#troubleshooting)

## 🎯 Overview

This project demonstrates a complete CI/CD pipeline that:
- ✅ Builds a simple React "Hello World" web application
- ✅ Runs unit tests
- ✅ Packages the app as a Docker image
- ✅ Deploys the container using Docker Compose
- ✅ Verifies application health with a dedicated health check endpoint

## ✨ Features

- **React Application**: Modern React 18 app with beautiful gradient UI
- **Health Endpoint**: `/health` endpoint for monitoring application status
- **Unit Tests**: Jest-based test suite with React Testing Library
- **Docker Multi-stage Build**: Optimized Docker image with production build
- **Docker Compose**: Easy local deployment orchestration
- **Declarative Jenkins Pipeline**: Complete pipeline with 7 stages
- **Health Check Script**: Automated verification with retry logic
- **Express Server**: Serves the built React app with health monitoring

## 📁 Project Structure

```
API/
├── app/                          # React application source
│   ├── public/
│   │   └── index.html           # HTML template
│   ├── src/
│   │   ├── App.js               # Main React component
│   │   ├── App.css              # Application styles
│   │   ├── App.test.js          # Unit tests
│   │   ├── index.js             # React entry point
│   │   ├── index.css            # Global styles
│   │   └── setupTests.js        # Test configuration
│   ├── package.json             # Dependencies & scripts
│   └── server.js                # Express server with health endpoint
├── Dockerfile                    # Multi-stage Docker build
├── docker-compose.yml           # Docker Compose configuration
├── Jenkinsfile                  # Declarative CI/CD pipeline
├── healthcheck.sh               # Health check verification script
├── .dockerignore                # Docker build exclusions
└── README.md                    # This file
```

## 🔧 Prerequisites

### For Local Development:
- **Node.js** 18+ and npm
- **Docker** 20.10+
- **Docker Compose** 2.0+

### For Jenkins Pipeline:
- **Jenkins** 2.300+
- **Docker** installed on Jenkins agent
- **Docker Compose** installed on Jenkins agent
- Jenkins plugins:
  - Pipeline
  - Git
  - Docker Pipeline (optional)

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd API
```

### 2. Run with Docker Compose (Recommended)

```bash
# Build and start the application
docker-compose up -d

# Check application status
docker-compose ps

# View logs
docker-compose logs -f

# Access the application
# Open browser: http://localhost:3000
# Health check: http://localhost:3000/health
```

### 3. Stop the Application

```bash
docker-compose down
```

## 🔄 Pipeline Stages

The Jenkins pipeline consists of 7 stages:

### 1. **Checkout**
   - Retrieves source code from Git
   - Captures commit information

### 2. **Install Dependencies**
   - Runs `npm ci` to install Node.js dependencies
   - Ensures clean, reproducible builds

### 3. **Run Tests**
   - Executes unit tests with `npm test`
   - Validates code quality
   - Fails pipeline if tests fail

### 4. **Build**
   - Compiles React application with `npm run build`
   - Creates optimized production bundle

### 5. **Package Docker Image**
   - Builds Docker image using multi-stage Dockerfile
   - Tags image as `hello-world-react:latest`

### 6. **Deploy with Docker Compose**
   - Stops existing containers
   - Starts application using docker-compose
   - Waits for container to be ready

### 7. **Health Check**
   - Runs `healthcheck.sh` script
   - Verifies `/health` endpoint responds with 200 OK
   - Includes retry logic (5 attempts with 5-second delays)

## 💻 Running Locally

### Option 1: Docker Compose (Easiest)

```bash
docker-compose up --build
```

### Option 2: Manual Docker Build

```bash
# Build the image
docker build -t hello-world-react:latest .

# Run the container
docker run -d -p 3000:3000 --name hello-world-app hello-world-react:latest

# Check health
curl http://localhost:3000/health
```

### Option 3: Development Mode

```bash
cd app
npm install
npm start  # Runs on http://localhost:3000
```

### Run Tests Locally

```bash
cd app
npm test
```

### Run Health Check Manually

```bash
# Start the application first, then:
./healthcheck.sh
```

## 🏗️ Jenkins Setup

### 1. Create Jenkins Pipeline Job

1. Open Jenkins dashboard
2. Click **New Item**
3. Enter job name (e.g., "hello-world-react-pipeline")
4. Select **Pipeline** and click **OK**

### 2. Configure Pipeline

**Option A: Pipeline from SCM**
- Definition: `Pipeline script from SCM`
- SCM: `Git`
- Repository URL: `<your-git-repo>`
- Script Path: `Jenkinsfile`

**Option B: Pipeline Script**
- Copy contents of `Jenkinsfile` into the pipeline script section

### 3. Configure Jenkins Agent

Ensure your Jenkins agent has:

```bash
# Verify Docker
docker --version

# Verify Docker Compose
docker-compose --version

# Verify Node.js
node --version
npm --version
```

### 4. Run the Pipeline

1. Click **Build Now**
2. Watch the pipeline execute through all stages
3. Check console output for detailed logs
4. Access application at `http://<jenkins-host>:3000`

## 🐳 Docker-in-Docker (Bonus)

To run Jenkins inside Docker and execute this pipeline:

### 1. Create Jenkins Docker-in-Docker Setup

```bash
# Create a docker-compose file for Jenkins
cat > jenkins-docker-compose.yml <<EOF
version: '3.8'

services:
  jenkins:
    image: jenkins/jenkins:lts
    privileged: true
    user: root
    ports:
      - "8080:8080"
      - "50000:50000"
    volumes:
      - jenkins_home:/var/jenkins_home
      - /var/run/docker.sock:/var/run/docker.sock
      - ./:/workspace
    environment:
      - DOCKER_HOST=unix:///var/run/docker.sock

volumes:
  jenkins_home:
EOF

# Start Jenkins
docker-compose -f jenkins-docker-compose.yml up -d
```

### 2. Install Docker CLI in Jenkins Container

```bash
# Access Jenkins container
docker exec -it <jenkins-container-id> bash

# Install Docker CLI
apt-get update
apt-get install -y docker.io docker-compose

# Verify
docker --version
docker-compose --version
```

### 3. Configure Jenkins

1. Access Jenkins at `http://localhost:8080`
2. Retrieve initial admin password:
   ```bash
   docker exec <jenkins-container-id> cat /var/jenkins_home/secrets/initialAdminPassword
   ```
3. Complete setup wizard
4. Create pipeline job as described above

## 🔍 Testing the Application

### Manual Testing

1. **Home Page**: `http://localhost:3000`
   - Should display "Hello World! 🚀"
   - Beautiful gradient background
   - Application info

2. **Health Endpoint**: `http://localhost:3000/health`
   - Should return JSON with status "OK"
   ```json
   {
     "status": "OK",
     "timestamp": "2025-11-13T10:00:00.000Z",
     "uptime": 123.456,
     "message": "Application is healthy"
   }
   ```

### Automated Health Check

```bash
./healthcheck.sh
```

Expected output:
```
========================================
Health Check Script
========================================
Target: http://localhost:3000/health
Max Retries: 5
Retry Delay: 5s
========================================
Attempt 1/5...
✓ Health check passed!
✓ Status Code: 200
✓ Response: {"status":"OK",...}
========================================
Application is healthy and running!
========================================
```

## 🐛 Troubleshooting

### Issue: Port 3000 Already in Use

```bash
# Find process using port 3000
lsof -i :3000

# Kill the process
kill -9 <PID>

# Or use a different port in docker-compose.yml
ports:
  - "8080:3000"
```

### Issue: Docker Build Fails

```bash
# Clean Docker cache
docker system prune -a

# Rebuild without cache
docker-compose build --no-cache
```

### Issue: Tests Fail in Pipeline

```bash
# Run tests locally first
cd app
npm install
npm test

# Check test output for specific failures
```

### Issue: Health Check Fails

```bash
# Check container logs
docker-compose logs hello-world-app

# Check if container is running
docker-compose ps

# Manually test health endpoint
curl -v http://localhost:3000/health

# Try accessing from inside container
docker exec hello-world-app curl http://localhost:3000/health
```

### Issue: Jenkins Cannot Access Docker

```bash
# Add Jenkins user to docker group
sudo usermod -aG docker jenkins

# Restart Jenkins
sudo systemctl restart jenkins
```

## 📊 Pipeline Output Example

When the pipeline runs successfully, you'll see:

```
✓✓✓ PIPELINE SUCCESSFUL ✓✓✓
Application is deployed and healthy!
Access it at: http://localhost:3000

Stage View:
[✓] Checkout (5s)
[✓] Install Dependencies (45s)
[✓] Run Tests (15s)
[✓] Build (30s)
[✓] Package Docker Image (60s)
[✓] Deploy with Docker Compose (15s)
[✓] Health Check (10s)

Total Duration: ~3 minutes
```

## 🎓 Learning Objectives

This project demonstrates:
- ✅ React application development
- ✅ Unit testing with Jest
- ✅ Docker containerization
- ✅ Multi-stage Docker builds
- ✅ Docker Compose orchestration
- ✅ Jenkins declarative pipeline
- ✅ CI/CD best practices
- ✅ Health check implementation
- ✅ Automated deployment

## 📝 Notes

- The health check endpoint is crucial for production monitoring
- The pipeline is designed to fail fast if any stage encounters errors
- Docker multi-stage builds reduce final image size
- All stages include proper logging for debugging

## 🤝 Contributing

Feel free to enhance this pipeline with:
- Additional test coverage
- Security scanning
- Performance testing
- Integration tests
- Deployment to cloud platforms

## 📄 License

This is a demo project for educational purposes.

---

**Happy Building! 🚀**
