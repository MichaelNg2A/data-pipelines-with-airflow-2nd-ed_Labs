# Current state

## Verified locally

The devcontainer JSON and startup script passed syntax checks. A temporary Git repository confirmed that the helper recovers a missing checkout, preserves local edits and tolerates unavailable access. The original Codespace returned HTTP 403 for Operator_Context and had no private checkout.

## Pending Codespaces verification

1. Create a Codespace from a branch containing the devcontainer configuration and authorize the additional repository.
2. Confirm /workspaces/Operator_Context/AGENTS.md is readable and run `git -C /workspaces/Operator_Context ls-remote origin HEAD` to check remote read access.
3. Check `cat /etc/os-release` for Ubuntu 24.04, then run `docker info` and `docker compose version` to verify the lab tooling.
4. Repeat these checks after stopping and starting the Codespace and after rebuilding. Check that a new Codex session reads both sets of instructions.

If cloning fails, check the creation log and retry `sh .devcontainer/scripts/ensure-operator-context.sh` after resolving access. [GitHub's permissions guide](https://docs.github.com/en/codespaces/managing-your-codespaces/managing-repository-access-for-your-codespaces) explains why rebuilding an older Codespace cannot grant newly requested permissions.
