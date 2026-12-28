---
title: ABP
---

Prerequisites: **Node.js**, **Postgres**, **Redis**.

```sh
dotnet tool install -g dotnet-ef
dotnet tool install -g Volo.Abp.Cli --version 10.*

NAME=AppMvcTiered1071
VERSION="-v 10.7.1"
TEMPLATE=--tiered
HOST=localhost; USER=postgres; PASS=Postgres123
abp new $NAME $VERSION $TEMPLATE \
-csf --no-random-port -dbms PostgreSQL \
-cs "Host=$HOST;Username=$USER;Password=$PASS;Database=$NAME"
```

Add to git

```sh
git init; git add .; git commit -m 'initial commit'
```

Remove "IIS Express" profiles.

```sh
for f in src/*/Properties/launchSettings.json; do
  jq 'del(.iisSettings, .profiles."IIS Express")' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
done
```

Change hosts. 44300 is HttpApi.Host, 44301 is AuthServer, 44302 is Web

```sh
sed -i 's/localhost/*/g' src/*/Properties/launchSettings.json
sed -i -E "s/localhost:(4430[012])/$HOSTNAME:\1/g" src/*/appsettings.json
```

Create tmux session file:

```sh
#!/usr/bin/env bash

NAME="AppMvcTiered1071"
BASE="$HOME/workspaces/$NAME"

attach() {
    [ -n "$TMUX" ] && exec tmux switch-client -t "=$NAME"
    exec tmux attach-session -t "=$NAME"
}

tmux has-session -t "=$NAME" 2>/dev/null && attach
tmux new-session -d -s "$NAME" -c "$BASE" || exit 1

tmux new-window -t $NAME:1 -n "HttpApi.Host"
tmux send-keys -t $NAME:1 \
"cd $BASE/src/$NAME.HttpApi.Host; clear" Enter

tmux new-window -t $NAME:2 -n "AuthServer"
tmux send-keys -t $NAME:2 \
"cd $BASE/src/$NAME.AuthServer; clear" Enter

tmux new-window -t $NAME:3 -n "Web"
tmux send-keys -t $NAME:3 \
"cd $BASE/src/$NAME.Web; clear" Enter

tmux new-window -t $NAME:4 -n "DbMigrator"
tmux send-keys -t $NAME:4 \
"cd $BASE/src/$NAME.DbMigrator; clear" Enter

tmux select-window -t $NAME:0

attach
```

Run DbMigrator after these changes. `DROP DATABASE "AppMvcTiered1071" WITH (FORCE);`

## Fix HTTPS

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
