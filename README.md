# excalidraw-selfhost

Custom build of the Excalidraw frontend with real-time collaboration pointed
at our own `excalidraw-room` server instead of Excalidraw's public
`oss-collab.excalidraw.com`.

The collab server URL (`VITE_APP_WS_SERVER_URL`) is a Vite env var compiled
into the static JS bundle at build time — it can't be overridden at
container runtime, hence the custom image instead of just using
`excalidraw/excalidraw:latest` directly.

## Build & push

```sh
podman build -t franchyze923/excalidraw:latest .
podman push franchyze923/excalidraw:latest
```

To pin a specific upstream Excalidraw version instead of `master`:

```sh
podman build --build-arg EXCALIDRAW_REF=v0.18.0 -t franchyze923/excalidraw:latest .
```

Deployed via `gitops/workloads/excalidraw/` in `frans-homelab`.
