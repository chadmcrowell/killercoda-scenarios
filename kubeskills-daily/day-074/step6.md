## Step 6: Test etcd backup

```bash
# Get etcd pod
ETCD_POD=$(kubectl get pods -n kube-system -l component=etcd -o jsonpath='{.items[0].metadata.name}' 2>/dev/null)

if [ -n "$ETCD_POD" ]; then
  # Backup etcd
  # the etcd image has no shell, so call the tools directly
  # /var/lib/etcd is mounted from the node, so the snapshot is saved there
  kubectl exec -n kube-system $ETCD_POD -- etcdctl \
    --endpoints=https://127.0.0.1:2379 \
    --cacert=/etc/kubernetes/pki/etcd/ca.crt \
    --cert=/etc/kubernetes/pki/etcd/server.crt \
    --key=/etc/kubernetes/pki/etcd/server.key \
    snapshot save /var/lib/etcd/etcd-backup.db

  # Verify backup (etcd 3.6+ moved snapshot status from etcdctl to etcdutl)
  kubectl exec -n kube-system $ETCD_POD -- \
    etcdutl --write-out=table snapshot status /var/lib/etcd/etcd-backup.db
else
  echo "etcd pod not accessible"
  echo "In production: Use managed backup solution"
fi
```{{exec}}

etcd backup contains cluster state but not PV data.
