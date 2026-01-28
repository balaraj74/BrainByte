# 🚀 BrainByte Deployment Guide

## Deployment Architecture

```
┌────────────────────────────────────────────────────────────┐
│                    CDN (CloudFront)                        │
└────────────────────────────────────────────────────────────┘
                           │
┌────────────────────────────────────────────────────────────┐
│              Load Balancer (ALB/NLB)                       │
└────────────────────────────────────────────────────────────┘
                           │
┌────────────────────────────────────────────────────────────┐
│              Kubernetes Cluster (EKS/GKE)                  │
│  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────────────┐   │
│  │ API Pods│ │ API Pods│ │ AI Pods │ │ Worker Pods     │   │
│  │ (x3-10) │ │ (x3-10) │ │ (x2-5)  │ │ (x2-5)          │   │
│  └─────────┘ └─────────┘ └─────────┘ └─────────────────┘   │
└────────────────────────────────────────────────────────────┘
                           │
┌────────────────────────────────────────────────────────────┐
│                     Data Layer                             │
│  ┌─────────────┐ ┌─────────────┐ ┌─────────────────────┐   │
│  │ RDS (PG)    │ │ ElastiCache │ │ S3 (Encrypted)      │   │
│  │ Multi-AZ    │ │ (Redis)     │ │                     │   │
│  └─────────────┘ └─────────────┘ └─────────────────────┘   │
└────────────────────────────────────────────────────────────┘
```

## Environment Setup

### Prerequisites
- AWS Account with appropriate IAM roles
- Terraform 1.5+
- kubectl configured
- Docker

### Infrastructure (Terraform)

```hcl
# infrastructure/terraform/main.tf

module "vpc" {
  source = "./modules/vpc"
  cidr_block = "10.0.0.0/16"
  availability_zones = ["ap-south-1a", "ap-south-1b"]
}

module "eks" {
  source = "./modules/eks"
  cluster_name = "brainbyte-prod"
  node_groups = {
    api = { instance_types = ["t3.medium"], min_size = 3, max_size = 10 }
    ai  = { instance_types = ["c5.xlarge"], min_size = 2, max_size = 5 }
  }
}

module "rds" {
  source = "./modules/rds"
  engine = "postgres"
  engine_version = "15"
  instance_class = "db.r6g.large"
  multi_az = true
  storage_encrypted = true
}

module "elasticache" {
  source = "./modules/elasticache"
  engine = "redis"
  node_type = "cache.r6g.large"
  num_cache_nodes = 2
}
```

## CI/CD Pipeline

```yaml
# .github/workflows/deploy.yml
name: Deploy BrainByte

on:
  push:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Run Tests
        run: |
          cd backend && pytest --cov
          cd ../mobile && flutter test

  build:
    needs: test
    runs-on: ubuntu-latest
    steps:
      - name: Build Docker Images
        run: |
          docker build -t brainbyte-api ./backend
          docker build -t brainbyte-ai ./ai-engine

      - name: Push to ECR
        run: |
          aws ecr get-login-password | docker login --username AWS --password-stdin $ECR_URL
          docker push $ECR_URL/brainbyte-api:$GITHUB_SHA
          docker push $ECR_URL/brainbyte-ai:$GITHUB_SHA

  deploy:
    needs: build
    runs-on: ubuntu-latest
    steps:
      - name: Deploy to EKS
        run: |
          kubectl set image deployment/api api=$ECR_URL/brainbyte-api:$GITHUB_SHA
          kubectl set image deployment/ai ai=$ECR_URL/brainbyte-ai:$GITHUB_SHA
          kubectl rollout status deployment/api
```

## Kubernetes Manifests

```yaml
# infrastructure/kubernetes/api-deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: brainbyte-api
spec:
  replicas: 3
  selector:
    matchLabels:
      app: brainbyte-api
  template:
    spec:
      containers:
      - name: api
        image: brainbyte-api:latest
        ports:
        - containerPort: 8000
        resources:
          requests:
            memory: "512Mi"
            cpu: "500m"
          limits:
            memory: "1Gi"
            cpu: "1000m"
        env:
        - name: DATABASE_URL
          valueFrom:
            secretKeyRef:
              name: db-credentials
              key: url
        livenessProbe:
          httpGet:
            path: /health
            port: 8000
        readinessProbe:
          httpGet:
            path: /ready
            port: 8000
```

## Mobile App Deployment

### Android (Play Store)
```bash
cd mobile
flutter build appbundle --release
# Upload to Play Console
```

### iOS (App Store)
```bash
cd mobile
flutter build ipa --release
# Upload via Transporter
```

## Monitoring Setup

```yaml
# Prometheus + Grafana
helm install prometheus prometheus-community/kube-prometheus-stack
```

## Cost Estimate (AWS India)

| Resource | Monthly Cost (USD) |
|----------|-------------------|
| EKS Cluster | $73 |
| EC2 Nodes (6x t3.medium) | $250 |
| RDS PostgreSQL (Multi-AZ) | $200 |
| ElastiCache Redis | $150 |
| S3 + CloudFront | $50 |
| **Total** | **~$723/month** |

*Scales with usage; Reserved Instances reduce by ~40%*
