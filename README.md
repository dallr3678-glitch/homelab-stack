# Homelab Stack

Private infrastructure-as-code repository for running local AI models, reverse proxies, security hardening, and isolated agent sandboxes.

## Stack Overview
* **AI Runtime:** Ollama + Qwen (`docker-compose.yml` & `kube/ollama-deployment.yaml`)
* **Reverse Proxy & Rate Limiting:** NGINX (`nginx/nginx.conf`)
* **Intrusion Prevention:** Fail2ban (`fail2ban/jail.local`)
* **Agent Sandboxes:** Antigravity (`antigravity/start-agy.sh`)
* **WSL2 Configs:** Ubuntu systemd & Windows host resource caps (`wsl/`)

---

## Fresh Machine Setup
1. Clone the repository and enter the directory:
   ```bash
   git clone git@github.com:dallr3678-glitch/homelab-stack.git
   cd homelab-stack
   ```
2. Copy the environment template and add your local settings:
   ```bash
   cp .env.example .env
   nano .env
   ```
3. Run the automated setup script:
   ```bash
   ./setup.sh
   ```

---

## Daily Cheat Sheet

### Docker & Ollama / Qwen
* **Start stack in background:** `docker compose up -d`
* **Stop stack:** `docker compose down`
* **Check running containers:** `docker ps`
* **View Ollama logs:** `docker logs -f ollama`
* **Pull or update a Qwen model:** `docker exec -it ollama ollama pull qwen2.5:3b`
* **List downloaded models:** `docker exec -it ollama ollama list`

### Antigravity Sandbox (`agy`)
* **Start default sandbox (`antigravity-agent-1`):**
  ```bash
  ./antigravity/start-agy.sh
  ```
* **Start a custom named sandbox:**
  ```bash
  ./antigravity/start-agy.sh my-agent-2
  ```
* **List active sandboxes:** `sbx ls`

### Fail2ban & NGINX Security
* **Check Fail2ban status:** `sudo fail2ban-client status`
* **Check banned IPs on SSH or NGINX:**
  ```bash
  sudo fail2ban-client status sshd
  sudo fail2ban-client status nginx-limit-req
  ```
* **Test NGINX config syntax:** `docker exec nginx-proxy nginx -t`

### Kubernetes / K3s
* **Deploy Ollama to K3s:** `kubectl apply -f kube/ollama-deployment.yaml`
* **Check pods & services:** `kubectl get pods,svc`

### WSL2 Maintenance (Windows Host)
* Copy `wsl/.wslconfig.example` to `C:\Users\<YourWindowsUser>\.wslconfig`
* Restart WSL from Windows PowerShell to apply changes: `wsl --shutdown`

---

## Updating This Repository
```bash
git status          # Confirm no .env, keys, or data folders are tracked
git add .
git commit -m "Update homelab configs"
git push
```
