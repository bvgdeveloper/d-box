FROM php:8.3-fpm-alpine

# Устанавливаем системные утилиты (git, curl, zip, bash и т.д.)
RUN apk add --no-cache \
    bash \
    git \
    curl \
    unzip \
    zip \
    make \
    nano

# Скрипт для быстрой установки PHP-расширений
ADD https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin/

RUN chmod +x /usr/local/bin/install-php-extensions && \
    install-php-extensions \
    bcmath \
    bz2 \
    calendar \
    exif \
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
RUN curl -O https://spatie.github.io/ray/download/ray.phar && chmod +x ray.phar && mv ray.phar /usr/local/bin/ray \
    && curl -sS https://raw.githubusercontent.com/composer/installers/master/scripts/installer | php -- --install-dir=/usr/local/bin --filename=composer

WORKDIR /var/www/html