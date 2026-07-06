# Simple Docker Load Balancer Demo

This project demonstrates a three-container load balancing setup:

- `load_balancer`: an Nginx reverse proxy running on Debian slim
- `worker1`: a tiny Rails API app running on Ruby slim
- `worker2`: the same tiny Rails API app running on Ruby slim

The load balancer listens on `http://localhost:8080` and proxies requests to the two Rails workers.

## Versions

- Debian: `trixie-slim` (Debian 13 stable slim)
- Ruby image: `ruby:4.0-slim-trixie`
- Rails: `~> 8.1.0`

## Run The Demo

```sh
./demo.sh
```

The script builds and starts the three containers, then sends repeated requests to the load balancer. The responses include the worker name and hostname, so you can see traffic being distributed between `worker1` and `worker2`.

## Useful Commands

```sh
docker build -t simple-lb-demo-load-balancer:latest ./load_balancer
docker build -t simple-lb-demo-worker:latest ./worker
docker compose up -d
docker compose ps
curl http://localhost:8080/
docker compose down
```
