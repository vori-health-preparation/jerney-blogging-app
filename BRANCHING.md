## 🌿 Branching Strategy

This repo follows the branching ideology of **GitHub Flow**, where branches are created off `main` and merged back into `main` through Pull Requests (PRs) when tasks are completed.

| Branch | Purpose |
| --- | --- |
| `main` | Deployment-ready branch. Direct pushes are prohibited; changes must go through PRs. |
| `feat/frontend-XXX` | Any feature related to frontend follows this style. |
| `feat/backend-XXX` | Any feature related to backend follows this style. |
| `fix/frontend-XXX` | Any fix related to frontend follows this style. |
| `fix/backend-XXX` | Any fix related to backend follows this style. |
| `devops/docker-XXX` | Dockerfiles, Docker Compose, containerization, and image optimization. |
| `devops/k8s-XXX` | Kubernetes manifests, EKS configurations, and cluster-related changes. |
| `devops/helm-XXX` | Helm chart development, templates, and environment-specific values. |
| `devops/terraform-XXX` | Terraform modules and infrastructure provisioning. |
| `devops/cicd-XXX` | CI/CD pipeline configuration and automation. |
| `devops/security-XXX` | Security scanning, vulnerability management, and security configurations. |
| `devops/monitoring-XXX` | Prometheus, Grafana, logging, and alerting configurations. |
| `docs/XXX` | Project documentation, README updates, architecture documentation, and setup guides. |

`main` branch is protected, i.e., direct pushes are prohibited. All changes must be submitted through a Pull Request (PR) and merged after the required reviews and checks pass.

All working branches should be created from the latest `main` branch and deleted after successful merging.

---

## 📝 Commit Message Convention

All commit messages should follow this format:

`TASK-XXX: <Short description of changes>`

Where:

- `TASK-XXX` refers to the corresponding Jira backlog item ID.
- `Short description` briefly explains the changes made in the commit.
- Use clear, concise, descriptive wording.

### Examples

| Branch | Commit Message |
| --- | --- |
| `feat/frontend-101` | `TASK-101: Add login page` |
| `feat/backend-102` | `TASK-102: Implement authentication API` |
| `fix/frontend-103` | `TASK-103: Fix login form validation` |
| `fix/backend-104` | `TASK-104: Fix authentication error` |
| `devops/docker-105` | `TASK-105: Add backend Dockerfile` |
| `devops/k8s-106` | `TASK-106: Add Kubernetes deployment manifests` |
| `devops/helm-107` | `TASK-107: Create reusable Helm chart` |
| `devops/terraform-108` | `TASK-108: Provision AWS infrastructure` |
| `devops/cicd-109` | `TASK-109: Configure CI/CD pipeline` |
| `devops/security-110` | `TASK-110: Add container vulnerability scanning` |
| `devops/monitoring-111` | `TASK-111: Configure Prometheus monitoring` |
| `docs/112` | `TASK-112: Update project README` |

### Additional Guidelines

- Every commit should reference its corresponding backlog task ID.
- Keep commits focused on a single logical change.
- Multiple commits can reference the same backlog task.
- Avoid vague commit messages such as `update`, `fix`, or `changes`.
- If a commit addresses multiple related tasks, reference all relevant task IDs.
- Pull Request titles should also include the corresponding task ID.

---

## 🔄 Development Workflow

1. Pick a task from the sprint backlog.
2. Create a new branch from the latest `main`.
3. Implement the required changes.
4. Commit changes following the commit message convention.
5. Push the branch to the remote repository.
6. Open a Pull Request targeting `main`.
7. Address review comments and ensure required checks pass.
8. Merge the PR after approval.
9. Delete the working branch after merging.
10. Update the corresponding backlog item.

**Example:** If your Jira task is `TASK-125`, your branch could be `devops/docker-125`, your commit could be `TASK-125: Add backend Dockerfile`, and your PR title could be `TASK-125: Add backend Dockerfile`.