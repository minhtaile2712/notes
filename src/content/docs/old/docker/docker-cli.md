---
title: docker-cli
---

# docker cli

Keywords: docker cli, docker context

- Docker build
  - Source trailing slashes are disregarded
  - Destination trailing slashes are significant.

## Create context and use new context

https://docs.docker.com/engine/manage-resources/contexts/

```sh
docker -H tcp://tmt-devser:2375 info
docker context create tmt-devser --docker host=tcp://tmt-devser:2375

# or using SSH
docker -H ssh://user1@tmt-devser info
docker context create tmt-devser --docker host=ssh://user1@tmt-devser

docker context ls
docker context use tmt-devser
```

## Check size

```sh
sudo du -hd1 /var/lib/docker # daemon data directory
docker system df # show disk usage

docker system prune # Remove docker data
docker builder du # Check docker build cache size
docker builder prune -f # Remove docker build cache
```
