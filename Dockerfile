FROM mediawiki:1.45-fpm-alpine

RUN apk update && apk add \
    libpq-dev \
 && docker-php-ext-install pgsql pdo_pgsql \
 && rm -rf /var/lib/apt/lists/*
