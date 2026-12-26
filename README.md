# inception

> Small WordPress website served by Nginx, WordPress/php-fpm and MariaDB containers.

42 school project (cursus).

## Overview

This project's goal is to create a website using Docker images that we will need to create. The website will be a simple one, with a few pages, and will be hosted on the machine that runs the Docker containers.

## Build / Setup

Requires Docker with `docker-compose`. Copy `srcs/.env.example` to `srcs/.env` and fill in the values.

```bash
git clone https://github.com/42-cursus/inception.git
cd inception
make          # creates ~/data and builds and starts the containers
```

## Usage

The site is served on port 443 (self-signed certificate).

```bash
make show     # containers, networks, volumes, images, logs
make logs     # start and follow logs
make down
make clean    # removes containers, images, volumes and ~/data (sudo)
make purge    # clean, then prune ALL unused Docker resources on the host
```

## Structure

```
Makefile
srcs/docker-compose.yml
srcs/requirements/    mariadb/, nginx/, wordpress/
```

## Subject notes

### Guidelines

- Needs to run on a VM.
- Any file should be in a `srcs` directory.
- A `Makefile` to build the Docker images using `docker-compose.yml`.
- A `docker-compose.yml` to run the containers.
- You will use `docker compose` to run the containers.
- `restart: unless-stopped` (containers have to restart in case of a crash).
- `network: host` or using `--link`/`links` is forbidden.
- `latest` tag is forbidden.
- No password in `Dockerfiles`.
- Needs to use `environment variables` (use `.env` file at the root of `srcs`).
- The `Nginx` should be the only entry point for the website (port `443` using TLSv1.2 or TLSv1.3).

### Images

- Name should be the same as the service.
- Each service in its own dedicated container.
- Built from penultimate (2nd to last) version of `Alpine` or `Debian`.
- One `Dockerfile` per service.
- `Dockerfiles` should be called in the `docker-compose.yml` by the `Makefile`.

### Containers

1. `Nginx` with TLSv1.2 or TLSv1.3.
2. `Wordpress` + `php-fpm` (must be installed and configured) without Nginx in the container.
3. `MariaDB`.

### Volumes

1. WordPress database (for `MariaDB`).
2. WordPress website files (for `WordPress`, `PHP-FPM`, and `Nginx`).

They will be available in the `~/data` directory of the host.

### Network

1. A `bridge` network (to connect the containers).

### Security

- PID 1 should be the `init` system, and the `services` should be `non-root` users.
- The `services` should be able to autoheal (restart) if they crash.

### Database

Needs to be 2 users, one of them `admin` (its username can't contain `admin`/`Admin`).

### WordPress

- The domain name has to point to the local IP.
- This domain name must be `login.42.fr` (`login` being your login)
    example: `wil.42.fr` will redirect to the IP address pointing to wil's website.

### NGINX
```
openssl req: openssl command to generate a new certificate
-x509: output a self-signed certificate instead of a certificate request
-nodes: do not encrypt the private key (no password to the private key)
-days 365: certificate will be valid for 365 days
-newkey rsa:2048: generate a new certificate request and a new private key
-keyout /etc/nginx/ssl/inception.key: output the private key to the specified file
-out /etc/nginx/ssl/inception.crt: output the certificate to the specified file
C=FR: Country
ST=Rhone: State
L=Lyon: Location
O=42: Organization
OU=42: Organizational Unit
CN=croy.42.fr: Common Name
```

## Tests

### Database

To test the database, you can use the following command:
`docker-compose -f srcs/docker-compose.yml exec mariadb mysql -u root -p -e "SHOW DATABASES;"`
`docker-compose -f srcs/docker-compose.yml exec mariadb mysql -u userhere -p -e "SHOW DATABASES;"`

You should see a folder in the /home/login/data directory of the host named `inception` or whatever you named the database.

## Team

- maplepy
- fsariogl
