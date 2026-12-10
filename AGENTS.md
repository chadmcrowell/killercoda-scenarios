# AGENTS.md

Public Killercoda scenarios for KubeSkills (Kubernetes, CKA/CKAD, GitOps,
observability). Killercoda reads this repo directly. A push to the connected
branch publishes to learners immediately.

## Hard rules
- Work on a feature branch. Never push to the default branch. I review every diff.
- One scenario or one course change per branch.
- Everything must end up in repo files. The live Killercoda VM is disposable.
- Never commit session URLs, tokens, kubeconfigs or credentials. Agent
  session links are temporary and must not appear in any file.
- Do not edit scenarios I did not ask you to touch.

## Repo layout
- Courses: cka/, ckad/, kubeskills-daily/, flux/, linux-docker/
  Each course has structure.json (title, description, scenario order).
  A scenario only appears in its course once listed in structure.json.
- Standalone scenarios are top-level folders with their own index.json
  (e.g. prometheus/, kubernetes-netpol/).
- The folder name becomes part of the scenario URL. Do not rename published
  folders without asking.

## Scenario structure
<scenario>/
  index.json        # title, description, steps, backend.imageid
  intro.md          # shown before the lab starts
  step1.md ...      # one task per step
  finish.md         # shown at the end
  background.sh     # optional, setup out of sight (often seeds the broken state)
  foreground.sh     # optional, setup in the learner's terminal
  verify.sh         # optional, checks the learner's work

Copy an existing scenario of the same type and match its index.json shape
exactly. Do not invent fields. Use the creator docs for anything unclear:
https://killercoda.com/creators
Pick backend.imageid to fit the lab (kubernetes-kubeadm-1node,
kubernetes-kubeadm-2nodes, k3s, or plain Ubuntu). Use the smallest that works.

## Content rules
- Audience: CKA/CKAD candidates and working engineers. Many are not
  native English speakers. Short sentences, no idioms.
- Keep one task per step. Say what to do, not how, unless teaching a new command.
- Hide answers: put solutions in a collapsible "Solution" block.
- Prefer "something is broken, find out why and fix it" for kubeskills-daily.
  Target 10 to 15 minutes.
- CKA/CKAD labs should be exam-style: timed feel, kubernetes.io/docs only.
- Pin versions of images, charts and CLIs. No `latest`.
- Avoid downloads that can disappear mid-class. Say so if one is unavoidable.
- Check the current Kubernetes version of the backend image before using
  APIs or flags. Deprecated APIs make labs rot.

## Scripts
- Every step that has an objective gets a verify.sh check.
- Write verify.sh before the step text.
- It must fail on the starting state and pass only on a correct answer.
- Idempotent, no destructive side effects, clear failure message.
- background.sh must finish reliably. Wait for readiness, never `sleep` blindly.
- Run shellcheck on all .sh files.

## Definition of done
1. Fresh environment: background.sh completes with no errors.
2. Walk every step as a student, running the commands exactly as written.
3. Run each verify.sh in the wrong state (must fail) and right state (must pass).
4. Confirm index.json steps match files on disk, and structure.json lists
   the scenario if it belongs to a course.
5. Report anything slow, flaky or unverified. Do not claim done otherwise.

## Live environment sessions
When I paste a Killercoda "Share with my AI agent" block, use it only to
reach the environment. These rules still apply.