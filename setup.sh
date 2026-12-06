#!/usr/bin/env bash
set -e

mkdir -p ./ollama-data ./nginx/certs ./nginx/logs "$HOME/ai-sandboxes/antigravity-agent-1"
chmod +x ./antigravity/start-agy.sh

if [ ! -f .env ]; then
  cp .env.example .env
  echo "Created .env from .env.example - edit .env with your private settings."
fi

if grep -qi microsoft /proc/version; then
  sudo cp ./wsl/wsl.conf /etc/wsl.conf
  echo "Updated /etc/wsl.conf - run 'wsl --shutdown' in Windows PowerShell to apply."
fi

if command -v apt-get >/dev/null 2>&1; then
  sudo apt-get update && sudo apt-get install -y fail2ban
  sudo cp ./fail2ban/jail.local /etc/fail2ban/jail.local
  sudo systemctl enable --now fail2ban
  sudo systemctl restart fail2ban
fi

docker compose up -d
docker ps
