pipeline {
    agent any
    
    environment {
        // Application configuration
        APP_NAME = 'hello-world-react'
        DOCKER_IMAGE = "${APP_NAME}:latest"
        CONTAINER_NAME = 'hello-world-app'
        APP_PORT = '3000'
        
        // Docker configuration
        COMPOSE_PROJECT_NAME = "${APP_NAME}"
    }
    
    options {
        // Keep only last 10 builds
        buildDiscarder(logRotator(numToKeepStr: '10'))
        // Add timestamps to console output
        timestamps()
        // Timeout for the entire pipeline
        timeout(time: 30, unit: 'MINUTES')
    }
    
    stages {
        stage('Checkout') {
            steps {
                echo '========================================='
                echo 'Stage 1: Checkout Source Code'
                echo '========================================='
                checkout scm
                sh 'git rev-parse --short HEAD > .git/commit-id'
                script {
                    env.GIT_COMMIT_SHORT = readFile('.git/commit-id').trim()
                }
                echo "Building commit: ${env.GIT_COMMIT_SHORT}"
            }
        }
        
        stage('Install Dependencies') {
            steps {
                echo '========================================='
                echo 'Stage 2: Install Dependencies'
                echo '========================================='
                dir('app') {
                    sh '''
                        echo "Installing npm dependencies..."
                        npm install
                        echo "Dependencies installed successfully!"
                    '''
                }
            }
        }
        
        stage('Run Tests') {
            steps {
                echo '========================================='
                echo 'Stage 3: Run Unit Tests'
                echo '========================================='
                dir('app') {
                    sh '''
                        echo "Running unit tests..."
                        npm test
                        echo "All tests passed!"
                    '''
                }
            }
            post {
                always {
                    echo 'Test stage completed'
                }
                success {
                    echo '✓ All tests passed successfully!'
                }
                failure {
                    echo '✗ Tests failed!'
                }
            }
        }
        
        stage('Build') {
            steps {
                echo '========================================='
                echo 'Stage 4: Build React Application'
                echo '========================================='
                dir('app') {
                    sh '''
                        echo "Building React application..."
                        npm run build
                        echo "Build completed successfully!"
                        ls -la build/
                    '''
                }
            }
        }
        
        stage('Package Docker Image') {
            steps {
                echo '========================================='
                echo 'Stage 5: Package as Docker Image'
                echo '========================================='
                script {
                    sh '''
                        echo "Building Docker image..."
                        docker build -t ${DOCKER_IMAGE} .
                        echo "Docker image built successfully!"
                        docker images | grep ${APP_NAME}
                    '''
                }
            }
            post {
                success {
                    echo '✓ Docker image created successfully!'
                }
                failure {
                    echo '✗ Docker image build failed!'
                }
            }
        }
        
        stage('Deploy with Docker Compose') {
            steps {
                echo '========================================='
                echo 'Stage 6: Deploy with Docker Compose'
                echo '========================================='
                script {
                    sh '''
                        echo "Stopping existing containers..."
                        docker-compose down || true
                        
                        echo "Starting application with Docker Compose..."
                        docker-compose up -d
                        
                        echo "Waiting for container to be ready..."
                        sleep 10
                        
                        echo "Checking container status..."
                        docker-compose ps
                    '''
                }
            }
            post {
                success {
                    echo '✓ Application deployed successfully!'
                }
                failure {
                    echo '✗ Deployment failed!'
                    sh 'docker-compose logs'
                }
            }
        }
        
        stage('Health Check') {
            steps {
                echo '========================================='
                echo 'Stage 7: Verify Application Health'
                echo '========================================='
                script {
                    sh '''
                        echo "Running health check script..."
                        chmod +x healthcheck.sh
                        ./healthcheck.sh
                    '''
                }
            }
            post {
                success {
                    echo '✓ Health check passed! Application is running correctly!'
                }
                failure {
                    echo '✗ Health check failed!'
                    sh '''
                        echo "Container logs:"
                        docker-compose logs
                        echo "Container status:"
                        docker-compose ps
                    '''
                }
            }
        }
        
        stage('Display Application Info') {
            steps {
                echo '========================================='
                echo 'Deployment Information'
                echo '========================================='
                script {
                    sh '''
                        echo "Application is now running!"
                        echo "Access the application at: http://localhost:${APP_PORT}"
                        echo "Health endpoint: http://localhost:${APP_PORT}/health"
                        echo ""
                        echo "Container Details:"
                        docker-compose ps
                        echo ""
                        echo "Testing health endpoint:"
                        curl -s http://localhost:${APP_PORT}/health | jq . || curl -s http://localhost:${APP_PORT}/health
                    '''
                }
            }
        }
    }
    
    post {
        always {
            echo '========================================='
            echo 'Pipeline Execution Completed'
            echo '========================================='
        }
        success {
            echo '✓✓✓ PIPELINE SUCCESSFUL ✓✓✓'
            echo 'Application is deployed and healthy!'
            echo "Access it at: http://localhost:${APP_PORT}"
        }
        failure {
            echo '✗✗✗ PIPELINE FAILED ✗✗✗'
            echo 'Cleaning up failed deployment...'
            sh 'docker-compose down || true'
        }
        cleanup {
            echo 'Performing cleanup tasks...'
            // Clean up workspace if needed
            // cleanWs()
        }
    }
}
