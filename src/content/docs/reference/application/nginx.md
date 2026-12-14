---
title: nginx
---

# nginx

### Configurating Nginx

Configuration file is `/etc/nginx/nginx.conf`.

```sh
# view configuration file:
cat /etc/nginx/nginx.conf
# edit configuration file:
sudo nano /etc/nginx/nginx.conf
# Hit Ctrl+S Ctrl+X to save.

# apply new configuration:
sudo nginx -s reload
```

### Getting Nginx processes list

For getting the list of all running Nginx processes, the ps utility may be used, for example, in the following way:

```sh
ps -ax | grep nginx
```

Nginx master process ID can be found in `/var/run/nginx.pid`:

```sh
cat /var/run/nginx.pid
```

### Serve static files

The server block look like this:

```
server {
    location / {
        root /data/www;
    }

    location /images/ {
        root /data;
    }
}
```

This means:

- In response to the `http://localhost/` request Nginx will send the `/data/www/index` file.
- In response to the `http://localhost/images/example.png` request Nginx will send the `/data/images/example.png` file.

So, to serve the `http://localhost/` request for landing page and the `http://localhost/app` request for web app. This has to be configured as:

```
server {
    location / {
        root /home/admin/deploy/website/index;
    }
    location /app {
        root /home/admin/deploy/website;
    }
}
```

### Understanding

Configuration File’s Structure

nginx consists of modules

module are controlled by directives

directives:

- simple directives
- block directives

A simple directive consists of the name and parameters separated by spaces and ends with a semicolon (`;`).

A block directive has the same structure as a simple directive, but instead of the semicolon it ends with a set of additional instructions surrounded by braces (`{` and `}`)

If a block directive can have other directives inside braces, it is called a context (examples: events, http,server, and location).

Directives placed outside of any contexts are considered to be in the main context.

events & http directives reside in the main context.

server in http

location in server

root directive placed in server context is used when the location block selected for serving a request does not include its own root directive.

```

Nginx

location / {
    root /data/www;
}
/ => /data/www
/images/cat.svg => /data/www/images/cat.svg

location / {
    root /data/www;
}
location /images/ {
    root /data;
}
/ => /data/www
/images/cat.svg => /data/images/cat.svg
/somes/dog.svg => /data/www/somes/dog.svg

Ideal:
location / {
    root /deployments;
}
location /webapp/ {
    root /deployments;}
location /otherapp/ {
    root /deployments;
}
/webapp/index.html => /deployments/webapp/index.html
/otherapp/index.html => /deployments/otherapp/index.html
/random/index.html => /deployments/random/index.html
```
