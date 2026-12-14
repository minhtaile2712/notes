---
title: mkdocs
---

# MkDocs

- https://squidfunk.github.io/mkdocs-material/getting-started/
- https://www.mkdocs.org/getting-started/
- https://www.mkdocs.org/user-guide/configuration/#docs_dir

## Sample mkdocs.yml

```yaml
site_name: MkDocs
theme:
  name: material
docs_dir: /home/user1/mega/notes
dev_addr: 192.168.100.3:8000
```

## Install on Ubuntu

```sh
# sudo apt install -y python-is-python3 python3-venv python3-pip
VENV=venv && python -m venv $VENV && source $VENV/bin/activate
pip install mkdocs-material
mkdocs new .
mkdocs serve --livereload
```

## Install on Fedora

```sh
# sudo dnf install python3-pip
pip install mkdocs-material
mkdocs new .
mkdocs serve --livereload
```

## Using Docker

```sh
docker run --rm -it -v ${PWD}:/docs squidfunk/mkdocs-material new .
docker run --rm -it -p 8000:8000 -v ${PWD}:/docs squidfunk/mkdocs-material

nano compose.yaml
### paste this
services:
  mkdocs-material:
    image: squidfunk/mkdocs-material
    ports:
      - "8000:8000"
    volumes:
      - .:/docs
      - ./docs:/docs/docs
###
docker compose up
```

## VSCode integration

- Enable `YAML` extension.
- Edit `settings.json` (workspace).

```json
{
  "yaml.schemas": {
    "https://squidfunk.github.io/mkdocs-material/schema.json": "mkdocs.yml"
  }
}
```
