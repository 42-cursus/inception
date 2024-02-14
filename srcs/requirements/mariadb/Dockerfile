# # Description: This file is used to build the mariadb image.
# # Author: maplepy
FROM alpine:3.18
# FROM debian:buster

LABEL maintainer="maplepy <croy@noreply42.invalid>"

# Install MariaDB
RUN apk --no-cache add mariadb mariadb-client
# RUN	apt-get update -y && apt-get upgrade -y \
# &&	apt-get install -y mariadb-server procps \
# &&	apt-get clean \
# &&	rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Copy the entrypoint script into the image
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
# COPY entrypoint.sh /tmp/entrypoint.sh

# Set the entrypoint script as executable
RUN chmod +x /usr/local/bin/entrypoint.sh
# RUN chmod +x /tmp/entrypoint.sh

# Expose the default MariaDB port
EXPOSE 3306

# RUN sed -i 's/bind-address/bind-address = 0.0.0.0 #/i' /etc/mysql/mariadb.conf.d/50-server.cnf

# Set the default command to run when the container starts
# CMD ["mysqld", "--user=mysql", "--console"]
# CMD ["/usr/local/bin/entrypoint.sh"]
ENTRYPOINT [ "/usr/local/bin/entrypoint.sh" ]
# ENTRYPOINT [ "/tmp/entrypoint.sh" ]
# ENTRYPOINT [ "ls", "-la", "/tmp" ]
