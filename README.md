# CloudScale: CI/CD Pipeline to Azure Kubernetes Service

Final Project, Cloud Computing & DevOps Engineering
Instructor: M.Sc. Abdelhakim Rashid

| Name | Student ID |
|---|---|
| Abdulhadi Fathi | 5197 |
| Yahya Alfatori | 5196 |

## What it does

Our web page runs in an nginx container. Terraform creates a container registry (ACR)
and a Kubernetes cluster (AKS) in Azure. GitHub Actions tests the image on every push.
On the main branch it also pushes the image to ACR and, after a manual approval,
deploys it to AKS.

## Files

- `app/` and `Dockerfile`: the web page, nginx settings and image recipe
- `*.tf`: the Azure infrastructure
- `k8s/`: the deployment (3 replicas, health probes) and the LoadBalancer service
- `.github/workflows/ci-cd.yml`: the pipeline
- `screenshots/`: proof that it works

## Run it locally

    docker build -t cloudscale-app .
    docker run -d -p 8080:80 cloudscale-app

Then open http://localhost:8080

## Create the infrastructure

    export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
    terraform init
    terraform apply

## Check the app

    az aks get-credentials --resource-group abdulhadi-yahya-final-rg --name abdulhadi-yahya-aks
    kubectl get nodes
    kubectl get pods
    kubectl get service cloudscale-service

## Clean up

    terraform destroy
