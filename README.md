# DevOps CI/CD Project

## Project Overview

This project demonstrates a complete DevOps CI/CD pipeline implementation using:

- GitHub
- Docker
- Docker Compose
- Bash Scripting
- Jenkins
- Docker Hub
- AWS EC2
- Prometheus
- Uptime Kuma

---

# Application Details

Application Repository:

https://github.com/sriram-R-krishnan/devops-build

The application is deployed on Port 80 using Docker containers.

---

# Tech Stack

| Tool | Purpose |
|---|---|
| GitHub | Version Control |
| Docker | Containerization |
| Docker Compose | Container Orchestration |
| Jenkins | CI/CD Automation |
| Docker Hub | Image Repository |
| AWS EC2 | Hosting |
| Prometheus | Monitoring |
| Uptime Kuma | Health Check Monitoring |

---

# Project Structure

```bash
devops-build/
│
├── Dockerfile
├── docker-compose.yml
├── build.sh
├── deploy.sh
├── Jenkinsfile
├── .gitignore
├── .dockerignore
├── screenshots/
└── dist/
```

---

# AWS Setup

## EC2 Configuration

| Setting | Value |
|---|---|
| Instance Type | t2.micro |
| AMI | Amazon Linux 2 |
| Storage | 20 GB |

## Security Group Rules

| Type | Port | Access |
|---|---|---|
| SSH | 22 | My IP |
| HTTP | 80 | Anywhere |
| Jenkins | 8080 | My IP |
| Prometheus | 9090 | My IP |
| Uptime Kuma | 3001 | My IP |

---

# Installations

## Install Git

```bash
sudo yum update -y
sudo yum install git -y
```

## Install Docker

```bash
sudo yum install docker -y

sudo systemctl start docker
sudo systemctl enable docker

sudo usermod -aG docker ec2-user
```

## Install Docker Compose

```bash
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" \
-o /usr/local/bin/docker-compose

sudo chmod +x /usr/local/bin/docker-compose
```

## Install Java

```bash
sudo yum install java-17-amazon-corretto -y
```

## Install Jenkins

```bash
sudo wget -O /etc/yum.repos.d/jenkins.repo \
https://pkg.jenkins.io/redhat-stable/jenkins.repo

sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

sudo yum install jenkins -y

sudo systemctl start jenkins
sudo systemctl enable jenkins
```

---

# Clone Repository

```bash
git clone https://github.com/sriram-R-krishnan/devops-build.git

cd devops-build
```

---

# Docker Configuration

## Dockerfile

```dockerfile
FROM node:20-alpine

WORKDIR /app

COPY . .

RUN npm install -g serve

EXPOSE 80

CMD ["serve", "-s", "dist", "-l", "80"]
```

---

# Docker Compose

## docker-compose.yml

```yaml
version: '3'

services:
  app:
    image: devops-app
    container_name: devops-container
    ports:
      - "80:80"
    restart: always
```

---

# Bash Scripts

## build.sh

```bash
#!/bin/bash

IMAGE_NAME=devops-app

docker build -t $IMAGE_NAME .
```

## deploy.sh

```bash
#!/bin/bash

docker stop devops-container || true
docker rm devops-container || true

docker run -d \
--name devops-container \
-p 80:80 \
devops-app
```

---

# GitHub Configuration

## Create Branches

```bash
git checkout -b dev
git push -u origin dev

git checkout -b master
git push -u origin master
```

## .gitignore

```gitignore
node_modules
.env
```

## .dockerignore

```dockerignore
node_modules
.git
```

---

# Docker Hub Configuration

Create two repositories:

| Repository | Visibility |
|---|---|
| dev | Public |
| prod | Private |

## Login to Docker Hub

```bash
docker login
```

## Push Image

```bash
docker tag devops-app USERNAME/dev:latest

docker push USERNAME/dev:latest
```

---

# Jenkins Pipeline

## Required Plugins

- Docker Pipeline
- GitHub Integration
- Pipeline
- SSH Agent

---

# Jenkinsfile

```groovy
pipeline {
    agent any

    environment {
        IMAGE_NAME = "YOUR_DOCKERHUB_USERNAME/dev"
    }

    stages {

        stage('Clone') {
            steps {
                git branch: 'dev',
                url: 'YOUR_GITHUB_REPO_URL'
            }
        }

        stage('Build Image') {
            steps {
                sh 'docker build -t $IMAGE_NAME .'
            }
        }

        stage('Docker Login') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'USER',
                    passwordVariable: 'PASS'
                )]) {

                    sh 'echo $PASS | docker login -u $USER --password-stdin'
                }
            }
        }

        stage('Push Image') {
            steps {
                sh 'docker push $IMAGE_NAME'
            }
        }

        stage('Deploy') {
            steps {
                sh './deploy.sh'
            }
        }
    }
}
```

---

# GitHub Webhook

## Payload URL

```text
http://YOUR_PUBLIC_IP:8080/github-webhook/
```

## Content Type

```text
application/json
```

---

# Monitoring Setup

## Install Prometheus

```bash
cd /opt

sudo wget https://github.com/prometheus/prometheus/releases/download/v2.51.2/prometheus-2.51.2.linux-amd64.tar.gz

sudo tar -xvf prometheus-2.51.2.linux-amd64.tar.gz

cd prometheus-2.51.2.linux-amd64

./prometheus
```

Access:

```text
http://YOUR_PUBLIC_IP:9090
```

---

# Install Uptime Kuma

```bash
docker run -d \
--restart=always \
-p 3001:3001 \
--name uptime-kuma \
louislam/uptime-kuma
```

Access:

```text
http://YOUR_PUBLIC_IP:3001
```

---

# Monitoring Configuration

Add HTTP Monitor:

| Setting | Value |
|---|---|
| URL | http://YOUR_PUBLIC_IP |
| Interval | 60 Seconds |

Configure notifications:

- Email
- Slack
- Telegram
- Discord

---

# Screenshots Required

Upload screenshots of:

- Jenkins login page
- Jenkins pipeline configuration
- Jenkins build logs
- EC2 console
- Security Group configuration
- Docker Hub repositories
- Running application
- Monitoring dashboard

---

# Final Submission

## GitHub Repository

```text
https://github.com/USERNAME/devops-project
```

## Application URL

```text
http://YOUR_PUBLIC_IP
```

## Docker Images

```text
USERNAME/dev
USERNAME/prod
```

---

# Validation Checklist

- [x] Application accessible on Port 80
- [x] Docker image builds successfully
- [x] Docker Compose working
- [x] Jenkins pipeline working
- [x] GitHub webhook configured
- [x] Docker images pushed successfully
- [x] Monitoring configured
- [x] Notifications enabled
- [x] Screenshots uploaded

---

# Author

DevOps CI/CD Project Submission
