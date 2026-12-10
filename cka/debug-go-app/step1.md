The Deployment `goapp-deployment`{{copy}} runs in the `default` namespace. Its Pod does not stay running.

Find out why the container fails.

Save the error line from the container logs to the file `/root/goapp-error.txt`{{copy}}.

<br>
<details><summary>Solution</summary>
<br>

```bash
# check the deployment and the pod
kubectl get deploy,po
```{{exec}}

The Pod status is `Error` or `CrashLoopBackOff`. The container starts, then exits.

```bash
# read the container logs
kubectl logs deployment/goapp-deployment
```{{exec}}

You will see the following error:
```plaintext
Error: PORT environment variable not set
```

> NOTE: If the output is empty, the container was restarted a moment ago. Run the command again.

```bash
# save the error line to the file
kubectl logs deployment/goapp-deployment > /root/goapp-error.txt
```{{exec}}

</details>
