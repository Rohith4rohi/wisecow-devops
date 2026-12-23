# Cow wisdom web server

## Prerequisites

```
sudo apt install fortune-mod cowsay -y
```

## How to use?

1. Run `./wisecow.sh`
2. Point the browser to server port (default 4499)

## What to expect?
![wisecow](https://github.com/nyrahul/wisecow/assets/9133227/8d6bfde3-4a5a-480e-8d55-3fef60300d98)

# Problem Statement
Deploy the wisecow application as a k8s app

## Requirement
1. Create Dockerfile for the image and corresponding k8s manifest to deploy in k8s env. The wisecow service should be exposed as k8s service.
2. Github action for creating new image when changes are made to this repo
3. [Challenge goal]: Enable secure TLS communication for the wisecow app.

## Expected Artifacts
1. Github repo containing the app with corresponding dockerfile, k8s manifest, any other artifacts needed.
2. Github repo with corresponding github action.
3. Github repo should be kept private and the access should be enabled for following github IDs: nyrahul
# Wisecow – Docker, Kubernetes & CI/CD Deployment

## Project Overview

This project demonstrates containerization and automated deployment of the Wisecow application using Docker, Kubernetes (K3s), GitHub Actions, and AWS EC2.

It also includes two Bash scripts for system and application health monitoring.

## Technologies Used

- AWS EC2 – Cloud server
- Docker – Containerization
- Docker Hub – Image registry
- Kubernetes (K3s) – Container orchestration
- GitHub Actions – CI/CD automation
- Bash – Monitoring scripts
- Traefik Ingress – Application routing and HTTPS

## Architecture

Developer → GitHub → GitHub Actions → Docker Hub → Self-hosted Runner → Kubernetes → Wisecow Application

## 1. Docker Setup

Build the Docker image:

```bash
docker build -t wisecow:v1 .
```

Run the container:

```bash
docker run -d --name wisecow-app -p 4499:4499 wisecow:v1
```

## 2. Kubernetes Deployment

Apply the Kubernetes manifests:

```bash
sudo k3s kubectl apply -f k8s/deployment.yaml
sudo k3s kubectl apply -f k8s/service.yaml
sudo k3s kubectl apply -f k8s/ingress.yaml
```

Check deployment:

```bash
sudo k3s kubectl get deployments
sudo k3s kubectl get pods
sudo k3s kubectl get services
```

## 3. HTTPS Configuration

The application is exposed through Traefik Ingress using a Kubernetes TLS secret.

A self-signed certificate is used for this assessment.

Browsers will display a certificate warning because the certificate is not issued by a trusted certificate authority and does not match the public IP address.

## 4. CI/CD Pipeline

GitHub Actions automatically:

1. Checks out the source code.
2. Builds the Docker image.
3. Pushes the image to Docker Hub.
4. Uses an EC2 self-hosted runner.
5. Updates the Kubernetes deployment.
6. Verifies the Kubernetes rollout.

### GitHub Repository Secrets

Configure these repository secrets:

- DOCKERHUB_USERNAME
- DOCKERHUB_TOKEN

## 5. Bash Monitoring Scripts

### System Health Monitoring

File: `scripts/system_health.sh`

Monitors:
- CPU usage
- Memory usage
- Disk usage
- Running processes

Execute:

```bash
./scripts/system_health.sh
```

Log file: `~/system_health.log`

### Application Health Checker

File: `scripts/app_health_check.sh`

Checks application availability and HTTP status codes.

Execute:

```bash
./scripts/app_health_check.sh https://localhost
```

Test an unavailable endpoint:

```bash
./scripts/app_health_check.sh http://localhost:9999
```

Log file: `~/app_health.log`

## 6. Repository Structure

```text
wisecow/
├── .github/
│   └── workflows/
│       └── deploy.yml
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── ingress.yaml
├── scripts/
│   ├── system_health.sh
│   └── app_health_check.sh
├── tls/
├── Dockerfile
├── .gitignore
└── README.md
```

TLS private keys and certificates are excluded from Git using `.gitignore`.

## 7. Project Outcome

Successfully containerized and deployed Wisecow on Kubernetes using AWS EC2, configured automated CI/CD using GitHub Actions, enabled HTTPS with a self-signed certificate, and developed Bash scripts for system and application health monitoring.
