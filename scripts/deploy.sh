#!/bin/bash
set -e

echo "Starting deployment to $DEPLOY_SERVER"
echo "$SSH_PRIVATE_KEY" > /tmp/deploy_key
chmod 600 /tmp/deploy_key

scp -o StrictHostKeyChecking=no -i /tmp/deploy_key docker-compose.yml "$DEPLOY_USER@$DEPLOY_SERVER:~/docker-compose.yml"

ssh -o StrictHostKeyChecking=no -i /tmp/deploy_key "$DEPLOY_USER@$DEPLOY_SERVER" << EOF
  set -e

  echo "$CI_REGISTRY_PASSWORD" | docker login -u "$CI_REGISTRY_USER" --password-stdin "$CI_REGISTRY"

  docker-compose -f ~/docker-compose.yml pull

  docker-compose -f ~/docker-compose.yml down --remove-orphans

  docker-compose -f ~/docker-compose.yml up -d --force-recreate

  sleep 10
  curl --fail http://localhost:8000/ || exit 1
  echo "Deployment successful"
EOF

rm /tmp/deploy_key
echo "Deployment finished"