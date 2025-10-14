#!/bin/bash
# Test script for Kubernetes microservices application

echo "🧪 Testing Kubernetes Deployment"
echo "=================================="
echo ""

# Check if port-forward is needed
if ! curl -s http://localhost:8080 > /dev/null 2>&1; then
    echo "⚠️  Starting port-forward..."
    kubectl port-forward -n ingress-nginx svc/ingress-nginx-controller 8080:80 > /dev/null 2>&1 &
    PORTFWD_PID=$!
    sleep 3
fi

echo "Test 1: Backend API"
echo "-------------------"
BACKEND_RESPONSE=$(curl -s http://localhost:8080/api/hello)
if [ $? -eq 0 ]; then
    echo "✅ Backend API responding"
    echo "Response: ${BACKEND_RESPONSE}"
else
    echo "❌ Backend test failed"
fi
echo ""

echo "Test 2: Frontend"
echo "----------------"
FRONTEND_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/)
if [ "${FRONTEND_STATUS}" -eq 200 ]; then
    echo "✅ Frontend accessible (HTTP ${FRONTEND_STATUS})"
else
    echo "❌ Frontend test failed"
fi
echo ""

echo "Test 3: Kubernetes Resources"
echo "-----------------------------"
echo "Pods:"
kubectl get pods | grep -E "backend|frontend"
echo ""
echo "Services:"
kubectl get svc | grep -E "backend|frontend"
echo ""
echo "Ingress:"
kubectl get ingress
echo ""

echo "🎉 Testing complete!"
echo ""
echo "🌐 Access at: http://localhost:8080"
echo "   (Keep port-forward running: kubectl port-forward -n ingress-nginx svc/ingress-nginx-controller 8080:80)"

# Clean up port-forward if we started it
if [ ! -z "$PORTFWD_PID" ]; then
    kill $PORTFWD_PID 2>/dev/null
fi
