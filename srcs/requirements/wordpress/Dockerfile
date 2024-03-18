# Description: This file is used to build the wordpress image.
# Author: maplepy
FROM alpine:3.13

LABEL maintainer="maplepy <croy@noreply42.invalid>"

RUN apk update && \
    apk add --no-cache mariadb-client \
    php7 php-phar php-json php-curl php-fpm php-mysqli php-iconv

RUN addgroup nginx && adduser -S -G nginx nginx

COPY www.conf /etc/php7/php-fpm.d/www.conf

ADD https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar /usr/bin/wp
RUN chmod +x /usr/bin/wp

WORKDIR /var/www/html

EXPOSE 9000

COPY entrypoint.sh /tmp/entrypoint.sh
ENTRYPOINT ["sh", "/tmp/entrypoint.sh"]
