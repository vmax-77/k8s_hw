# Развертывание через Ansible

## 📌 Описание
Данный Ansible playbook автоматически разворачивает на сервере `ai.hse.akhcheck.ru`:
* Nginx в режиме reverse‑proxy (порт 20000 + <user_id>)
* PostgreSQL (контейнер с БД)
* Backend и Frontend приложения из вашего Docker Compose проекта
Playbook идемпотентен – при повторном запуске не вносит изменений, что соответствует главному критерию задания.


## 📁 Структура папки cms/ansible
```
cms/ansible/
├── ansible.cfg                     # конфигурация Ansible
├── inventory.ini                   # инвентори с параметрами сервера
├── playbook.yml                    # основной playbook
├── vars/
│   └── main.yml                    # зашифрованные секреты (пароль БД, токен GitLab)
└── (остальные файлы не требуются)
```

## 🔐 Управление секретами (Ansible Vault)
Все конфиденциальные данные (пароль PostgreSQL, GitLab access token) зашифрованы с помощью `ansible-vault` с паролем `secret`.

Для шифрования использована команда:
```bash
ansible-vault encrypt_string 'значение' --name 'имя_переменной' --vault-password-file <(echo -n secret)
```
При запуске playbook необходимо указать флаг `--ask-vault-pass` и ввести пароль `secret`.

## 🚀 Запуск playbook
1. Убедитесь, что находитесь в папке cms/ansible.
2. Выполните команду:
```bash
ansible-playbook playbook.yml -i inventory.ini --ask-pass --ask-vault-pass
```
3. Введите SSH пароль пользователя `ai2026-hse-024`.
4. Введите Vault пароль – `secret`.
Playbook выполнит:

* Клонирование репозитория (ветка `task-deploy`)
* Создание файла `.env` с паролем БД
* Создание конфигурации `nginx.conf`
* Генерацию `docker-compose.override.yml` (добавляет nginx и сеть)
* Остановку старых контейнеров (если есть)
* Запуск всех сервисов через `docker compose up -d`

## 🌐 Доступ к приложению
После развертывания приложение доступно по адресу:
```
http://ai.hse.akhcheck.ru:20000<user_id>
```