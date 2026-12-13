Compares data of Roovee and OpenStreetMap.

Code based on [NextbikeOSM](https://github.com/starsep/NextbikeOSM)

Website at https://starsep.com/RooveeOSM/

## Docker
```
docker build -t rooveeosm .
docker run --rm \
    -v "$(pwd)/cache:/app/cache" \
    --env FORGEJO_HOST=git.example.com:22 \
    --env FORGEJO_DEPLOY_KEY="$(base64 -w0 deploy_key)" \
    --env TZ=Europe/Warsaw \
    -t rooveeosm
```
