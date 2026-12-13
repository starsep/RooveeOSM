#!/usr/bin/env bash
set -eu
date=$(/bin/date '+%Y%m%d')
# FORGEJO_DEPLOY_KEY: base64 encoded private SSH deploy key with write access to this repo
key_file=$(mktemp)
echo "$FORGEJO_DEPLOY_KEY" | base64 -d >"$key_file"
chmod 600 "$key_file"
export GIT_SSH_COMMAND="ssh -i $key_file -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new"
git clone "ssh://git@$FORGEJO_HOST/starsep/RooveeOSM.git" --depth 1 --branch generated output
rm -rf cache/overpass
uv run --no-dev --no-progress python main.py
cd output
git config user.name "RooveeOSMBot"
git config user.email "<>"
git add .
git commit -m "Update $date"
# pushing to generated triggers .forgejo/workflows/deploy.yml (sync to Bunny S3)
git push origin generated
