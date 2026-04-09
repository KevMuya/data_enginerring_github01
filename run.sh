#!/bin/bash

# Exit on error
# set -u
# set -e
# set -x

# Stash org UUID
ORG_UUID="f75d3e43-655b-4512-acf0-6aefe8240143"
ENVR='b2bint'
tag="B2B"

CSV_FILE=pantheon-lightnest-upgrade



# Stash list of all Pantheon sites in the org
PANTHEON_SITES="$(terminus org:site:list -n ${ORG_UUID} --format=list --field=Name --tag=${tag})"

# Loop through each site in the list
while read -r PANTHEON_SITE_NAME; do

    echo "Checking '$PANTHEON_SITE_NAME'...\n"


    WF="$(terminus workflow:list $PANTHEON_SITE_NAME --format=json|jq '.[]|select(.workflow|startswith("Clone database to \"b2bint\""))')"

    # status="$(${WF}|jq -r ".[].status")"


    echo $WF

    
done <<< "$PANTHEON_SITES"
