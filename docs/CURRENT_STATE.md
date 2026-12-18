# Current state

## Verified locally

The devcontainer JSON and startup script passed syntax checks. A temporary Git repository confirmed that the helper recovers a missing checkout, preserves local edits and tolerates unavailable access. The original Codespace returned HTTP 403 for Operator_Context and had no private checkout.

## Fresh Codespace verified on 2026-12-18

The devcontainer setup exited successfully. The startup helper cloned Operator_Context, and its local HEAD matched the remote HEAD. A fresh Codex session read both sets of instructions. Ubuntu 24.04.5 LTS, Docker Engine 29.9.2-2 and Docker Compose v5.6.1 were verified. No Airflow labs were run.

Codespaces reported a separate Poetry setup failure. The default Python 3.14.2 falls outside the project's supported range of 3.10–3.11, and `poetry check --lock` reported a stale lock file. Revisit this if running Python directly in the Codespace.

## Pending restart and rebuild verification

Repeat these checks after stopping and starting the Codespace and again after rebuilding it.

1. Confirm `/workspaces/Operator_Context/AGENTS.md` is readable and run `git -C /workspaces/Operator_Context ls-remote origin HEAD` to check remote read access.
2. Check `cat /etc/os-release` for Ubuntu 24.04, then run `docker info` and `docker compose version` to verify the lab tooling.
3. Confirm a new Codex session reads both sets of instructions.

If cloning fails, check the creation log and retry `sh .devcontainer/scripts/ensure-operator-context.sh` after resolving access. [GitHub's permissions guide](https://docs.github.com/en/codespaces/managing-your-codespaces/managing-repository-access-for-your-codespaces) explains why rebuilding an older Codespace cannot grant newly requested permissions.
