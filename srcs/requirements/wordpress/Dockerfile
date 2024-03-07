FROM alpine:3.13

RUN apk update
RUN apk add --no-cache --quiet --update curl bash vim
RUN apk add --no-cache --quiet --update mariadb-client
RUN apk add --no-cache --quiet --update php7 php-phar \
    php-json php-curl php-fpm php-mysqli php-iconv

RUN addgroup nginx && adduser -S -G nginx nginx
# RUN adduser -S nginx && addgroup -S nginx

COPY www.conf /etc/php7/php-fpm.d/www.conf

# RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
# RUN chmod +x wp-cli.phar
# RUN cp wp-cli.phar /usr/bin/wp

# phind
# RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
#     chmod +x wp-cli.phar && \
#     mv wp-cli.phar /usr/local/bin/wp

ADD https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar /usr/bin/wp
RUN chmod +x /usr/bin/wp

WORKDIR /var/www/html
# WORKDIR /var/www/html/wordpress

COPY entrypoint.sh /tmp/entrypoint.sh
ENTRYPOINT ["sh", "/tmp/entrypoint.sh"]
