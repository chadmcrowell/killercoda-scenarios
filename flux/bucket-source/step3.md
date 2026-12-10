
In order to restore the Kubernetes cluster to the previous state (when we took the backup), we can use the **etcdutl** command-line tool again!

Let's restore from the 'snapshot' file in our current directory. It's a local file, so we don't need any authentication.

> 🔥TIP🔥: The kubelet runs the etcd pod directly (without kube-scheduler) and picks up the manifest in `/etc/kubernetes/manifests/etcd.yaml`

We can use the `etcdutl snapshot restore` command to restore from our snapshot, and use the `--data-dir` flag to place it in the same directory as the current etcd member.

`etcdutl snapshot restore snapshot --data-dir /var/lib/etcd-restore`

> 🔥TIP🔥: `etcdctl snapshot status` and `etcdctl snapshot restore` were removed in etcd 3.6, which Kubernetes uses from version 1.34. On an older cluster where **etcdutl** is not installed, run the same subcommands with **etcdctl** instead.

Finally, we'll need to update the manifest for etcd and tell it to get it's data from that restore operation we just did. I'll use sed to search for `/lib/etcd` and replace with `lib/etcd-restore` on line 76 in the `/etc/kubernetes/manifests/etcd.yaml` file.

`sed -i "78 s/lib\/etcd/lib\/etcd-restore/" /etc/kubernetes/manifests/etcd.yaml`

> 🛑STOP🛑: The Kubernetes API will be unavailable until the etcd pod is restarted. This may take up to 3 minutes.

Let's see if the _kube-proxy_ daemonset has been restored with the command

`k get ds -A`

The output should look like this:
```bash
controlplane $ k get ds -A
NAMESPACE     NAME         DESIRED   CURRENT   READY   UP-TO-DATE   AVAILABLE   NODE SELECTOR            AGE
kube-system   canal        1         1         1       1            1           kubernetes.io/os=linux   6d13h
kube-system   kube-proxy   1         1         1       1            1           kubernetes.io/os=linux   6d13h
```