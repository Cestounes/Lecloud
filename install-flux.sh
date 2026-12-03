#!/bin/sh
sudo curl -s https://fluxcd.io/install.sh | sudo bash
sudo flux check --pre
sudo flux install