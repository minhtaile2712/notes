---
title: caddy
---

# Caddy

- https://caddyserver.com/docs/caddyfile-tutorial#environment-variables
- https://caddyserver.com/docs/caddyfile/concepts#environment-variables
- https://caddy.community/t/how-to-use-dns-provider-modules-in-caddy-2/8148
- Binaries from GitHub releases are the same as those from distro packages,
  but they differ from those on caddyserver.com/download.
- The doc mixes the use of the terms modules, packages, plugins.
- `sudo setcap cap_net_bind_service=+ep $(which caddy)`

## Installation

### Install on Fedora

```sh
# https://caddyserver.com/docs/install#fedora-redhat-centos
sudo dnf copr enable @caddy/caddy -y
sudo dnf install caddy -y
sudo systemctl enable --now caddy
sudo caddy trust

# or just
sudo dnf install caddy
```

### Install on Ubuntu

```sh
wget -qO- https://dl.cloudsmith.io/public/caddy/stable/gpg.key |
sudo tee /usr/share/keyrings/caddy-stable.asc >/dev/null
echo "deb [signed-by=/usr/share/keyrings/caddy-stable.asc] https://dl.cloudsmith.io/public/caddy/stable/deb/debian any-version main" |
sudo tee /etc/apt/sources.list.d/caddy-stable.list >/dev/null
sudo apt update && sudo apt install caddy
```

### Configure after installing

For simple case

```sh
# https://caddyserver.com/docs/running#using-the-service
sudo cp /etc/caddy/Caddyfile /etc/caddy/Caddyfile.bk
sudo nano /etc/caddy/Caddyfile
sudo systemctl reload caddy
sudo journalctl -u caddy -f # View logs
```

For complex case

```sh
# This use packages from caddyserver.com/download
sudo systemctl stop caddy # Always do this before adding a new package
sudo caddy add-package github.com/caddy-dns/cloudflare
sudo systemctl start caddy
# caddy list-modules # Check

# https://caddyserver.com/docs/running#overrides
sudo systemctl edit caddy
### Paste this and save
[Service]
Environment="CLOUDFLARE_API_TOKEN=cfat_"
###
# systemctl cat caddy # Check
sudo systemctl restart caddy # This also make it goes through full certificate provisioning
sudo journalctl -u caddy -f # View logs
```

## Caddyfile reference

- https://caddyserver.com/docs/caddyfile/options
- https://caddyserver.com/docs/caddyfile/directives

```
{
#	debug
#	email minhtaile2712@gmail.com # Optional
	acme_ca https://acme-staging-v02.api.letsencrypt.org/directory # Staging
	acme_dns cloudflare {env.CLOUDFLARE_API_TOKEN}
}

ff.io.vn {
#	tls internal # Local, Development
	tls {
#		ca https://acme-v02.api.letsencrypt.org/directory # Production
#		dns cloudflare {env.CLOUDFLARE_API_TOKEN} # Other token
	}
	reverse_proxy https://localhost:9443 {
#		header_up Host {hostport} # For portainer. Learn more at https://caddyserver.com/docs/caddyfile/directives/reverse_proxy#https
		transport http {
			tls_insecure_skip_verify
		}
	}
}

# Local, Development
localhost, example.localhost {
	respond "Caddy is running!"
}
```

## Caddyfile example

```
portainer.localhost {
        reverse_proxy https://localhost:9443 {
                header_up Host {hostport}
                transport http {
                        tls_insecure_skip_verify
                }
        }
}
```

## Serve static files

https://caddyserver.com/docs/quick-starts/static-files

Use command:

```sh
caddy file-server \
--browse \
--listen :2712 \
--root ~/downloads
```

Use command `caddy run` with Caddyfile:

```sh
# Static site with index.html
localhost
file_server

# File listing without index.html
localhost
file_server browse

# Other than current folder
localhost
root * /var/www/mysite
file_server
```

## Command `caddy file-server` behaviors

```sh
caddy file-server
# http://OtherHost OK (RECOMMENDED)
# Occupy port 80 on all interfaces

caddy file-server --listen :Not443Port
# http://OtherHost:Not443Port OK (RECOMMENDED)
# Occupy port Not443Port on all interfaces

caddy file-server --listen SelfHost:Not443Port
# http://SelfHost:Not443Port OK (RECOMMENDED)
# Occupy port Not443Port on interface SelfHost

caddy file-server --listen :443
# http://OtherHost =308=> https://OtherHost ERR_SSL_PROTOCOL_ERROR (unusable)
# Occupy port 80, 443 on all interfaces

caddy file-server --listen SelfHost:443
# http://SelfHost =308=> https://SelfHost ERR_SSL_PROTOCOL_ERROR (unusable)
# Occupy port 80, 443 on interface SelfHost

caddy file-server --listen SelfHost
# Occupy no port, not listen at all (unusable)

caddy file-server --listen NotSelfHost[:AnyPort]
# Fail to run (unusable)

caddy file-server --domain SpecificHost
# http://SpecificHost =308=> https://SpecificHost OK (RECOMMENDED)
# http://OtherHost =308=> https://OtherHost ERR_SSL_PROTOCOL_ERROR
```

## Caddyfile behaviors

```sh
# https://caddyserver.com/docs/caddyfile/concepts#addresses

# Only HTTP, any host (RECOMMENDED)
http://[:Not443Port] | [http://]:Not443Port
# http://OtherHost:Not443Port OK
# Occupy Not443Port on all interfaces

# Only HTTP, specific host (not recommended)
http://SpecificHost[:Not443Port] | localhost:80
# http://SpecificHost:Not443Port OK
# http://OtherHost:Not443Port =200=> Empty
# Occupy Not443Port on all interfaces

# HTTPS, standard port (RECOMMENDED)
https://[SpecificHost][:443] | [https://]SpecificHost[:443] | [https://][SpecificHost]:443
# http://SpecificHost:80 =308=> https://SpecificHost:443 OK
# http://OtherHost:80 =308=> https://OtherHost:443 ERR_SSL_PROTOCOL_ERROR
# Occupy port 80 and 443 on all interfaces

# HTTPS, specific host, unstandard port (not recommended)
[https://]SpecificHost:Not443Port
# http://SpecificHost:80 =308=> https://SpecificHost:Not443Port OK
# http://OtherHost:80 =308=> https://OtherHost:443
# https://OtherHost:Not443Port ERR_SSL_PROTOCOL_ERROR
# Occupy port 80 and Not443Port on all interfaces

# HTTPS, unstandard port (unusable)
https://:Not443Port
# http://OtherHost:80 =308=> https://OtherHost:Not443Port ERR_SSL_PROTOCOL_ERROR
# Occupy port 80 and Not443Port on all interfaces
```

## Backup

Back up

```sh
sudo tar -czf /tmp/caddy-data-backup.tar.gz -C /var/lib/caddy/.local/share caddy
sudo chown $USER:$USER /tmp/caddy-data-backup.tar.gz

# on local machine
scp user1@tmt-pve-connector:/tmp/caddy-data-backup.tar.gz ./caddy-data-backup.tar.gz
# tar -tzf caddy-data-backup.tar.gz | head -30 # verify
scp user1@tmt-pve-connector:/etc/caddy/Caddyfile ./Caddyfile
```

Restore

```sh
# after installing, stop
sudo systemctl stop caddy

# on local
scp caddy-data-backup.tar.gz user1@tmt-pve-connector:/tmp/
scp Caddyfile user1@tmt-pve-connector:/tmp/

# on server
sudo cp /tmp/Caddyfile /etc/caddy/Caddyfile
sudo mkdir -p /var/lib/caddy/.local/share
sudo tar -xzf /tmp/caddy-data-backup.tar.gz -C /var/lib/caddy/.local/share

sudo chown -R caddy:caddy /var/lib/caddy/.local # actually started from /var/lib/caddy

sudo systemctl start caddy
sudo systemctl status caddy
sudo journalctl -u caddy -f
```
