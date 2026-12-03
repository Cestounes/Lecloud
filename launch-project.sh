#!/bin/sh

argocd app create lestounes --repo https://github.com/Cestounes/Lecloud.git \
 --values values.yaml --path deployment \
  --dest-server https://kubernetes.default.svc \
   --dest-namespace default \
    --helm-set-string "APP_DOMAIN=$APP_DOMAIN"