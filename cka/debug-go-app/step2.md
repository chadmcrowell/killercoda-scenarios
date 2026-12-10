The application needs an environment variable named `PORT`{{copy}}. The container and the Service `goapp-service`{{copy}} both use port `8080`{{copy}}.

Fix the Deployment `goapp-deployment`{{copy}} so that the Pod stays running.

Then send a request to the Service `goapp-service`{{copy}} and confirm that the application answers.

You can use the [Kubernetes documentation](https://kubernetes.io/docs/tasks/inject-data-application/define-environment-variable-container/), as you can on the CKA exam.

<br>
<details><summary>Solution</summary>
<br>

```bash
# add the environment variable to the container
kubectl set env deployment/goapp-deployment PORT=8080
```{{exec}}

```bash
# wait for the new pod
kubectl rollout status deployment/goapp-deployment
```{{exec}}

```bash
# send a request to the service
curl http://$(kubectl get svc goapp-service -o jsonpath='{.spec.clusterIP}'):8080
```{{exec}}

You will see a response like this:
```plaintext
Hello, Kubernetes! Here is a UUID: 5f0c1c36-7d0e-4c1b-9a43-2f6f8f3f6d0a
```

You can also run `kubectl edit deployment goapp-deployment`{{copy}} and add the variable to the container:

```yaml
        env:
        - name: PORT
          value: "8080"
```{{copy}}

</details>
