# faster-nodejs

Node.js on top of `mikehajj/faster-nginx` (Ubuntu 24.04 + nginx + certbot).

### Base
- `mikehajj/faster-nginx:latest`

### Packages
- Node.js **26.15.1** (official nodejs.org build; CVE-2026-143945 floor — build fails below this)
- npm
- Yarn 1.22.22 (npm global; Node 26 no longer ships corepack)
- build-essential, python3, g++, make, libatomic1
- iputils-ping
- Nginx via `faster-nginx` (NGINX2Root / EC-3742)

### Image
```
mikehajj/faster-nodejs:latest
mikehajj/faster-nodejs:26.15.1
mikehajj/faster-nodejs:26
```

### Build
Build and push `faster-nginx` first. Prefer CI on `master`. Local build only if the operator asks:

```bash
docker build -t mikehajj/faster-nodejs:latest .
```

### Stack
```
ubuntu:24.04 → faster-ubuntu → faster-nginx → faster-nodejs
```
