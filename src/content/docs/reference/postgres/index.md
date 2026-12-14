---
title: Postgres
---

- Connection string `Host=localhost;Username=postgres;Password=P@ssw0rd;Database=TestCollation`

## Postgres client

```sh
docker run --rm -it postgres psql postgres://postgres@host.docker.internal
docker run --rm -it postgres psql -h host.docker.internal -U postgres
# podman can use host.containers.internal instead of host.docker.internal
```

Or use native package `sudo dnf install postgresql` (postgresql16), usage:

```sh
psql postgres://postgres@localhost
# psql postgres://USER[:URL_ENCODED_PASS]@HOST[:PORT][/DB]
psql -h localhost -U postgres
# [PGPASSWORD=URL_ENCODED_PASS ]psql -h HOST -U USER[ -d DB][ -p PORT]
```

Inside `psql`:

- `\q` to quit.
- `\! clear` to clear console.
- `\l` to list databases. `\l+` to list databases with size.
- `\c database_name` to connect to new database.

Learn more https://www.postgresql.org/docs/current/reference-client.html

## Postgres server

- https://www.postgresql.org/docs/current/reference-server.html
- For 17 and below, use `/var/lib/postgresql/data` instead of `/var/lib/postgresql`.

```sh
docker run --name postgres -dp 5432:5432 \
-v postgres:/var/lib/postgresql \
-e POSTGRES_PASSWORD=P@ssw0rd \
postgres
```

Or use native package `sudo dnf install postgresql-server` (postgresql17-server)

## PostGIS

```sh
docker run --name postgis -dp 5432:5432 \
-v postgis:/var/lib/postgresql \
-e POSTGRES_PASSWORD=P@ssw0rd \
postgis/postgis
```

## pgAdmin

```sh
docker run --name pgadmin -dp 5433:80 \
-v pgadmin-data:/var/lib/pgadmin \
-e 'PGADMIN_DEFAULT_EMAIL=minhtaile2712@gmail.com' \
-e 'PGADMIN_DEFAULT_PASSWORD=P@ssw0rd' \
dpage/pgadmin4
```

On Web UI, at `Add New Server`, use `host.docker.internal` for instances running on host.

## Queries

Query against strings

```sql
WHERE "column_name" LIKE 'substring%'; -- Start with
WHERE "column_name" LIKE '%substring'; -- End with
WHERE "column_name" LIKE '%substring%'; -- Contain
WHERE "column_name" <> 'astring'; -- different
```

Query with NULL

```sql
WHERE "column_name" IS NOT NULL;
```
