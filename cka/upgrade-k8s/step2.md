Store the target version from the upgrade plan in a variable, so you can reuse it in the commands that follow:

```plain
TARGET=$(kubeadm upgrade plan 2>/dev/null | awk '$1 == "kube-apiserver" {print $NF; exit}')
echo "Target version: $TARGET"
```{{exec}}

Run the command `kubeadm upgrade apply $TARGET`{{exec}} to upgrade the control plane components to the target version.

Determine why you received a message like the following (your version numbers will differ):
```
Specified version to upgrade to "v1.34.2" is higher than the kubeadm version "v1.34.1". Upgrade kubeadm first using the tool you used to install kubeadm
```

Run the appropriate commands to resolve this problem, so that your cluster can be upgraded to the target version.

**HINT:** Check the version of kubeadm. You will realize that you can't upgrade past the current version of kubeadm.

**🔥 HOT TIP:** Use apt-cache to find the appropriate packages:
```bash
apt-cache madison kubelet
apt-cache madison kubectl
apt-cache madison kubeadm
```{{exec}}

<br>
<details><summary>Solution</summary>
<br>

```plain
# get the version of kubeadm
kubeadm version -o json | jq
```{{exec}}

```plain
# refresh the package index, then list the kubeadm versions available
sudo apt update
apt-cache madison kubeadm
```{{exec}}

```plain
# upgrade kubeadm to the target version
# package versions drop the leading "v" and add a package revision (for example 1.34.2-1.1)
sudo apt install -y kubeadm="${TARGET#v}-*"
```{{exec}}

</details>

[Reference](https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/install-kubeadm/#installing-kubeadm-kubelet-and-kubectl)
