# Description: This file is used to build the mariadb image.
# Author: maplepy
FROM alpine:3.18

LABEL maintainer="maplepy <croy@noreply42.invalid>"

# Install MariaDB
RUN apk update && apk upgrade && \
    apk --no-cache add mariadb mariadb-client && \
    rm -rf /var/cache/apk/*

# Expose the default MariaDB port
# EXPOSE 3306

# Copy the entrypoint script into the image
COPY entrypoint.sh /tmp/entrypoint.sh

# Set the default command to run when the container starts
ENTRYPOINT ["sh", "/tmp/entrypoint.sh"]
# ENTRYPOINT [ "ls", "-la", "/tmp" ]
