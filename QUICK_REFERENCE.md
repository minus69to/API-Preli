# 🚀 Quick Reference Card

## Essential Commands

### 🏃 Quick Start (Pick One)

```bash
# Option 1: Docker Compose (Recommended)
docker-compose up --build -d
./healthcheck.sh

# Option 2: Simulate Full Pipeline
./run-pipeline-local.sh

# Option 3: Manual Steps
cd app && npm install && npm test && npm run build && cd ..
docker build -t hello-world-react:latest .
docker-compose up -d
./healthcheck.sh
```

### 🔍 Check Status

```bash
# Container status
docker-compose ps

# View logs
docker-compose logs -f

# Health check
curl http://localhost:3000/health

# Or use the script
./healthcheck.sh
```

### 🌐 Access Points

- **Application**: http://localhost:3000
- **Health Endpoint**: http://localhost:3000/health

### 🛑 Stop Application

```bash
docker-compose down
```

### 🧹 Clean Everything

```bash
# Stop and remove containers
docker-compose down

# Remove Docker image
docker rmi hello-world-react:latest

# Clean all Docker resources (careful!)
docker system prune -a
```

---

## 📁 File Reference

| File | Purpose |
|------|---------|
| `Jenkinsfile` | Declarative CI/CD pipeline (7 stages) |
| `Dockerfile` | Multi-stage container build |
| `docker-compose.yml` | Container orchestration |
| `healthcheck.sh` | Health verification script |
| `run-pipeline-local.sh` | Local pipeline simulator |
| `app/src/App.js` | React main component |
| `app/src/App.test.js` | Unit tests |
| `app/server.js` | Express server with /health |
| `README.md` | Full documentation |

---

## 🔧 Troubleshooting Quick Fixes

```bash
# Port 3000 in use?
docker-compose down
sudo lsof -ti:3000 | xargs kill -9

# Docker build failing?
docker system prune -a
docker-compose build --no-cache

# Health check failing?
docker-compose logs hello-world-app
docker-compose restart

# Start fresh
docker-compose down
docker rmi hello-world-react:latest
docker-compose up --build -d
```

---

## 📊 Pipeline Stages Overview

1. ✅ **Checkout** → Get source code
2. ✅ **Install Dependencies** → npm ci
3. ✅ **Run Tests** → npm test (4 tests)
4. ✅ **Build** → npm run build (production)
5. ✅ **Package** → docker build
6. ✅ **Deploy** → docker-compose up
7. ✅ **Health Check** → verify /health endpoint

---

## 🎯 What This Demonstrates

✓ React 18 application  
✓ Jest unit testing  
✓ Docker containerization  
✓ Multi-stage builds  
✓ Docker Compose orchestration  
✓ Jenkins declarative pipeline  
✓ Health check monitoring  
✓ CI/CD automation  
✓ Production-ready patterns  

---

## 📝 Jenkins Setup (3 Steps)

1. **Create Pipeline Job** in Jenkins
2. **Configure SCM**: Point to this Git repo
3. **Run**: Jenkins finds `Jenkinsfile` automatically

---

## 🧪 Testing Commands

```bash
# Run unit tests
cd app && npm test

# Build application
cd app && npm run build

# Test health endpoint
curl http://localhost:3000/health | jq

# Run automated health check
./healthcheck.sh
```

---

## 💡 Key Features

- **Zero manual steps** - Fully automated
- **Fail-fast** - Stops at first error  
- **Retry logic** - Health checks retry 5 times
- **Multi-stage build** - Optimized image size
- **Health monitoring** - /health endpoint
- **Complete logging** - Every stage outputs details

---

## 📦 Deliverables Checklist

- [x] React Hello World app
- [x] Unit tests (4 tests)
- [x] Health endpoint (/health)
- [x] Dockerfile (multi-stage)
- [x] docker-compose.yml
- [x] Jenkinsfile (declarative, 7 stages)
- [x] healthcheck.sh (with retries)
- [x] Complete documentation
- [x] Bonus: Docker-in-Docker guide

---

## 🎬 For Demo/Presentation

**1-Minute Pitch:**
"Complete CI/CD pipeline with React app, automated testing, Docker packaging, orchestrated deployment, and health verification. Declarative Jenkinsfile with 7 stages from code checkout to production deployment with automated health checks."

**Show:**
1. `cat Jenkinsfile` - Show pipeline stages
2. `./run-pipeline-local.sh` - Run it live
3. Open browser to localhost:3000
4. `curl localhost:3000/health` - Show monitoring

**Time: 5-7 minutes total**

---

## 🚨 Pre-Demo Checklist

- [ ] Docker running: `docker --version`
- [ ] Port 3000 free: `lsof -i:3000`
- [ ] Scripts executable: `chmod +x *.sh`
- [ ] No old containers: `docker-compose down`
- [ ] Browser ready for localhost:3000

---

**Everything you need on one page! 📄**
