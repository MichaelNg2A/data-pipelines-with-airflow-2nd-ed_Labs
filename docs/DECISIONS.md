# Decisions

## 2026-12-17 — Adopt Python_Baseline's Codex workflow for the labs

Use project-specific memory and a separate private checkout so shared preferences stay out of the labs repository. Run the checkout helper on every start so a missing checkout can recover after creation, rebuild or restart without overwriting local work.

## 2026-12-17 — Pin the Ubuntu release for rebuilds

The original Codespace ran Universal 6 on Ubuntu 24.04 LTS. We chose `6-noble` to preserve that OS release for the Docker Compose labs while allowing maintenance updates. Review major image and Ubuntu upgrades deliberately, including compatibility with the chapter Compose files.
