# killercoda-scenarios

Free, hands-on Kubernetes labs that run in your browser on [Killercoda](https://killercoda.com/). No install, no cloud account, no cluster to build: pick a scenario, get a real cluster in seconds, and follow the steps.

These labs are part of the [KubeSkills](https://community.kubeskills.com) training content.

## Quick start

1. Open a course below on Killercoda.
2. Sign in (a free account is enough) and pick a scenario.
3. Wait for the terminal to say the environment is ready, then work through the steps on the left.

Each session is a throwaway cluster. Break it as much as you like; start the scenario again to get a clean one.

## What's in here

| Course | Folder | What you practice | Open it |
| --- | --- | --- | --- |
| **CKA Exercises** | [`cka/`](cka) | 50+ exam-style tasks: RBAC, scheduling, upgrades with kubeadm, storage, networking, Gateway API, Kustomize, troubleshooting | [Start](https://killercoda.com/chadmcrowell/course/cka) |
| **CKAD Exercises** | [`ckad/`](ckad) | 70+ exam-style tasks: pods and deployments, probes, ConfigMaps and Secrets, NetworkPolicies, Services, Ingress, Kustomize | [Start](https://killercoda.com/chadmcrowell/course/ckad) |
| **KubeSkills Daily** | [`kubeskills-daily/`](kubeskills-daily) | One short lab per day (10–15 minutes). Mostly "something is broken, find out why and fix it" | [Start](https://killercoda.com/chadmcrowell/course/kubeskills-daily) |
| **Flux CD** | [`flux/`](flux) | GitOps with Flux, starting with a Bucket source | [Start](https://killercoda.com/chadmcrowell/course/flux) |
| **Linux and Docker** | [`linux-docker/`](linux-docker) | cgroups by hand, containerizing a FastAPI app | [Browse](https://killercoda.com/chadmcrowell) |

Not sure where to begin? The CKA and CKAD courses each open with a **playground**: an empty cluster with no instructions, for trying things out.

### Reading the book?

The scenarios in [`cka/`](cka) follow *Acing the Certified Kubernetes Administrator Exam*, available at [acingthecka.com](https://acingthecka.com). Read a chapter, then practice what it covers in the matching lab.

### Standalone scenarios

| Scenario | Folder | What you do |
| --- | --- | --- |
| [Create your own Operator](https://killercoda.com/chadmcrowell/scenario/create-operator) | [`create-operator/`](create-operator) | Build an operator with kubebuilder |
| [Curl the Kubernetes API](https://killercoda.com/chadmcrowell/scenario/kubernetes-access-raw-api) | [`kubernetes-access-raw-api/`](kubernetes-access-raw-api) | Talk to the API server without kubectl |
| [Backup and Restore etcd](https://killercoda.com/chadmcrowell/scenario/kubernetes-backup-etcd) | [`kubernetes-backup-etcd/`](kubernetes-backup-etcd) | Snapshot and restore the etcd datastore |
| [Create a User and Role](https://killercoda.com/chadmcrowell/scenario/kubernetes-create-user) | [`kubernetes-create-user/`](kubernetes-create-user) | Sign a certificate request for a new user and scope them with RBAC |
| [Network Policies](https://killercoda.com/chadmcrowell/scenario/kubernetes-netpol) | [`kubernetes-netpol/`](kubernetes-netpol) | Restrict pod-to-pod traffic |
| [Pod Security Standards](https://killercoda.com/chadmcrowell/scenario/kubernetes-pss) | [`kubernetes-pss/`](kubernetes-pss) | Apply security standards to pods |
| [PSA and PSS](https://killercoda.com/chadmcrowell/scenario/pod-security-policy) | [`pod-security-policy/`](pod-security-policy) | Enforce Pod Security Admission on a namespace |
| [StatefulSets](https://killercoda.com/chadmcrowell/scenario/kubernetes-statefulset) | [`kubernetes-statefulset/`](kubernetes-statefulset) | Stable identity and storage for stateful workloads |
| [Metrics Server Playground](https://killercoda.com/chadmcrowell/scenario/metrics-server) | [`metrics-server/`](metrics-server) | Metrics Server with the Horizontal Pod Autoscaler |
| [Monitoring with Prometheus](https://killercoda.com/chadmcrowell/scenario/prometheus) | [`prometheus/`](prometheus) | Set up monitoring rules for a cluster |

## Tips for working through a lab

- **Try before you peek.** Some steps tuck the answer under a "Solution" toggle; others show the commands inline. Either way, attempt the task first. The exams don't come with answers.
- **Use the docs.** [kubernetes.io/docs](https://kubernetes.io/docs/) is allowed in the CKA and CKAD exams, so practice finding what you need there.
- **Sessions expire.** Killercoda's free tier limits session length, and nothing is saved when it ends. Copy out anything you want to keep.
- **Want it on your own cluster?** The step files are plain Markdown, so you can read them here and follow along on kind or any other cluster. Scenarios that ship a `background.sh` rely on it to stage the environment (often the broken state you're asked to fix), so run that script first.

## How the repo is organized

Killercoda reads this repository directly. Every scenario is a folder, and the folder name becomes part of its URL.

```text
cka/                      # a course: a folder of scenarios
├── structure.json        # course title, description, and scenario order
└── create-role/          # one scenario
    ├── index.json        # title, description, step list, cluster image
    ├── intro.md          # shown before the lab starts
    ├── step1.md          # one file per step
    ├── step2.md
    ├── finish.md         # shown when the lab is done
    ├── background.sh     # optional: setup that runs out of sight
    ├── foreground.sh     # optional: setup that runs in the learner's terminal
    └── verify.sh         # optional: checks the learner's work
```

A scenario only shows up in its course once it is listed in that course's `structure.json`. Top-level folders with their own `index.json` (such as `prometheus/`) are standalone scenarios.

The `backend.imageid` field in `index.json` picks the environment. Most labs use a one- or two-node kubeadm cluster (`kubernetes-kubeadm-1node`, `kubernetes-kubeadm-2nodes`); some use k3s or plain Ubuntu.

## Found a problem?

Kubernetes moves quickly and a lab can drift out of date. If a step fails, a command has changed, or an explanation is unclear, please [open an issue](https://github.com/chadmcrowell/killercoda-scenarios/issues) with the scenario name and the step number. Pull requests are welcome too.

To add or change a scenario:

1. Copy an existing scenario folder as a starting point.
2. Edit `index.json` and the Markdown files. Keep one task per step.
3. For a scenario inside a course, add it to that course's `structure.json`.
4. Test it on Killercoda from your own fork before opening a pull request. The [creator docs](https://killercoda.com/creators) cover the file format in full.

## More from KubeSkills

- [*Acing the Certified Kubernetes Administrator Exam*](https://acingthecka.com): the book the `cka` scenarios follow
- [KubeSkills community](https://community.kubeskills.com): ask questions and share your solutions
- [All scenarios on Killercoda](https://killercoda.com/chadmcrowell)
