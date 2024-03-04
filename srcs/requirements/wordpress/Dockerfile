# Use Debian Buster as base image
FROM debian:buster

# Update package repository and install necessary packages
RUN apt-get update -y && \
    apt-get upgrade -y && \
    apt-get install -y wget php7.3 php-fpm php-mysql mariadb-client php-mysqli

# Download WordPress and WP-CLI, and extract WordPress
RUN wget -O /usr/local/bin/wp https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x /usr/local/bin/wp && \
    wget -P /var/www https://fr.wordpress.org/wordpress-6.0-fr_FR.tar.gz && \
    tar -xvf /var/www/wordpress-6.0-fr_FR.tar.gz -C /var/www && \
    rm /var/www/wordpress-6.0-fr_FR.tar.gz

# Set ownership of WordPress directory
RUN chown -R root:root /var/www/wordpress

# Copy initialization script into the container
COPY ./tools/wp_init.sh /tmp/wp_init.sh

# Configure PHP-FPM to listen on port 9000
RUN echo "listen = 0.0.0.0:9000" >> /etc/php/7.3/fpm/pool.d/www.conf

# Set working directory
WORKDIR /var/www/wordpress

# Set entrypoint to the initialization script
ENTRYPOINT ["sh", "/tmp/wp_init.sh"]
