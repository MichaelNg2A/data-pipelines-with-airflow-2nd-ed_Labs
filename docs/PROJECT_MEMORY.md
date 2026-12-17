# Project memory

This is MichaelNg2A's working copy of the Data Pipelines with Apache Airflow labs. The chapter01 through chapter17 directories contain book examples. Check the relevant chapter README and Compose configuration before running a lab.

## Codespaces environment

[devcontainer.json](../.devcontainer/devcontainer.json) uses `mcr.microsoft.com/devcontainers/universal:6-noble` and requests the `openai.chatgpt` VS Code extension. Keep the labs on Ubuntu 24.04 LTS (Noble) and Universal 6 unless an upgrade is intentional. The tag allows newer image builds, so Docker Compose and other bundled tools can change across rebuilds.

## Codex continuity

Codex starts with [AGENTS.md](../AGENTS.md). Keep project knowledge in these versioned documents and shared personal preferences in the private sibling checkout at /workspaces/Operator_Context.

The Codespaces configuration requests contents write access to MichaelNg2A/Operator_Context to match Python_Baseline. On startup the helper clones a missing checkout using Git's existing HTTPS credentials. It leaves existing files and branches untouched. Review and synchronize changes separately when needed.
