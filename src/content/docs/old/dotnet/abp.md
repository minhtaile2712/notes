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

Change URLs with port 44300/44301/44302 so that host is `*` in `launchSettings.json` and is IP/hostname in `appsettings.json`.

Add this to `ConfigureServices` in `HttpApiHostModule` and `WebModule`:

```cs
context.Services.ConfigureAll<HttpClientFactoryOptions>(options =>
{
    options.HttpMessageHandlerBuilderActions.Add(handlerBuilder =>
    {
        // If the factory created a HttpClientHandler, mutate it; otherwise replace.
        if (handlerBuilder.PrimaryHandler is HttpClientHandler clientHandler)
        {
            clientHandler.ServerCertificateCustomValidationCallback =
                HttpClientHandler.DangerousAcceptAnyServerCertificateValidator;
        }
        else
        {
            handlerBuilder.PrimaryHandler = new HttpClientHandler
            {
                ServerCertificateCustomValidationCallback =
                    HttpClientHandler.DangerousAcceptAnyServerCertificateValidator
            };
        }
    });
});
```

Add this to `AddJwtBearer` in `HttpApiHostModule` and to `AddAbpOpenIdConnect` in `WebModule`

```cs
options.BackchannelHttpHandler = new HttpClientHandler
{
    ServerCertificateCustomValidationCallback =
        HttpClientHandler.DangerousAcceptAnyServerCertificateValidator
};
```

Run DbMigrator after these changes.

## Create tmux session file:

```sh
NAME=AppMvcTiered522 # CHANGE ME
FILE=~/workspaces/$NAME/tmux-2-panes.sh
nano $FILE
### paste this
#!/bin/bash
NAME=AppMvcTiered522 # CHANGE ME
BASE=$HOME/workspaces/$NAME

tmux new-session -d -s $NAME -n "misc"
tmux send-keys -t $NAME:0 "clear" C-m

tmux new-window -t $NAME:1 -n "auth-host"
tmux send-keys -t $NAME:1 \
# "cd $BASE/src/$NAME.AuthServer; clear" C-m
"cd $BASE/src/$NAME.IdentityServer; clear" C-m
tmux split-window -v -t $NAME:1
tmux send-keys -t $NAME:1 \
"cd $BASE/src/$NAME.HttpApi.Host; clear" C-m

tmux new-window -t $NAME:2 -n "web-migra"
tmux send-keys -t $NAME:2 \
"cd $BASE/src/$NAME.Web; clear" C-m
tmux split-window -v -t $NAME:2
tmux send-keys -t $NAME:2 \
"cd $BASE/src/$NAME.DbMigrator; clear" C-m

tmux select-window -t $NAME:0
tmux attach-session -t $NAME
###
chmod +x $FILE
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
