#!/bin/bash/

set -e

apt-get update
apt-get install -y curl

curl -sfL https://get.k3s.io | \

INSTALL_K3S_EXEC="server --node-ip=192.168.56.110 --advertise-address=192.168.56.110" \
sh -
