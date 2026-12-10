Run the `kubeadm upgrade plan`{{exec}} command again, and proceed with upgrading the control plane components to the target version.

<br>
<details><summary>Solution</summary>
<br>

```plain
# run upgrade plan again
kubeadm upgrade plan
```{{exec}}

```plain
# upgrade components to the target version
kubeadm upgrade apply $TARGET
```{{exec}}

</details>
