#!/bin/bash

# Script to create multiple branches with commits exposing random secrets

branches=("feature/secret1" "feature/secret2" "feature/secret3" "bugfix/exposed" "hotfix/token")
secrets=("GCP_API_KEY=AIzaSyD1234567890abcdef1234567890abcdef" "GITLAB_TOKEN=glpat-1234567890abcdef1234567890abcdef" "MYSQL_CONNECTION_STRING=mysql://user:secretpass@localhost/db" "SLACK_TOKEN=xoxb-1234567890-1234567890-abcdef1234567890" "DOCKER_PAT=dckr_pat_abcdef1234567890abcdef1234567890")

for i in "${!branches[@]}"; do
    git checkout -b "${branches[$i]}"
    echo "${secrets[$i]}" > secret_$i.txt
    git add secret_$i.txt
    git commit -m "Add exposed secret in ${branches[$i]}"
done

git checkout master