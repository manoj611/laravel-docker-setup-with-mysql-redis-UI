# Laravel Docker Boilerplate

Production-ready Laravel development environment powered by Docker.

This repository provides a complete Laravel setup with:

* Laravel
* React
* Tailwind CSS
* Laravel Breeze
* Docker
* Nginx
* MySQL 8.4
* Redis
* phpMyAdmin
* RedisInsight
* Queue Workers
* Laravel Scheduler

---

## Features

✅ Laravel + React + Tailwind CSS

✅ Laravel Breeze Authentication

✅ Dockerized Development Environment

✅ Nginx Web Server

✅ MySQL Database

✅ Redis Cache & Queue Driver

✅ phpMyAdmin Database Management

✅ RedisInsight GUI

✅ Dedicated Queue Worker Container

✅ Dedicated Scheduler Container

✅ Hot Module Reloading (Vite)

---

## Services Overview

| Service      | Container            | Purpose                 |
| ------------ | -------------------- | ----------------------- |
| App          | laravel_app_setup    | PHP/Laravel Application |
| Nginx        | laravel_nginx_setup  | Web Server              |
| Node         | laravel_node_setup   | Frontend/Vite           |
| MySQL        | laravel_mysql_ui     | Database                |
| phpMyAdmin   | laravel_phpmyadmin   | Database GUI            |
| Redis        | laravel_redis_ui     | Cache & Queue           |
| RedisInsight | laravel_redisinsight | Redis GUI               |
| Queue Worker | laravel_queue        | Queue Processing        |
| Scheduler    | laravel_scheduler    | Scheduled Tasks         |

---

## Access URLs

| Service             | URL                   |
| ------------------- | --------------------- |
| Laravel Application | http://localhost:8001 |
| Vite Dev Server     | http://localhost:5173 |
| phpMyAdmin          | http://localhost:8080 |
| RedisInsight        | http://localhost:5540 |

---

## Database Configuration

### MySQL Credentials

```env
DB_CONNECTION=mysql
DB_HOST=mysql
DB_PORT=3306
DB_DATABASE=laravel
DB_USERNAME=laravel
DB_PASSWORD=secret
```

### Root Credentials

```text
Username: root
Password: root
```

### Host Machine Access

```text
Host: 127.0.0.1
Port: 3307
Database: laravel
Username: laravel
Password: secret
```

---

## Redis Configuration

```env
CACHE_STORE=redis
QUEUE_CONNECTION=redis
SESSION_DRIVER=redis

REDIS_HOST=redis
REDIS_PASSWORD=null
REDIS_PORT=6379
```

---

## Project Setup

### 1. Clone Repository

```bash
git clone https://github.com/manoj611/laravel-docker-setup-with-mysql-redis-UI.git

cd laravel-docker-setup-with-mysql-redis-UI
```

### 2. Copy Environment File

```bash
cp .env.example .env
```

### 3. Build Containers

```bash
docker compose build
```

### 4. Start Containers

```bash
docker compose up -d
```

### 5. Install Composer Dependencies

```bash
docker compose exec app composer install
```

### 6. Generate Application Key

```bash
docker compose exec app php artisan key:generate
```

### 7. Run Migrations

```bash
docker compose exec app php artisan migrate
```

### 8. Install Frontend Dependencies

```bash
docker compose exec node npm install
```

---

## Docker Commands

### Start Containers

```bash
docker compose up -d
```

### Stop Containers

```bash
docker compose down
```

### Rebuild Containers

```bash
docker compose up -d --build
```

### View Running Containers

```bash
docker ps
```

### Laravel Artisan Commands

```bash
docker compose exec app php artisan
```

Example:

```bash
docker compose exec app php artisan migrate
```

### Composer Commands

```bash
docker compose exec app composer install
```

```bash
docker compose exec app composer update
```

### NPM Commands

```bash
docker compose exec node npm run build
```

```bash
docker compose exec node npm run dev
```

---

## Queue Worker

Queue worker runs automatically inside:

```text
laravel_queue
```

Command:

```bash
php artisan queue:work --tries=3
```

Check logs:

```bash
docker logs laravel_queue
```

---

## Scheduler

Scheduler runs automatically every minute inside:

```text
laravel_scheduler
```

Equivalent command:

```bash
php artisan schedule:run
```

Check logs:

```bash
docker logs laravel_scheduler
```

---

## phpMyAdmin Login

### Server

```text
mysql
```

### Username

```text
root
```

### Password

```text
root
```

---

## RedisInsight Setup

Open:

```text
http://localhost:5540
```

Create Connection:

```text
Host: redis
Port: 6379
```

---

## Useful Commands

Clear Cache

```bash
docker compose exec app php artisan optimize:clear
```

Run Seeder

```bash
docker compose exec app php artisan db:seed
```

Open Laravel Shell

```bash
docker compose exec app bash
```

Open MySQL Shell

```bash
docker compose exec mysql mysql -u root -proot
```

Restart Services

```bash
docker compose restart
```

---

## Technology Stack

* Laravel
* React
* Tailwind CSS
* Laravel Breeze
* PHP 8.x
* Nginx
* MySQL 8.4
* Redis 7
* Docker
* Docker Compose

---

## License

This project is open-sourced under the MIT license.
