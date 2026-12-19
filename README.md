# DevOps & Git/GitHub Learning

A hands-on collection of notes, shell scripts, CI/CD configs, and practice exercises covering core DevOps tools and workflows.

## Repository Structure

| Directory / File                                            | Description                                                                                                                                                                                |
| ----------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| [`git-github/`](git-github/README.md)                       | Git & GitHub interview Q&As (`README.md`, `git_and_version_control.md`, `Git.pdf`)                                                                                                         |
| [`Bash-Scripting/`](Bash-Scripting/)                        | Shell scripting examples for variables, conditionals, loops, functions, error handling, and health checks                                                                                  |
| [`scripts/`](scripts/)                                      | Utility scripts (`install_git.sh`, `server_check.sh`, `system_info.sh`, `disk_util.sh`, `example.sh`)                                                                                      |
| [`Docker/`](Docker/README.md)                               | Docker concepts (`README.md`, `docker.txt`), sample `dockerfile`, and `rag_deploy.sh` deployment script                                                                                    |
| [`Jenkins/`](Jenkins/README.md)                             | Jenkins learning roadmap (`README.md`) and declarative `Jenkinsfile` for a FastAPI + PostgreSQL app                                                                                        |
| [`Kind k8s-Dashboard/`](Kind%20k8s-Dashboard/)              | Local Kubernetes setup with `install.sh` (Docker, `kubectl`, `kind`, Helm) and `kind-config.yaml`                                                                                          |
| [`aws-cli-project/`](aws-cli-project/)                      | `create_ec2.sh` script to install AWS CLI v2 (if needed) and launch an EC2 instance                                                                                                        |
| [`ansible-test/`](ansible-test/)                            | Local Ansible `hosts` inventory file                                                                                                                                                       |
| [`DevOps-Networking/`](DevOps-Networking/README.md)         | Linux networking command reference (`README.md`) and networking/security Q&As (`networking.md`)                                                                                            |
| [`Problem-solving/day-1/`](Problem-solving/day-1/README.md) | Python log-parser exercise (`solution.py`) that extracts HTTP `500` entries from `server.log`                                                                                              |
| [`text-process/`](text-process/)                            | Sample `users.txt` file for `awk` text-processing practice                                                                                                                                 |
| Root scripts & logs                                         | Deployment and system-info scripts (`deploy_django_app.sh`, `deploy_django_app1.sh`, `devops_info.sh`, `pratik.sh`) and sample files (`app.py`, `app.txt`, `disk_report.txt`, `error.log`) |

## Quick Usage

Run any Bash script in a Linux/macOS/WSL shell:

```bash
chmod +x scripts/system_info.sh
./scripts/system_info.sh
```

