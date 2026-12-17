# 1. Update system and install Docker
sudo apt-get update && sudo apt-get install -y docker.io curl apt-transport-https
sudo systemctl enable --now docker
sudo usermod -aG docker ubuntu

# 2. Install kubectl
curl -LO "https://k8s.io(curl -L -s https://k8s.io)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm kubectl

# 3. Install kind
curl -Lo ./kind https://k8s.io
chmod +x ./kind
sudo mv ./kind /usr/local/bin/kind

# 4. Install Helm
curl https://githubusercontent.com | bash
