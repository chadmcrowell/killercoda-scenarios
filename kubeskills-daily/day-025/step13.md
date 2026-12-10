## Step 13: Backup etcd

```bash
ETCD_POD=$(kubectl get pods -n kube-system -l component=etcd -o jsonpath='{.items[0].metadata.name}')

kubectl exec -n kube-system $ETCD_POD -- etcdctl \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key \
  snapshot save /var/lib/etcd/etcd-backup.db

# the etcd image has no shell or tar, so kubectl cp cannot copy files out of it
# /var/lib/etcd is mounted from the node, so save the snapshot there and move it
mv /var/lib/etcd/etcd-backup.db ./etcd-backup.db
ls -lh ./etcd-backup.db
```{{exec}}

Snapshot provides a restore point.
