Upgrade the kubelet to the latest patch version of the Kubernetes minor release this node is running, and verify that the kubelet has been upgraded.

For example, a node running kubelet v1.34.1 would be upgraded to the newest v1.34.x release.

**HINT:** We use the apt package manager to install packages in Ubuntu

<br>
<details><summary>Solution</summary>
<br>

```bash
# check the current version of kubelet
kubelet --version
```{{exec}}

```bash
# store the minor version (for example v1.34), because each minor version has its own package repository
K8S_MINOR=$(kubelet --version | grep -oE 'v[0-9]+\.[0-9]+')
echo $K8S_MINOR
```{{exec}}

```bash
# point apt at the package repository for that minor version
# you can view this page from K8s docs during the exam: https://kubernetes.io/docs/setup/production-environment/tools/kubeadm/install-kubeadm/

sudo apt-get update

# Download the public signing key for the Kubernetes package repositories
curl -fsSL https://pkgs.k8s.io/core:/stable:/${K8S_MINOR}/deb/Release.key | sudo gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg

```{{exec}}

```bash
# Add the appropriate Kubernetes apt repository. Please note that this repository has packages for only one Kubernetes minor version
echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/${K8S_MINOR}/deb/ /" | sudo tee /etc/apt/sources.list.d/kubernetes.list
```{{exec}}

```bash
# update packages from local repo sources
sudo apt update
```{{exec}}

```bash
# list the kubelet versions available, newest first
apt-cache madison kubelet
```{{exec}}

```bash
# install the newest kubelet version from that list
KUBELET_VERSION=$(apt-cache madison kubelet | awk 'NR == 1 {print $3}')
sudo apt install -y kubelet=${KUBELET_VERSION}
```{{exec}}

```bash
# verify the version of kubelet has been upgraded
kubelet --version
```{{exec}}

> NOTE: If the newest version in the list matches what `kubelet --version` reported at the start, this node is already on the latest patch release and apt will report that there is nothing to upgrade.

</details>
