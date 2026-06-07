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
```

### 3. Примените все манифесты
``` bash
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/postgres.yaml
kubectl apply -f k8s/backend.yaml
kubectl apply -f k8s/frontend.yaml
kubectl apply -f k8s/adminer.yaml
kubectl apply -f k8s/ingress.yaml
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
Перейдите в браузере по адресу `http://<IP-адрес>/` (или `http://<IP-адрес>/api`, `http://<IP-адрес>/db`)