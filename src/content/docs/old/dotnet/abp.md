---
title: abp
---

## Installation

```sh
dotnet tool install -g Volo.Abp.Cli # fails on .NET SDK 10
dotnet tool install -g Volo.Abp.Cli --version 10.*
```

- `AppMvcTiered522` solution can be created with latest `Volo.Abp.Cli` (`10.7.0` as of 2026-10-08).
  - Fail at `Creating initial migrations` step, require dotnet `6.0.0`.

## Usage

Prequisites: node, xdg-open

```sh
NAME=AppMvcTiered
# NAME=AppSingleLayerMvc
# NAME=AppSingleLayerNoUi
VERSION="-v 10.7.1"
# VERSION="-v 5.2.2" # dotnet tool uninstall -g dotnet-ef; dotnet tool install -g dotnet-ef --version 9.*
TEMPLATE=--tiered
# TEMPLATE="-t app-nolayers"
# TEMPLATE="-t app-nolayers -u none"
HOST=localhost;USER=postgres;PASS=Postgres123
abp new $NAME $VERSION $TEMPLATE \
-csf --no-random-port -dbms PostgreSQL \
-cs "Host=$HOST;Username=$USER;Password=$PASS;Database=$NAME"
```

## problems

```sh
# Fix no xdg-open
printf '#!/bin/sh\necho "$@"\n' | sudo tee /usr/local/bin/xdg-open >/dev/null
sudo chmod +x /usr/local/bin/xdg-open

# Install dependencies when missing
abp install-libs

# Password
admin|1q2w3E*
```

```
SettingProvider : ISettingProvider uses [ISettingValueProvider] to get value
  DefaultValue/Configuration : ISettingValueProvider use other to get value
  Global/Tenant/User: abstract SettingValueProvider : ISettingValueProvider use ISettingStore to get value

SettingStore uses ISettingManagementStore to get value

SettingManager : ISettingManager uses [ISettingManagementProvider] to get/set value
  DefaultValue/Configuration : ISettingManagementProvider use other to get value
  Global/Tenant/User: abstract SettingManagementProvider: ISettingManagementProvider uses ISettingManagementStore to get/set value

U, T, G, C, D
```
