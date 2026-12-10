## Step 6: Simulate high etcd load

```bash
for i in $(seq 1 100); do
  kubectl create configmap load-test-$i --from-literal=data=$(date) &
done
wait

# the etcd image has no shell or utilities, so check the data directory from the node instead
du -sh /var/lib/etcd
```{{exec}}

Create many ConfigMaps and check etcd data size growth.
