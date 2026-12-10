#!/bin/bash

# Step 2: the Deployment is healthy and the app answers through the Service.

NAMESPACE=default
DEPLOY=goapp-deployment
SVC=goapp-service
EXPECTED="Hello, Kubernetes!"

if ! kubectl -n "$NAMESPACE" get deployment "$DEPLOY" >/dev/null 2>&1; then
  echo "Deployment $DEPLOY not found in namespace $NAMESPACE."
  exit 1
fi

if ! kubectl -n "$NAMESPACE" rollout status deployment/"$DEPLOY" --timeout=10s >/dev/null 2>&1; then
  echo "Deployment $DEPLOY is not available. The Pod is not running and ready."
  exit 1
fi

CLUSTER_IP=$(kubectl -n "$NAMESPACE" get service "$SVC" -o jsonpath='{.spec.clusterIP}' 2>/dev/null)
SVC_PORT=$(kubectl -n "$NAMESPACE" get service "$SVC" -o jsonpath='{.spec.ports[0].port}' 2>/dev/null)

if [ -z "$CLUSTER_IP" ] || [ -z "$SVC_PORT" ]; then
  echo "Service $SVC not found in namespace $NAMESPACE."
  exit 1
fi

RESPONSE=$(curl -s --max-time 5 "http://${CLUSTER_IP}:${SVC_PORT}")

if ! echo "$RESPONSE" | grep -q "$EXPECTED"; then
  echo "Service $SVC did not return the expected response on port $SVC_PORT."
  exit 1
fi

echo "Step 2 passed."
