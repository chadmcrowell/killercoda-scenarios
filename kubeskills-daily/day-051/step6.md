## Step 6: Create custom FlowSchema

```bash
cat <<'EOF' | kubectl apply -f -
apiVersion: flowcontrol.apiserver.k8s.io/v1
kind: FlowSchema
metadata:
  name: test-flow
spec:
  distinguisherMethod:
    type: ByUser
  matchingPrecedence: 1000
  priorityLevelConfiguration:
    name: test-priority
  rules:
  - resourceRules:
    - apiGroups: [""]
      resources: ["pods"]
      verbs: ["list", "get"]
      namespaces: ["*"]
    subjects:
    - kind: User
      user:
        name: test-user
EOF
```{{exec}}

Routes test-user pod gets/lists into the custom priority level.
