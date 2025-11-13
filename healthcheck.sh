#!/bin/bash

# Health check script for the Hello World React App
# This script verifies that the application is running and healthy

set -e

# Configuration
HOST="${HOST:-localhost}"
PORT="${PORT:-3000}"
HEALTH_ENDPOINT="${HEALTH_ENDPOINT:-/health}"
MAX_RETRIES="${MAX_RETRIES:-5}"
RETRY_DELAY="${RETRY_DELAY:-5}"

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================"
echo "Health Check Script"
echo "========================================"
echo "Target: http://${HOST}:${PORT}${HEALTH_ENDPOINT}"
echo "Max Retries: ${MAX_RETRIES}"
echo "Retry Delay: ${RETRY_DELAY}s"
echo "========================================"

# Function to check health
check_health() {
    local retry_count=0
    
    while [ $retry_count -lt $MAX_RETRIES ]; do
        retry_count=$((retry_count + 1))
        echo -e "${YELLOW}Attempt ${retry_count}/${MAX_RETRIES}...${NC}"
        
        # Make HTTP request to health endpoint
        response=$(curl -s -o /dev/null -w "%{http_code}" "http://${HOST}:${PORT}${HEALTH_ENDPOINT}" 2>/dev/null || echo "000")
        
        if [ "$response" = "200" ]; then
            echo -e "${GREEN}✓ Health check passed!${NC}"
            echo -e "${GREEN}✓ Status Code: ${response}${NC}"
            
            # Get and display full health response
            health_data=$(curl -s "http://${HOST}:${PORT}${HEALTH_ENDPOINT}" 2>/dev/null)
            echo -e "${GREEN}✓ Response: ${health_data}${NC}"
            echo "========================================"
            echo -e "${GREEN}Application is healthy and running!${NC}"
            echo "========================================"
            return 0
        else
            echo -e "${RED}✗ Health check failed. Status Code: ${response}${NC}"
            
            if [ $retry_count -lt $MAX_RETRIES ]; then
                echo -e "${YELLOW}Waiting ${RETRY_DELAY} seconds before retry...${NC}"
                sleep $RETRY_DELAY
            fi
        fi
    done
    
    echo "========================================"
    echo -e "${RED}Health check failed after ${MAX_RETRIES} attempts!${NC}"
    echo "========================================"
    return 1
}

# Run health check
check_health

# Exit with appropriate code
if [ $? -eq 0 ]; then
    exit 0
else
    exit 1
fi
