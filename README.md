# OnePAM Playground — RDP

Ubuntu XRDP + Cinnamon desktop sandbox for the [OnePAM](https://onepam.com) playground.

Isolated RDP target for testing desktop session recording, clipboard policies, keystroke logging, and just-in-time credential provisioning. Multi-session, 24-bit color.

## Quick start

```bash
docker build -t onepam/playground-rdp .
docker run -d --name playground-rdp \
  -e DEMO_USER=demo \
  -e DEMO_PASSWORD=demo \
  -p 13389:3389 \
  --shm-size 256m \
  onepam/playground-rdp
```

Connect with any RDP client to `localhost:13389` (user: `demo`, password: `demo`).

## What's inside

| File | Purpose |
|------|---------|
| `Dockerfile` | Ubuntu 22.04 + XRDP + Cinnamon desktop environment |
| `entrypoint.sh` | Starts D-Bus, xrdp-sesman, and xrdp; applies credentials from env |

## Configuration

| Variable | Default | Description |
|----------|---------|-------------|
| `DEMO_USER` | `demo` | RDP login username |
| `DEMO_PASSWORD` | `demo` | RDP login password |

## Features

- **Cinnamon desktop** — familiar Windows-like taskbar and start menu
- **Multi-session** — each connection gets its own desktop (up to 20)
- **24-bit color** depth

## License

Proprietary — [OnePAM](https://onepam.com)
