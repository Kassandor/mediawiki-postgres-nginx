# MediaWiki Stack (PostgreSQL + NGINX)

This project provides a Docker-based MediaWiki stack with PostgreSQL and NGINX.

MediaWiki, PostgreSQL, NGINX, Docker Compose stack.

---

## 0. Prepare environment

Read `env-example.txt` and create your `.env` file in the project root:

```sh
cp env-example .env
```

Fill required variables before starting containers.

---

## INSTALLATION GUIDE FOR HUMAN!


### 1. Start containers

```sh
docker compose up -d --build
```

### 2. Open setup in browser

Complete the MediaWiki installation wizard.

### 3. Download LocalSettings.php

At the end of installation, download the generated LocalSettings.php file.

Place it into the project root directory.

### 4. Mount LocalSettings.php

Uncomment or add the following line in docker-compose.yml:

```yml
- ./LocalSettings.php:/var/www/html/LocalSettings.php:ro
```

### 5. Restart containers

```sh
docker compose restart
```

---

## NOTES

- LocalSettings.php is required for MediaWiki to run.
- Do not lose this file — it contains all configuration.
- PostgreSQL data is persisted via Docker volumes.
