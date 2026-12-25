---
title: install
---

# Dotnet Installation

Download [here](https://dotnet.microsoft.com/en-us/download/dotnet).

```sh
mkdir -p ~/.dotnet
cat >> ~/.bashrc << 'EOF'
export DOTNET_ROOT=$HOME/.dotnet
export PATH=$PATH:$DOTNET_ROOT:$DOTNET_ROOT/tools
EOF
```

Install SDK (Runtime included)

```sh
SDK=10.0.405 # 11.0.100
wget https://builds.dotnet.microsoft.com/dotnet/Sdk/$SDK/dotnet-sdk-$SDK-linux-x64.tar.gz
tar -xf dotnet-sdk-$SDK-linux-x64.tar.gz -C ~/.dotnet
# dotnet new globaljson --sdk-version $SDK # Pin a version
```

Install Runtime only

```sh
RUN=6.0.36 # 8.0.34
wget https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/$RUN/aspnetcore-runtime-$RUN-linux-x64.tar.gz
tar -xf aspnetcore-runtime-$RUN-linux-x64.tar.gz -C ~/.dotnet ./host ./shared
```

Remove

```sh
SDK=11.0.100;RUN=11.0.0

# remove SDK only
rm -rf $DOTNET_ROOT/sdk/$SDK
rm -rf $DOTNET_ROOT/templates/$RUN
rm -rf $DOTNET_ROOT/packs/Microsoft.AspNetCore.App.Ref/$RUN
rm -rf $DOTNET_ROOT/packs/Microsoft.NETCore.App.Host.linux-x64/$RUN
rm -rf $DOTNET_ROOT/packs/Microsoft.NETCore.App.Ref/$RUN

# remove Runtime only
rm -rf $DOTNET_ROOT/host/fxr/$RUN
rm -rf $DOTNET_ROOT/shared/Microsoft.AspNetCore.App/$RUN
rm -rf $DOTNET_ROOT/shared/Microsoft.NETCore.App/$RUN
```

## Fix HTTPS

```sh
dotnet dev-certs https --trust
DEV_CERT_DIR=$HOME/.aspnet/dev-certs/trust
sudo install -m 644 $DEV_CERT_DIR/*.pem /etc/pki/ca-trust/source/anchors
sudo update-ca-trust

# Check
SSL_CERT_DIR=$DEV_CERT_DIR:/etc/pki/tls/certs openssl verify $DEV_CERT_DIR/*.pem
SSL_CERT_DIR=$DEV_CERT_DIR openssl verify $DEV_CERT_DIR/*.pem
SSL_CERT_DIR=$DEV_CERT_DIR:/etc/pki/tls/certs dotnet dev-certs https --check --trust
SSL_CERT_DIR=$DEV_CERT_DIR dotnet dev-certs https --check --trust

# failed
export SSL_CERT_DIR=$HOME/.aspnet/dev-certs/trust:/usr/lib/ssl/certs
export SSL_CERT_DIR="$HOME/.aspnet/dev-certs/trust:/etc/pki/tls/certs"


# Minh
export SSL_CERT_DIR=$HOME/.aspnet/dev-certs/trust
export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
# export SSL_CERT_DIR=$HOME/.aspnet/dev-certs/trust:/etc/pki/tls/certs
```

### For Firefox

```sh
dotnet dev-certs https --trust
DEV_CERT_DIR=$HOME/.aspnet/dev-certs/trust
PF=($HOME/.config/mozilla/firefox/*.default-release)
certutil -d "sql:$PF" -A -t "C,," -n aspnetcore -i $DEV_CERT_DIR/*.pem
# certutil -d "sql:$PF" -L # check
# certutil -d "sql:$PF" -D -n aspnetcore # undo
```
