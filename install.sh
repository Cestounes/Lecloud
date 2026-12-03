#!/bin/sh
sudo bash ./install-k3s.sh
sudo bash ./install-flux.sh
sudo bash ./package-secrets.sh
sudo bash ./launch-project.sh