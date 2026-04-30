#!/bin/bash

echo "Testando Cofre Digital..."

docker build -f docker/Dockerfile -t cofre-digital-local .

docker run -d --name cofre-test \
 -p 5000:5000 \
 -e ENVIRONMENT=test \
 -e DB_HOST=test-db \
 -e DB_USER=test_user \
 -e DB_PASSWORD=test_password \
 -e EXTERNAL_API_KEY=test_key \
 cofre-digital-local

sleep 5

curl http://localhost:5000/
curl http://localhost:5000/database
curl http://localhost:5000/api-key

docker stop cofre-test
docker rm cofre-test