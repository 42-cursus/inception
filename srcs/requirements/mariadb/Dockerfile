# Description: This file is used to build the mariadb image.
# Author: maplepy
FROM alpine:3.18

LABEL maintainer="maplepy <croy@noreply42.invalid>"

# Install MariaDB
RUN apk --no-cache add mariadb mariadb-client

# Copy the custom MariaDB configuration file
# COPY my_custom.cnf /etc/mysql/my.cnf

# Expose the default MariaDB port
EXPOSE 3306

# Set the default command to run when the container starts
CMD ["mysqld", "--user=mysql", "--console"]
