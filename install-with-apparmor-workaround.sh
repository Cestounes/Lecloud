#!/bin/sh
## TODO: Delete workaround when k3s creates new app-armor profile
echo 'kernel.apparmor_restrict_unprivileged_unconfined = 0' |
  sudo tee /etc/sysctl.d/99-apparmor-unconfined.conf
sudo sysctl --system
sudo bash ./install.sh