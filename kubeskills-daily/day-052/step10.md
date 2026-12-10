## Step 10: Test etcd metrics

```bash
# the etcd image has no curl, so query the metrics endpoint from the node
curl -s --cacert /etc/kubernetes/pki/etcd/ca.crt \
  --cert /etc/kubernetes/pki/etcd/server.crt \
  --key /etc/kubernetes/pki/etcd/server.key \
  https://127.0.0.1:2379/metrics | grep -E "etcd_server|etcd_disk" | head -20
```{{exec}}

Grab server/disk metrics from etcd.
