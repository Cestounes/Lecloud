This chart was created by Kompose
## GETTING STARTED

- Copy everything in secrets-example into secrets folder
- Create a cloudflare tunnel and copy it's token into cloudflare-secrets.yaml's tunnel-token
- Create a cloudflare api dns and copy it's token into cloudflare-secrets.yaml's api-token
- make sure to create a route for <*.DOMAIN_NAME> which has a "service URL" set to "https://lestounes-traefik:443" and disable  tls verification so traefik's tls work
## PROPERTIES:
you can can change the domain and other stuff in ```values.yaml```