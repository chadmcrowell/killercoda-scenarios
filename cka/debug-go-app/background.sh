#!/bin/bash

# Wait for the API server, then for the nodes, before creating resources.
until kubectl get nodes >/dev/null 2>&1; do
  sleep 2
done
kubectl wait --for=condition=Ready nodes --all --timeout=180s

# The Deployment is broken on purpose: the app exits when PORT is not set.
kubectl apply -n default -f - <<'EOF'
apiVersion: apps/v1
kind: Deployment
metadata:
  name: goapp-deployment
spec:
  replicas: 1
  selector:
    matchLabels:
      app: goapp
  template:
    metadata:
      labels:
        app: goapp
    spec:
      containers:
      - name: goapp
        image: chadmcrowell/go-app:v2
        ports:
        - containerPort: 8080
        resources:
          requests:
            cpu: 50m
            memory: 32Mi
          limits:
            cpu: 200m
            memory: 64Mi
---
apiVersion: v1
kind: Service
metadata:
  name: goapp-service
spec:
  type: ClusterIP
  selector:
    app: goapp
  ports:
  - port: 8080
    targetPort: 8080
EOF
