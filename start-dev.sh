#!/usr/bin/env bash

docker compose -f docker-compose.dev.yaml up --build -d

xdg-open http://localhost:3000
