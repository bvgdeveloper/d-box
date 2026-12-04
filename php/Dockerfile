FROM php:8.3-fpm-alpine

# Устанавливаем системные утилиты + shadow (для смены UID/GID)
RUN apk add --no-cache \
    bash \
    git \
    curl \
    unzip \
    zip \
    make \
    nano \
    shadow \
    xz \
    libstdc++

# Меняем UID и GID у www-data на 1000 (как у твоего пользователя в Manjaro)
RUN usermod -u 1000 -d /home/www-data -m www-data \
    && groupmod -g 1000 www-data \
    && git config --system --add safe.directory "*"

# Скрипт для быстрой установки PHP-расширений
ADD https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin/

RUN chmod +x /usr/local/bin/install-php-extensions && \
    install-php-extensions \
    bcmath \
    bz2 \
    calendar \
    exif \
    ftp \
    gd \
    gettext \
    gmp \
    igbinary \
    imagick \
    intl \
    ldap \
    mysqli \
    opcache \
    pcntl \
    pdo_mysql \
    pdo_pgsql \
    redis \
    soap \
    sockets \
    sysvmsg \
    sysvsem \
    sysvshm \
    tidy \
    uuid \
    vips \
    xdebug \
    xsl \
    zip

# Установка Composer
COPY --from=composer:latest /usr/bin/composer /usr/local/bin/composer

# Установка глобальных CLI-тулзов (как в Devilbox)
RUN curl -O https://spatie.github.io/ray/download/ray.phar && chmod +x ray.phar && mv ray.phar /usr/local/bin/ray

# --- nvm (скрипт лежит в образе, версии Node — в volume пользователя) ---
ENV NVM_DIR=/home/www-data/.nvm
RUN git clone --depth 1 https://github.com/nvm-sh/nvm.git /usr/local/share/nvm \
    && cd /usr/local/share/nvm && git checkout -q $(git describe --abbrev=0 --tags) \
    && mkdir -p /home/www-data/.nvm \
    && chown -R www-data:www-data /home/www-data

WORKDIR /var/www/html