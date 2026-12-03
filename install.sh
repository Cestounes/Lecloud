#!/bin/sh

## INSTALL k3s

curl -sfL https://get.k3s.io | sh -


mkdir -p ~/.kube
sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
sudo chown "$(id -u):$(id -g)" ~/.kube/config
chmod 600 ~/.kube/config
export KUBECONFIG=~/.kube/config


sudo bash ./package-secrets.sh
sudo bash ./install-argocd.sh
sudo bash ./start-argo.sh
sudo bash ./launch-project.sh