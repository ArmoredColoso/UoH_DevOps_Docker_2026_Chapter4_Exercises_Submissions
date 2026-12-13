#!/bin/sh

set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

GITHUB_REPO=$1
DOCKER_IMAGE=$2

REPO_DIR=$(basename "$GITHUB_REPO")

git clone "https://github.com/${GITHUB_REPO}.git"

docker build -t "$DOCKER_IMAGE" "./$REPO_DIR"

echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

docker push "$DOCKER_IMAGE"
