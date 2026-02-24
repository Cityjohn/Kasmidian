# Kasmidian — Always-on Obsidian for AI agents

> **Part of the [Aristos](https://github.com/Cityjohn/Aristos) system.** Aristos is a personal coaching framework where AI agents (Aris) read your Obsidian vault to coach you based on your actual journal entries. Kasmidian is the infrastructure piece that keeps that vault running 24/7 and accessible to those agents — even when your local machine is off.

> **This is a deployment configuration, not custom software.** It is a Docker Compose setup that deploys the official [kasmweb/obsidian](https://hub.docker.com/r/kasmweb/obsidian) image by [Kasm Technologies](https://kasmweb.com). All the browser-based virtual desktop functionality is provided entirely by KasmWeb — this repo just wires it up and configures it.

## What this is for

[Aristos](https://github.com/Cityjohn/Aristos) agents need constant, live access to your Obsidian vault — your daily notes, journal entries, commitments, and goals — so they can coach you based on what you've actually written rather than what you remember telling them. That only works if Obsidian is running somewhere all the time, not just when your laptop is open.

Kasmidian solves that. It runs Obsidian headlessly in a Docker container on a NAS or server, keeping it always on and always syncing. The vault mounted into the container is the same vault your agents read from. Use [Obsidian Sync](https://obsidian.md/sync) to keep your local copy in sync with it.

The result: your agents always have access to your notes. No local machine required.

---

**Headless always-running Obsidian in Docker** — accessed through your browser via a virtual desktop (KasmVNC). The `docker-compose.yml` here deploys the upstream [kasmweb/obsidian](https://hub.docker.com/r/kasmweb/obsidian) image (with a minor XFCE taskbar addition for window management) on a Synology NAS or any Docker host.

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
   mkdir -p ~/kasmidian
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

The vault directory (`~/kasmidian`) is mounted into the container so your notes persist and stay accessible to Aristos agents. This is the same path your agents read from — keeping it mounted and synced via [Obsidian Sync](https://obsidian.md/sync) is what makes the agent integration work.

No volume is mounted by default (to avoid startup issues). To persist data, add to `docker-compose.yml`:

```yaml
volumes:
  - ~/kasmidian:/home/kasm_user
```

Create `~/kasmidian` first. Note: an empty mount may require the container to have run once without it to populate defaults.

## Credits

This repo is just a deployment wrapper. All the real work is done by:

- **[Kasm Technologies](https://kasmweb.com)** — the [kasmweb/obsidian](https://hub.docker.com/r/kasmweb/obsidian) Docker image and [KasmVNC](https://github.com/kasmtech/KasmVNC) that make browser-based virtual desktops possible
- **[Obsidian](https://obsidian.md)** — the note-taking application being served inside the container
- **[Aristos](https://github.com/Cityjohn/Aristos)** — the coaching framework this is built to support

---

**For people who are trying their best.**

---

<p align="center">
  <a href="https://star-history.com/#Cityjohn/Kasmidian&Timeline" title="Star History">
    <img src="https://api.star-history.com/svg?repos=Cityjohn/Kasmidian&type=Date&theme=dark&transparent=true" alt="Star History Chart" width="500" />
  </a>
</p>

<p align="center">
  <img src="https://api.visitorbadge.io/api/visitors?path=https%3A%2F%2Fgithub.com%2FCityjohn%2FKasmidian&label=Visitors&labelColor=%23555555&countColor=%23d97706" alt="Visitors" />
</p>
