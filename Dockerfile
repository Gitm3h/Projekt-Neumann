# syntax=docker/dockerfile:1

FROM node:22-alpine AS assets
WORKDIR /app
COPY . .
RUN npm ci
RUN npm run build

FROM php:8.4-cli-alpine

RUN apk add --no-cache --virtual .build-deps \
        $PHPIZE_DEPS \
        libxml2-dev \
        libzip-dev \
        oniguruma-dev \
        postgresql-dev \
    && docker-php-ext-install -j"$(nproc)" \
        bcmath \
        dom \
        mbstring \
        pdo_pgsql \
        pgsql \
        zip \
    && apk del .build-deps \
    && apk add --no-cache libxml2 libzip oniguruma libpq

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

WORKDIR /var/www/html

COPY composer.json composer.lock ./
RUN composer install --no-dev --no-interaction --no-scripts --prefer-dist --optimize-autoloader

COPY . .
COPY --from=assets /app/public/build ./public/build

RUN php artisan package:discover --ansi \
    && chown -R www-data:www-data storage bootstrap/cache

COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENV PHP_CLI_SERVER_WORKERS=4

EXPOSE 8080
USER www-data

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
