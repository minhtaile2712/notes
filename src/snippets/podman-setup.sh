echo 'unqualified-search-registries = ["docker.io"]' |
  sudo tee /etc/containers/registries.conf.d/99-unqualified.conf

sudo dnf install -y podman-compose
sudo sed -i.bk '/^\[engine\]/a compose_warning_logs = false' \
  /usr/share/containers/containers.conf # supress warning

sudo dnf install -y podman-docker
sudo touch /etc/containers/nodocker # supress warning
