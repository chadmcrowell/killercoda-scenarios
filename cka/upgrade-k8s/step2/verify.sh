#!/bin/bash

# Passes once kubeadm has been upgraded past the version the API server is running.
kubeadm_version=$(kubeadm version -o short)
apiserver_version=$(kubectl version -o json | jq -r '.serverVersion.gitVersion')
newest=$(printf '%s\n' "$kubeadm_version" "$apiserver_version" | sort -V | tail -n 1)

[ "$kubeadm_version" != "$apiserver_version" ] && [ "$newest" = "$kubeadm_version" ]
