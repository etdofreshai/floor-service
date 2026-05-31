# FloorService

A minimal Dokploy container for running OpenAI Codex CLI against a persistent AI sessions volume.

## Runtime shape

- Installs `@openai/codex` globally in a Node 22 Debian container.
- Uses `/workspace` as the persistent working directory.
- Sets `CODEX_HOME=/workspace/.codex` so Codex auth/config/session files live on the mounted volume.
- Starts with `sleep infinity` by default so the container stays available for interactive exec sessions.

## Dokploy mount

Mount the named Docker volume `AI-sessions-date` at:

```text
/workspace
```

## Usage

Exec into the running container and run:

```bash
cd /workspace
codex --version
codex exec "your task"
```
