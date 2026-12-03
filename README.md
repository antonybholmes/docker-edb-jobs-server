# docker-edb-job-server

Handles job submissions for tasks that need to be run in the background.

## Mounting volume optional add filesystem if it does not exist

1. lsblk
2. sudo mkfs.xfs /dev/nvme1n1
3. sudo mkdir -p /data
4. sudo mount -t xfs /dev/nvme1n1 /data

### Load in fstab

UUID=$(sudo blkid -s UUID -o value /dev/nvme1n1)
echo "UUID=$UUID /data xfs defaults,nofail 0 2" | sudo tee -a /etc/fstab

# Run to ensure image can write to external store:

sudo chown -R ubuntu:ubuntu /data
sudo chmod 755 /data

# Install prerequisites and add Docker's official GPG key

sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:

sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

# Install Docker Engine, CLI, Containerd, and Docker Compose

sudo apt-get update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

sudo systemctl status docker
sudo systemctl start docker

sudo groupadd docker
sudo usermod -aG docker $USER
docker run hello-world

### Make key for github

ssh-keygen -t ed25519 -C "antony@antonyholmes.dev"
cat ~/.ssh/id_ed25519.pub

# fix ssh socket

eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
ssh-add -l

git clone git@github.com:antonybholmes/docker-edb-jobs-server.git
