## Step 14: Monitor etcd write performance

```bash
watch -n 2 'curl -s --cacert /etc/kubernetes/pki/etcd/ca.crt \
  --cert /etc/kubernetes/pki/etcd/server.crt \
  --key /etc/kubernetes/pki/etcd/server.key \
  https://127.0.0.1:2379/metrics | grep etcd_disk_backend_commit_duration_seconds_bucket | tail -5'
```{{exec}}

Track backend commit latency over time.
