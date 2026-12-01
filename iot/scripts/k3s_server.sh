#!/bin/bash

set -e

apt-get update
apt-get install -y curl

curl -sfL https://get.k3s.io -o /tmp/k3s_install.sh

INSTALL_K3S_EXEC="server --node-ip=192.168.56.110 --advertise-address=192.168.56.110" \
sh /tmp/k3s_install.sh

test -s /var/lib/rancher/k3s/server/node-token

systemctl is-active --quiet k3s
