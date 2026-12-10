
## REQUIREMENTS
- you need atleast 25GB of space so instances don't crash.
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


## Potential issues:
### apache's POSTGRES instance keeps crashing:
first check the postgres's logs using ```kubectl get 
logs <POD_INSTANCE>```
#### if you see something like this in the logs:
```
x-x-x x:x:x.x GMT [93] FATAL:  could not signal for checkpoint: Permission denied
x-x-x x:x:x.x GMT [1] LOG:  startup process (PID 93) exited with exit code 1
x-x-x x:x:x.x GMT [1] LOG:  aborting startup due to startup process failure
x-x-x x:x:x.x GMT [1] LOG:  database system is shut down
```
then the issue might be a new app-armor restriction loaded with the new kernel.
#### check apparmor:
```
sudo dmesg | grep -i apparmor
```
if you see any error mentioning "signal" which comes from "posgres". Your app-armor might be blocking a crucial intra-signal used by the database.
#### if you're using k3s:
according to [this](https://github.com/k3s-io/k3s/issues/15079) issue the profile should be included with the new version of containerd after v1.37.2+k3s1. if it's not, proceed with the workoutaround step
#### workaround:
if you're having issue decribed about, you can work around it by executing the following lines:
```bash
echo 'kernel.apparmor_restrict_unprivileged_unconfined = 0' |
  sudo tee /etc/sysctl.d/99-apparmor-unconfined.conf
sudo sysctl --system
```