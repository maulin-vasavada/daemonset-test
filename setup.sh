#!/bin/zsh

# Colors for better output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo "${BLUE}Creating monitoring namespace...${NC}"
kubectl apply -f namespace.yaml

echo "${BLUE}Deploying node-exporter DaemonSet...${NC}"
kubectl apply -f daemonset.yaml

echo "${BLUE}Waiting for DaemonSet to be ready...${NC}"
kubectl rollout status daemonset/node-exporter -n monitoring

echo "${GREEN}Checking DaemonSet status:${NC}"
kubectl get daemonset -n monitoring

echo "${GREEN}Checking running pods:${NC}"
kubectl get pods -n monitoring

# Get the first pod name
POD_NAME=$(kubectl get pods -n monitoring -l app.kubernetes.io/name=node-exporter -o jsonpath="{.items[0].metadata.name}")

echo "${BLUE}Setting up port-forward for pod ${POD_NAME}...${NC}"
echo "${GREEN}You can now access node-exporter metrics at http://localhost:9100/metrics${NC}"
echo "${BLUE}Press Ctrl+C to stop port-forwarding${NC}"
kubectl port-forward -n monitoring "$POD_NAME" 9100:9100
