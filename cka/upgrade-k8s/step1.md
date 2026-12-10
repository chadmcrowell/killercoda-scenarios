Run the appropriate command to check the current version of the API server, controller manager, scheduler, kube-proxy, CoreDNS, and etcd.

The output should look similar to the following. Your version numbers will differ, depending on the Kubernetes version this environment is running:
```bash
COMPONENT                 NODE           CURRENT   TARGET
kube-apiserver            controlplane   v1.34.1   v1.34.2
kube-controller-manager   controlplane   v1.34.1   v1.34.2
kube-scheduler            controlplane   v1.34.1   v1.34.2
kube-proxy                               1.34.1    v1.34.2
CoreDNS                                  v1.12.1   v1.12.1
etcd                      controlplane   3.6.4-0   3.6.4-0
```

The **TARGET** column shows the newest patch release available for your cluster. That is the version you will upgrade to in the next steps.

> NOTE: If the plan reports that no upgrade is available, this environment is already on the newest patch release and there is nothing to upgrade.

**HINT:** try `kubeadm -h` for help with command options

<br>
<details><summary>Solution</summary>
<br>

```plain
# check the current and target version of control plane components
kubeadm upgrade plan
```{{exec}}


</details>
