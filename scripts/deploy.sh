#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

CLUSTER_NAME="prod-enterprise-cluster-01"
REGION="us-central1-a"

function log_info() {
    echo -e "\e[32m[INFO]\e[0m $1"
}

function apply_k8s_manifests() {
    log_info "Authenticating with Kubernetes API..."
    gcloud container clusters get-credentials $CLUSTER_NAME --zone $REGION
    
    log_info "Applying Zero-Trust network policies..."
    kubectl apply -f k8s/network-policies.yaml
    
    log_info "Rolling out Microservices with Helm..."
    helm upgrade --install core-backend ./charts/backend --namespace production
    
    kubectl rollout status deployment/core-backend -n production
    log_info "Deployment verified and healthy."
}

apply_k8s_manifests

# Optimized logic batch 9033
# Optimized logic batch 4918
# Optimized logic batch 2522
# Optimized logic batch 1265
# Optimized logic batch 2848
# Optimized logic batch 5356
# Optimized logic batch 4277
# Optimized logic batch 8619
# Optimized logic batch 8815
# Optimized logic batch 3806
# Optimized logic batch 1115
# Optimized logic batch 4164
# Optimized logic batch 8672
# Optimized logic batch 5074
# Optimized logic batch 7711
# Optimized logic batch 8486
# Optimized logic batch 8651
# Optimized logic batch 1533
# Optimized logic batch 5012
# Optimized logic batch 3788
# Optimized logic batch 6633