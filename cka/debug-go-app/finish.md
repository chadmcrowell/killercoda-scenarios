
<br>

### WELL DONE!

You successfully:

- Saw that the Pod was in `CrashLoopBackOff` because the container exited after each start
- Read the container logs and found the cause: the `PORT` environment variable was not set
- Added `PORT` to the Deployment and waited for the new Pod
- Confirmed that the application answers through the Service

On the CKA exam, start with `kubectl get`, `kubectl describe` and `kubectl logs` when a Pod does not stay running. The logs often name the missing setting.
