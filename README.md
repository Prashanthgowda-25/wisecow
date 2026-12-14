
# Wisecow Application – DevOps Deployment Project

## 1. Project Overview

This project demonstrates containerization and deployment of the Wisecow application using Docker and Kubernetes. It also includes automated CI/CD using GitHub Actions, HTTPS/TLS configuration, and Bash-based health monitoring.

## 2. Technologies Used

- Linux
- Git and GitHub
- Docker
- Docker Hub
- Kubernetes
- AWS EC2
- GitHub Actions
- Bash Scripting
- NGINX
- OpenSSL
- kubectl

## 3. Docker Containerization

A Dockerfile is created to containerize the Wisecow application with its required dependencies.

Docker Hub image:

`prashanthgowda1/wisecow:v2`

Build and run:

```bash
docker build -t prashanthgowda1/wisecow:v2 .
docker run -d -p 4499:4499 prashanthgowda1/wisecow:v2
```

## 4. Kubernetes Deployment

The application is deployed using a Kubernetes Deployment with one replica.

Manifest: `k8s/wisecow.yaml`

Kubernetes resources:

- Deployment: `wisecow`
- Service: `wisecow-service`
- Service type: NodePort
- Application port: 4499
- NodePort: 30499

Apply the manifest:

```bash
kubectl apply -f k8s/wisecow.yaml
```

Verify:

```bash
kubectl get deployments
kubectl get pods -o wide
kubectl get services
```

## 5. GitHub Actions CI/CD Pipeline

Workflow: `.github/workflows/ci-cd.yaml`

The pipeline is triggered whenever code is pushed to the `main` branch.

### Build and Push Stage

- Checks out the repository.
- Sets up Docker Buildx.
- Authenticates with Docker Hub using GitHub Secrets.
- Builds the Docker image.
- Pushes the `latest` and Git commit SHA tags to Docker Hub.

### Deployment Stage

- Runs on a self-hosted GitHub Actions runner.
- Updates the Kubernetes Deployment with the newly built image.
- Checks the rollout status.

### Required GitHub Secrets

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

## 6. HTTPS/TLS Configuration

HTTPS is implemented using an NGINX reverse proxy inside Kubernetes.

Components configured:

- Self-signed TLS certificate generated using OpenSSL.
- Kubernetes TLS Secret: `wisecow-tls`.
- ConfigMap: `nginx-config`.
- NGINX Deployment: `wisecow-nginx`.
- HTTPS Service: `wisecow-https`.
- HTTPS NodePort: `31495`.

NGINX listens on port 443 and forwards incoming HTTPS requests to the internal `wisecow-service` on port 4499.

Access the application:

`https://<WORKER_PUBLIC_IP>:31495`

The certificate is self-signed. Browsers will display a certificate trust warning. This implementation provides HTTPS encryption but does not provide a publicly trusted certificate.

## 7. Bash Health Monitoring Scripts

Scripts are available in the `scripts/` directory.

### System Health Monitoring

File: `scripts/system_health.sh`

Monitors:

- CPU utilization.
- Memory utilization.
- Disk utilization.
- Process count.
- Threshold-based alerts.

Run:

```bash
chmod +x scripts/system_health.sh
./scripts/system_health.sh
```

### Application Health Checker

File: `scripts/app_health.sh`

Checks application availability using curl and the HTTP response status code.

- HTTP 200: Application UP.
- Other response codes or connection failures: Application DOWN.

Run:

```bash
chmod +x scripts/app_health.sh
./scripts/app_health.sh
```

## 8. Project Repository Structure

```text
wisecow/
├── .github/
│   └── workflows/
│       └── ci-cd.yaml
├── k8s/
│   └── wisecow.yaml
├── scripts/
│   ├── app_health.sh
│   └── system_health.sh
├── Dockerfile
├── LICENSE
└── README.md
```

## 9. Verification

The following were tested during implementation:

- Docker image build and execution.
- Kubernetes Deployment and Service.
- Application response through the Kubernetes NodePort.
- GitHub Actions image build and push.
- Automated Kubernetes rollout through the self-hosted runner.
- HTTPS access through NGINX.
- System health monitoring script execution.
- Application health check returning HTTP 200.

## 10. Author

**Prashanth B N**

GitHub: https://github.com/Prashanthgowda-25
