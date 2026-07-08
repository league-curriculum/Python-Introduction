# Docker / Swarm preview deployment

Publishes this site to **https://intropy.jtlapp.net** on the `swarm1` Docker
Swarm, routed + TLS-terminated by [caddy-docker-proxy](https://github.com/lucaslorentz/caddy-docker-proxy)
via the `caddy` deploy labels in [`stack.yml`](stack.yml).

This is an independent preview. It does **not** touch GitHub Pages or the
`master` branch. The GitHub Pages site (served at the `/Python-Introduction/`
subpath) is unaffected.

## Layout

| File | Purpose |
|------|---------|
| `Dockerfile` | Multi-stage: builds the Hugo site (extended), serves it with nginx. `baseURL` is overridden to the preview domain root. |
| `nginx.conf` | Pretty-URL routing, gzip, long-cache for `/vendor/`. |
| `stack.yml` | Swarm stack: Caddy labels for `intropy.jtlapp.net`, joins the external `caddy` network, pinned to the manager node. |

## Deploy

The image is built directly on the swarm **manager** (`swarm1`) and the service
is pinned there (`node.role == manager`), so no image registry is required.
Run from the repo root:

```sh
export DOCKER_CONTEXT=swarm1

# 1. Build the image on the manager
docker build -t intropy-brython:latest -f docker/Dockerfile .

# 2. Deploy (or update) the stack
docker stack deploy --resolve-image=never -c docker/stack.yml intropy
```

Redeploy after changes by re-running both commands.

## Check status

```sh
export DOCKER_CONTEXT=swarm1
docker stack services intropy
docker service logs -f intropy_web
```

## Tear down

```sh
export DOCKER_CONTEXT=swarm1
docker stack rm intropy
```

Removing the stack drops the `intropy.jtlapp.net` route from Caddy.
