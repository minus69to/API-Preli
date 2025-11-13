# 📸 Screenshot Guide for Assignment Submission

## Required Deliverables

According to the assignment requirements, you need:
1. ✅ Screenshot of successful pipeline run showing: **Build → Deploy → Health OK**
2. ✅ Console output showing the complete pipeline execution

## What to Capture

### 1. Terminal Output (MUST - Already Saved!)

The complete pipeline execution output has been saved to `pipeline-output.log` which shows:
- ✓ Docker build process (BUILD stage)
- ✓ Container deployment (DEPLOY stage)
- ✓ Health check verification (HEALTH OK)

**File**: `pipeline-output.log` in your repository

### 2. Screenshots to Take

#### Screenshot 1: Running Application (Homepage)
**Steps**:
1. Open browser
2. Navigate to: `http://localhost:3000`
3. Take screenshot showing:
   - The "Hello World! 🚀" heading
   - Purple gradient background
   - "Welcome to the CI/CD Pipeline Demo" message
   - Health endpoint information displayed

**What this demonstrates**: Application is successfully deployed and accessible

---

#### Screenshot 2: Health Endpoint Response
**Steps**:
1. Open browser
2. Navigate to: `http://localhost:3000/health`
3. Take screenshot showing the JSON response:
```json
{
  "status": "OK",
  "timestamp": "2025-11-13T...",
  "uptime": 112.34...,
  "message": "Application is healthy"
}
```

**What this demonstrates**: Health check endpoint is working correctly

---

#### Screenshot 3: Terminal - Health Check Script Output
**Steps**:
1. Open terminal in `/home/smt/Desktop/API/`
2. Run: `./healthcheck.sh`
3. Take screenshot showing:
   - ✓ Health check passed!
   - ✓ Status Code: 200
   - ✓ Response with JSON data
   - "Application is healthy and running!" message

**What this demonstrates**: Automated health verification is working

---

#### Screenshot 4: Docker Container Status
**Steps**:
1. Open terminal in `/home/smt/Desktop/API/`
2. Run: `docker compose ps`
3. Take screenshot showing:
   - Container name: `hello-world-app`
   - Status: `Up` and `(healthy)`
   - Ports: `0.0.0.0:3000->3000/tcp`

**What this demonstrates**: Container is deployed and running healthy

---

#### Screenshot 5 (BONUS): Complete Pipeline Execution
**Steps**:
1. Stop current containers: `docker compose down`
2. Clear terminal
3. Run: `docker compose up --build`
4. Take screenshot showing:
   - Build process stages
   - Container starting
   - Application logs
   - Healthy status

**What this demonstrates**: Full pipeline from build to deployment

---

## Alternative: Use the Log File

Instead of taking screenshots of terminal output, you can simply reference the **`pipeline-output.log`** file in your repository, which contains:

✓ Complete build output  
✓ Deployment steps  
✓ Health check results  
✓ All status confirmations  

This file serves as **console output proof** that the pipeline executed successfully.

---

## Quick Commands for Screenshots

Run these commands to generate fresh output for screenshots:

### Check Current Status
```bash
cd /home/smt/Desktop/API
docker compose ps
./healthcheck.sh
curl http://localhost:3000/health | jq
```

### Full Pipeline Run (for screenshots)
```bash
# Stop current containers
docker compose down

# Run full pipeline with visible output
docker compose up --build

# In another terminal, check health
./healthcheck.sh
```

### View Logs
```bash
# Container logs
docker compose logs hello-world-app

# Follow logs in real-time
docker compose logs -f
```

---

## Screenshot Checklist

Create a folder with these screenshots:

- [ ] `1-application-homepage.png` - Browser showing app at localhost:3000
- [ ] `2-health-endpoint.png` - Browser showing /health JSON response
- [ ] `3-health-check-script.png` - Terminal with ./healthcheck.sh output
- [ ] `4-container-status.png` - Terminal with docker compose ps
- [ ] `5-pipeline-execution.png` (Optional) - Full docker compose up output
- [ ] `pipeline-output.log` - Complete console output (already in repo)

---

## What Each Screenshot Proves

| Screenshot | Proves Requirement |
|------------|-------------------|
| Application Homepage | ✓ App deployed successfully |
| Health Endpoint | ✓ Health check endpoint working |
| Health Script Output | ✓ Automated verification works |
| Container Status | ✓ Container running and healthy |
| Pipeline Log | ✓ Build → Deploy → Health OK |

---

## Submission Package

Your GitHub repo already contains:
- ✅ All source code
- ✅ Jenkinsfile (declarative pipeline)
- ✅ Dockerfile (multi-stage build)
- ✅ docker-compose.yml
- ✅ healthcheck.sh
- ✅ Complete documentation
- ✅ Pipeline output log

**Just add screenshots and you're done!**

---

## Current Application Status

Right now, your application is:
- ✅ **RUNNING** at http://localhost:3000
- ✅ **HEALTHY** - passing health checks
- ✅ **DEPLOYED** via Docker Compose
- ✅ **READY** for screenshots

---

## Tips for Good Screenshots

1. **Clear terminal**: Use `clear` command before running commands
2. **Full output**: Make sure complete output is visible
3. **Readable text**: Zoom if necessary
4. **Highlight success**: Show green checkmarks ✓ and OK statuses
5. **Include URLs**: Show the address bar in browser screenshots

---

**You're all set! Just take the screenshots and your submission is complete.** 🎉
