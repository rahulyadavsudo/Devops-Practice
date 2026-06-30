# Three-Tier DevOps Practice App

This workspace contains a minimal three-tier application:
- Frontend: static UI served by Nginx
- Backend: Node.js/Express API
- Database: PostgreSQL

## Local practice flow

1. Build and run with Docker Compose:
   docker compose up --build

2. Open the app:
   - Frontend: http://localhost:8080
   - Backend health: http://localhost:3001/healthz

3. Practice Kubernetes locally with Kind:
   - Build images for Kind
   - Apply manifests:
     kubectl apply -f k8s/

4. Add CI/CD:
   - GitHub Actions builds images on push
   - Argo CD can sync the app from Git

5. Add observability:
   - Prometheus: http://localhost:9090
   - Grafana: http://localhost:30300

## Suggested learning order
- Docker basics
- Docker Compose
- Kubernetes resources: Deployment, Service, PVC, Secret
- GitHub Actions CI
- Argo CD sync and rollout
- Prometheus and Grafana monitoring
