#!/bin/bash
echo "🚀 Starting Kubernetes Application..."
echo ""

# Check Minikube
if ! minikube status > /dev/null 2>&1; then
    echo "Starting Minikube..."
    minikube start --driver=docker --cpus=2 --memory=4g
fi

# Setup Docker environment
eval $(minikube docker-env)

# Start port forward
echo "Setting up port forwarding..."
kubectl port-forward -n ingress-nginx svc/ingress-nginx-controller 8080:80 > /dev/null 2>&1 &

sleep 3

echo ""
echo "✅ Application ready!"
echo "🌐 Access at: http://localhost:8080"
echo ""
echo "To stop port-forward: pkill -f 'port-forward'"
