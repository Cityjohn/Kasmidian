# Self hosted Obsidian in the browser

**Headless Always running (and syncing) Obsidian in Docker** – run Obsidian in a container and access it through your browser via a virtual desktop (KasmVNC). No local Obsidian install required; ideal for NAS, servers, or remote access.

This project uses a custom image based on [kasmweb/obsidian](https://hub.docker.com/r/kasmweb/obsidian), adding an XFCE taskbar for window management. It is designed for headless deployments on Synology NAS (or any Docker host).

**AI agent integration** – Keep Obsidian running 24/7 so AI agents (e.g. OpenClaw, ZeroClaw) have constant access to your vault. Use [Obsidian Sync](https://obsidian.md/sync) to keep the remote vault in sync with your local one. Your agents can always see what you’ve written—personal logs, daily notes, and all—and stay up to date with your thinking.

## Installation

**Prerequisites:** Docker and Docker Compose on your host (Synology NAS, Linux server, etc.).

1. Clone or copy this project to your host.

2. Create `.env` from the example and set your VNC password:
   ```bash
   cp .env.example .env
   # Edit .env and set VNC_PW to your desired password
   ```

3. Create the vault directory (used by the volume mount):
   ```bash
   mkdir -p ~/obsidian-remote
   ```

4. Build and start the container:
   ```bash
   docker compose up -d --build
   ```
   On Synology, use the full path for Docker Compose:
   ```bash
   /usr/local/bin/docker-compose up -d --build
   ```

5. Open `https://<your-host-ip>:6901` in your browser and log in with `kasm_user` and your `VNC_PW`. Accept the self-signed certificate warning if prompted.

## Access

| URL | Login |
|-----|-------|
| `https://synology-ip:6901` | User: `kasm_user` · Password: from `VNC_PW` in `.env` |

Accept the self-signed certificate warning in your browser.

### Changing credentials

Edit `.env` to set `VNC_USER` and `VNC_PW` (username is fixed as `kasm_user` by Kasm; the variable is for reference). Then redeploy:

```bash
/usr/local/bin/docker-compose up -d --force-recreate
```

Keep `.env` out of version control (it's in `.gitignore`).

## Data

No volume is mounted by default (to avoid startup issues). To persist data, add to `docker-compose.yml`:

```yaml
volumes:
  - ~/obsidian-remote:/home/kasm_user
```

Create `~/obsidian-remote` first. Note: an empty mount may require the container to have run once without it to populate defaults.

## Credits

This project builds on:

- **[Obsidian](https://obsidian.md)** — the note-taking application
- **[Kasm Technologies](https://kasmweb.com)** — the [kasmweb/obsidian](https://hub.docker.com/r/kasmweb/obsidian) Docker image (Obsidian in a browser) and [KasmVNC](https://github.com/kasmtech/KasmVNC) for web streaming

---

<p align="center">
  <a href="https://star-history.com/#Cityjohn/Obsidian-remote&Timeline" title="Star History">
    <img src="https://api.star-history.com/svg?repos=Cityjohn/Obsidian-remote&type=Date&theme=dark&transparent=true" alt="Star History Chart" width="500" />
  </a>
</p>

<p align="center">
  <img src="https://api.visitorbadge.io/api/visitors?path=https%3A%2F%2Fgithub.com%2FCityjohn%2FObsidian-remote&label=Visitors&labelColor=%23555555&countColor=%23d97706" alt="Visitors" />
</p>
