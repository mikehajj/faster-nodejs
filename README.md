# faster-nodejs

Node.js on top of `mikehajj/faster-nginx` (Ubuntu 24.04 + nginx + certbot).

### Base
- `mikehajj/faster-nginx:latest`

### Packages
- Node.js 20.x (NodeSource)
- npm
- iputils-ping

### Image
```
mikehajj/faster-nodejs:latest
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
