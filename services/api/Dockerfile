FROM php:8.4-cli
RUN apt-get update && apt-get install -y git unzip libpq-dev libzip-dev zip curl && rm -rf /var/lib/apt/lists/*
RUN docker-php-ext-install pdo pdo_pgsql zip
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer
WORKDIR /tmp/laravel
RUN composer create-project laravel/laravel:^12 . --no-dev --prefer-dist
WORKDIR /var/www/html
RUN mkdir -p /var/www/html
RUN cp -a /tmp/laravel/. /var/www/html/
WORKDIR /var/www/html
EXPOSE 8000
CMD ["php", "-S", "0.0.0.0:8000", "-t", "public"]
