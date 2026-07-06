#!/usr/bin/env sh
set -eu

compose() {
  docker compose "$@"
}

docker build -t simple-lb-demo-load-balancer:latest ./load_balancer
docker build -t simple-lb-demo-worker:latest ./worker

compose up -d

printf "\nWaiting for the load balancer"
until curl -fsS http://localhost:8080/health >/dev/null 2>&1; do
  printf "."
  sleep 1
done
printf "\n\n"

printf "Sending requests through http://localhost:8080\n\n"
i=1
while [ "$i" -le 12 ]; do
  printf "%02d  " "$i"
  curl -fsS http://localhost:8080/
  printf "\n"
  i=$((i + 1))
done

printf "\nContainer status:\n"
compose ps
