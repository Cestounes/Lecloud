#!/bin/sh
## set login
sudo argocd login --core
sudo kubectl port-forward svc/argocd-server -n argocd 80:443 --address 0.0.0.0 &