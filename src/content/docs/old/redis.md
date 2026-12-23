---
title: redis
---

# redis

### Docker

```sh
docker run --name redis -dp 6379:6379 redis:alpine
```

### Install

```sh

sudo apt install redis

# Usage
# starting redis:
redis-server

# command line utility
redis-cli
```

Redis
Lists: linked list of string values
Sets: unordered collection of unique strings
Hashes: collection of field-value pairs
