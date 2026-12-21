# Junior DevOps End-to-End Pipeline Project

## Tech Stack & Architecture
- **App:** Node.js & Express with `/health` check endpoint
- **Containerization:** Docker (`node:20-alpine`)
- **CI/CD:** GitHub Actions automated build & push to Docker Hub
- **Orchestration:** Kubernetes (Minikube) with 2 replicas & Liveness Probes
- **Monitoring:** Prometheus & Grafana via Helm (`kube-prometheus-stack`)
