This chart was created by Kompose
## GETTING STARTED

- Copy everything in secrets-example into secrets folder
- Create a cloudflare tunnel and copy it's token into cloudflare-secrets.yaml's tunnel-token
- Create a cloudflare api dns and copy it's token into cloudflare-secrets.yaml's api-token
- Add your dns to dns-config
- In cloudflare, make sure to create a route for <*.DOMAIN_NAME> which has a "service URL" set to "https://lestounes-traefik:443" and disable  tls verification so traefik's tls work
- execute bash ./install.sh
- this will launch the app
## Manual set-up
- Install k3s or other cluster: ```curl -sfL https://get.k3s.io | sh -```
- make sure that your KUBECONFIG is pointing at ~/.kube/config : ```Look at install-k3s.sh```
- install fluxcd command: ```curl -s https://fluxcd.io/install.sh | sudo bash```
- execute ```flux install``` to mount flux to your cluster
- Copy everything in secrets-example into secrets folder
- Fill the secrets and configmaps with your own data in the secrets folder
- Execute ```kubectl apply -f <FILE>``` on every file inside secrets folder to mount the secrets and configmap
- In the flux folder, Execute ```kubectl apply -f <FILE>``` on every file to start the cluster syncing

## How to stop
- Delete everything in the namespace that flux/helmrelease.yaml's metadata namespace corresponds to : ```kubectl delete --all all -n <NAMESPACE>```
- Or you can destroy the flux installation with ```flux uninstall```


## PROPERTIES:
you can can change the domain and other stuff in ```values.yaml```
