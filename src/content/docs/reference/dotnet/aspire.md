---
title: aspire
---

# Aspire

```sh
cd ~/workspaces/tmt/wionpos/src/services

dotnet new aspire-apphost -o wionpos.AppHost
dotnet sln ../wionpos.sln add ./wionpos.AppHost/wionpos.AppHost.csproj

dotnet new aspire-servicedefaults -o wionpos.ServiceDefaults
dotnet sln ../wionpos.sln add ./wionpos.ServiceDefaults/wionpos.ServiceDefaults.csproj

dotnet add ./wionpos.AppHost/wionpos.AppHost.csproj reference ./public-management/src/WiOnPos.PublicManagement.HttpApi.Host/WiOnPos.PublicManagement.HttpApi.Host.csproj

dotnet add ./public-management/src/WiOnPos.PublicManagement.HttpApi.Host/WiOnPos.PublicManagement.HttpApi.Host.csproj reference ./wionpos.ServiceDefaults/wionpos.ServiceDefaults.csproj

builder.AddServiceDefaults();




var builder = DistributedApplication.CreateBuilder(args);

builder.AddProject<Projects.Store>("store");

builder.AddProject<Projects.Products>("products");

builder.Build().Run();




var builder = DistributedApplication.CreateBuilder(args);

var products = builder.AddProject<Projects.Products>("products");

builder.AddProject<Projects.Store>("store")
       .WithExternalHttpEndpoints()
       .WithReference(products)
       .WaitFor(products);

builder.Build().Run();



{
  "DetailedErrors": true,
  "Logging": {
    "LogLevel": {
      "Default": "Information",
      "Microsoft.AspNetCore": "Warning"
    }
  },
  "AllowedHosts": "*",
  "ProductEndpoint": "http://products",
  "ProductEndpointHttps": "https://products"
}



dotnet run --project ./wionpos.AppHost/wionpos.AppHost.csproj
```
