#!/bin/bash

# Script to create many branches with commits exposing random secrets

secret_types=("GCP_API_KEY=AIza" "GITLAB_TOKEN=glpat-" "MYSQL_CONNECTION_STRING=mysql://user:" "SLACK_TOKEN=xoxb-" "DOCKER_PAT=dckr_pat_" "password=" "JWT_TOKEN=eyJfake" "API_KEY=sk_live_")

num_branches=100

for i in $(seq 1 $num_branches); do
    type_index=$(( (i-1) % ${#secret_types[@]} ))
    random_suffix=$(head /dev/urandom | tr -dc A-Za-z0-9 | head -c 8)
    secret="${secret_types[$type_index]}$random_suffix"
    
    git checkout -b "branch_$i"
    echo "$secret" > secret_$i.txt
    git add secret_$i.txt
    git commit -m "Add exposed secret in branch_$i"
done

git checkout master