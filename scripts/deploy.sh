#!/bin/sh
set -e

echo "Starting deployment to $DEPLOY_SERVER"

# Копируем файл с приватным ключом
cp "$SSH_PRIVATE_KEY" /tmp/deploy_key
chmod 600 /tmp/deploy_key

# Копируем папку docker-compose-template на сервер
scp -o StrictHostKeyChecking=no -r -i /tmp/deploy_key \
    ./docker-compose-template \
    "$DEPLOY_USER@$DEPLOY_SERVER:~/"

# Выполняем команды на сервере
ssh -o StrictHostKeyChecking=no -i /tmp/deploy_key "$DEPLOY_USER@$DEPLOY_SERVER" << 'EOF'
  set -e
  cd ~/docker-compose-template
  docker-compose down --remove-orphans
  docker-compose up -d --build --force-recreate
  sleep 10
  curl --fail http://localhost:8000/ || exit 1
  echo "Deployment successful"
EOF

rm /tmp/deploy_key
echo "Deployment finished"