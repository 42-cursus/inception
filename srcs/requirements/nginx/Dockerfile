# Description: This file is used to build the nginx image.
# Author: maplepy
FROM alpine:3.13

LABEL maintainer="maplepy <croy@noreply42.invalid>"

RUN	apk update && \
    apk add --no-cache nginx openssl

RUN mkdir /etc/nginx/ssl
RUN openssl req -newkey rsa:4096 -x509 -sha256 -days 365 -nodes \
    -out /etc/nginx/ssl/croy.pem \
    -keyout /etc/nginx/ssl/croy.key \
    -subj "/C=FR/ST=Rhône/L=Lyon/O=42/OU=42/CN=croy"
# openssl: create a self-signed certificate
# req: certificate request and certificate generating utility
# -newkey rsa:4096: generate a new RSA key of 4096 bits
# -x509: output a x509 structure instead of a certificate request
# -sha256: use the sha256 hash function
# -days 365: the number of days to certify the certificate for
# -nodes: (No DES) don't encrypt the private key with a passphrase
# -out: the filename to write the newly created certificate to
# -keyout: the filename to write the newly created private key to
# -subj: the subject of the certificate
# C: Country (FR)
# ST: State (Rhône (69 la trik))
# L: Location (Lyon)
# O: Organization (42)
# OU: Organizational Unit (42)
# CN: Common Name (croy)

RUN mkdir -p /run/nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80 443

ENTRYPOINT ["nginx", "-g", "daemon off;"]
