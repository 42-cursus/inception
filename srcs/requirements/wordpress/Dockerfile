# Description: This file is used to build the wordpress image.
# Author: maplepy
FROM alpine:3.18
# FROM debian:buster

RUN apk update && apk add --no-cache \
    apache2 \
    apache2-utils \
    php \
    php-apache2 \
    php-mysqli \
    php-curl \
    php-json \
    php-opcache \
    php-zlib \
    php-gd \
    php-xml \
    php-dom \
    php-session \
    php-ctype \
    php-mbstring \
    php-simplexml \
    php-tokenizer \
    php-xmlwriter \
    mysql-client \
    curl \
    tar \
    gzip \
    nginx \
    && rm -rf /var/cache/apk/*
# RUN apt-get update -y	\
#     && apt-get -y upgrade	\
#     && apt-get install -y wget	\
#     && apt-get install php7.3 php-fpm php-mysql mariadb-client -y	\
#     && apt-get install -y php-mysqli

RUN mkdir -p /var/www/html

RUN wget https://wordpress.org/latest.tar.gz -P /var/www	\
    && tar -xvf /var/www/latest.tar.gz -C /var/www	\
    && rm /var/www/latest.tar.gz

# RUN wget https://wordpress.org/latest.tar.gz -O /tmp/wordpress.tar.gz && \
#     tar -xzf /tmp/wordpress.tar.gz -C /var/www/html --strip-components=1 && \
#     rm /tmp/wordpress.tar.gz


# RUN wget https://fr.wordpress.org/wordpress-6.0-fr_FR.tar.gz -P /var/www	\
#     && wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar	\
#     && chmod +x wp-cli.phar	\
#     && mv wp-cli.phar /usr/local/bin/wp

COPY nginx.conf /etc/nginx/nginx.conf


RUN chown -R nginx:nginx /var/www/html

# Clean up
RUN apk del curl tar gzip && \
    rm -rf /var/cache/apk/*

# RUN cd /var/www && tar -xvf wordpress-6.0-fr_FR.tar.gz && rm wordpress-6.0-fr_FR.tar.gz
# RUN chown -R root:root /var/www/wordpress
# COPY ./tools/wp_init.sh /tmp/wp_init.sh
# WORKDIR /var/www/wordpress
# RUN echo "listen = 0.0.0.0:9000" >> /etc/php/7.3/fpm/pool.d/www.conf
# ENTRYPOINT ["sh", "/tmp/wp_init.sh"]

# Expose port 80 for Nginx
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
