## Step 4: Create etcd snapshot (backup)

```bash
kubectl exec -n kube-system $ETCD_POD -- etcdctl \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key \
  snapshot save /var/lib/etcd/etcd-backup.db

# the etcd image has no shell or tar, so kubectl cp cannot copy files out of it
# /var/lib/etcd is mounted from the node, so save the snapshot there and move it
mv /var/lib/etcd/etcd-backup.db ./etcd-backup.db
ls -lh etcd-backup.db
```{{exec}}

Save a local snapshot of etcd.
