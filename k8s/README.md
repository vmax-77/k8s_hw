# Развертывание приложения в Kubernetes

## Требования
- Docker
- Minikube (или любой другой Kubernetes-кластер)

## Порядок развертывания

### 1. Запустите Minikube
```bash
minikube start
minikube addons enable ingress
```

### 2. Соберите Docker-образы внутри Minikube
```bash
eval $(minikube docker-env)
cd docker-compose-template/backend
docker build -t backend:local .
cd ../frontend
docker build -t frontend:local .
cd ../..
```

### 3. Примените все манифесты
``` bash
kubectl apply -f k8s/
```
если не появляется ADDRESS, нужно включить ingress controller:
```bash
minikube addons enable ingress
```

### 4. Проверьте статус
```bash
kubectl get pods -n app-namespace
kubectl get svc -n app-namespace
kubectl get ingress -n app-namespace
```

### 5. Откройте приложение
```bash
minikube ip
```
Перейдите в браузере по адресу `http://<IP-адрес>/`:
* `http://<IP-адрес>/` – frontend
* `http://<IP-адрес>/api` – backend API
* `http://<IP-адрес>/db` – adminer (логин: `postgres`, пароль: `postgres`, сервер: `postgres-service`)