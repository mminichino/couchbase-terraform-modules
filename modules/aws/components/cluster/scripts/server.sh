#!/bin/bash

exec > /var/log/host_init.log 2>&1

FLAG_FILE="/etc/default/.host_init_complete"

if [ -f "$FLAG_FILE" ]; then
  echo "Init script finished, skipping."
  exit 0
fi

apt update -y
apt upgrade -y

apt install -y wget curl gnupg2 software-properties-common jq unzip zip net-tools
apt install -y \
    build-essential git \
    libssl-dev zlib1g-dev libbz2-dev \
    libreadline-dev libsqlite3-dev \
    libncursesw5-dev xz-utils tk-dev \
    libxml2-dev libxmlsec1-dev \
    libffi-dev liblzma-dev uuid-dev

snap install astral-uv --classic

curl -OLs --output-dir /tmp https://github.com/asdf-vm/asdf/releases/download/v0.19.0/asdf-v0.19.0-linux-amd64.tar.gz
tar xzvf /tmp/asdf-v0.19.0-linux-amd64.tar.gz -C /usr/local/bin
rm /tmp/asdf-v0.19.0-linux-amd64.tar.gz

export HOME=/root

cat << 'EOF' >> $HOME/.bashrc
export PATH=$HOME/.asdf/shims:$PATH
export PATH=/opt/couchbase/bin:$PATH
export PATH=$HOME/.local/bin:$PATH
EOF

export PATH=$HOME/.asdf/shims:$HOME/.local/bin:$PATH

asdf plugin add python
asdf install python 3.12.13
asdf reshim
asdf set -u python 3.12.13
uv tool install https://github.com/mminichino/host-prep-lib/releases/download/${host_prep_version}/pyhostprep-${host_prep_version}-py3-none-any.whl
uv tool install ansible-core --with ansible

%{ if use_package_file ~}
# Couchbase Server is installed from an uploaded package after cloud-init completes.
# Prepare the host now; the provisioner calls install-cbs-package with the uploaded file.
bundlemgr -b Base Chrony Firewall THP

cat << 'EOF' > /usr/local/sbin/install-cbs-package
#!/bin/bash
set -euo pipefail

PACKAGE="$1"

if [ ! -f "$PACKAGE" ]; then
  echo "Package file $PACKAGE not found" >&2
  exit 1
fi

export HOME=/root
export PATH=$HOME/.asdf/shims:$HOME/.local/bin:/opt/couchbase/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
export DEBIAN_FRONTEND=noninteractive

{
  echo "Installing Couchbase Server from $PACKAGE"
  apt-get install -y "$PACKAGE"
  bundlemgr -b CBDataDisk
  rm -f "$PACKAGE"
  echo "Couchbase Server package install complete"
} 2>&1 | tee -a /var/log/host_init.log
EOF
chmod 755 /usr/local/sbin/install-cbs-package
%{ else ~}
bundlemgr -b CBS -V ${version}
%{ endif ~}

curl -fsSL -o /tmp/cbctl.tar.gz "https://github.com/mminichino/cbctl/releases/download/${cbctl_version}/cbctl_Linux_x86_64.tar.gz"
tar -xzf /tmp/cbctl.tar.gz -C /usr/local/bin cbctl
chmod 755 /usr/local/bin/cbctl
rm -f /tmp/cbctl.tar.gz

touch "$FLAG_FILE"
