# faster-nodejs

Node.js on top of `mikehajj/faster-nginx` (Ubuntu 24.04 + nginx + certbot).

### Base
- `mikehajj/faster-nginx:latest`

### Packages
- Node.js 20.19.6 (official nodejs.org build, same release as `node:20.19`)
- npm
- corepack, with Yarn 1.22.22
- build-essential, python3, g++, make, libatomic1
- iputils-ping
- Nginx via `faster-nginx` (NGINX2Root / EC-3742 security rebuild)

### Image
```
mikehajj/faster-nodejs:latest
mikehajj/faster-nodejs:noble
mikehajj/faster-nodejs:24.04
```

### Build
Build and push `faster-ubuntu` → `faster-nginx` first, then:

```bash
docker build -t mikehajj/faster-nodejs:latest .
```

### Stack
```
ubuntu:24.04 → faster-ubuntu → faster-nginx → faster-nodejs
```
