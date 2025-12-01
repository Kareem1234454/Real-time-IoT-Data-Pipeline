#!/bin/bash
set -e

echo "=================================================="
echo "   Setting up IoT Project on Azure VM"
echo "=================================================="

# 1. Install Docker & Docker Compose
echo "[INFO] Installing Docker..."
sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch="$(dpkg --print-architecture)" signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  "$(. /etc/os-release && echo "$VERSION_CODENAME")" stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# 2. Fix Permissions (so you don't need sudo for docker)
sudo usermod -aG docker $USER

# 3. Create .env if missing
if [ ! -f .env ]; then
    echo "[INFO] Creating .env from example..."
    cp .env.example .env
fi

# 4. Start the Project
echo "[INFO] Starting the project..."
# We use 'docker compose' (v2) not 'docker-compose' (v1)
sudo docker compose -f infra/docker-compose.yml up -d --build

echo "=================================================="
echo "   SUCCESS! Project is running."
echo "   Access Dashboard at: http://<YOUR_VM_IP>:8501"
echo "=================================================="
