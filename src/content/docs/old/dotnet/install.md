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

Solve SSL certificate problem for HTTPS

```sh
dotnet dev-certs https -ep /tmp/aspnetcore-localhost.pem --format PEM
sudo install -m 644 /tmp/aspnetcore-localhost.pem /etc/pki/ca-trust/source/anchors
sudo update-ca-trust

# failed
# echo 'export SSL_CERT_DIR=$HOME/.aspnet/dev-certs/trust:/etc/pki/tls/certs' >> ~/.bashrc
# dotnet dev-certs https --check --trust --verbose

# Same content
FILE=$HOME/.aspnet/dev-certs/trust/aspnetcore-localhost-*.pem
FILE=/tmp/aspnetcore-localhost.pem
FILE=/etc/pki/ca-trust/source/anchors/aspnetcore-localhost.pem

 # these return ok!
SSL_CERT_DIR=$HOME/.aspnet/dev-certs/trust:/etc/pki/tls/certs openssl verify $FILE
SSL_CERT_DIR=$HOME/.aspnet/dev-certs/trust openssl verify $FILE
SSL_CERT_DIR=$HOME/.aspnet/dev-certs/trust:/etc/pki/tls/certs dotnet dev-certs https --check --trust
SSL_CERT_DIR=$HOME/.aspnet/dev-certs/trust dotnet dev-certs https --check --trust
```
