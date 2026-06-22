FROM php:8.4.0-apache
COPY --from=mlocati/php-extension-installer:latest \
    /usr/bin/install-php-extensions \
    /usr/local/bin/

RUN install-php-extensions \
    gd \
    mysqli \
    pdo_mysql

COPY --chown=www-data:www-data . /var/www/html

