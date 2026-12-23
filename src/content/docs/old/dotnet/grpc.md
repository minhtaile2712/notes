---
title: grpc
---

Configure Kestrel and the gRPC client to use HTTP/2 without TLS

Kestrel must configure an HTTP/2 endpoint without TLS in Program.cs:

```cs
var builder = WebApplication.CreateBuilder(args);

builder.WebHost.ConfigureKestrel(options =>
{
    // Setup a HTTP/2 endpoint without TLS.
    options.ListenLocalhost(<5287>, o => o.Protocols =
        HttpProtocols.Http2);
});
```

### Quick start

```sh
# create a gRPC service
dotnet new grpc -o GrpcGreeter

# create the gRPC client in a .NET console app
dotnet new console -o GrpcGreeterClient

# add required NuGet packages for client
# add Grpc.Net.Client, Google.Protobuf, Grpc.Tools.
dotnet add package Grpc.Net.Client
dotnet add package Google.Protobuf
dotnet add package Grpc.Tools

# add greet.proto
mkdir GrpcGreeterClient/Protos
cp GrpcGreeter/Protos/greet.proto GrpcGreeterClient/Protos
```

Update the namespace inside the greet.proto file to the project's namespace:

```cs
option csharp_namespace = "GrpcGreeterClient";
```

Edit the GrpcGreeterClient.csproj project file. Add an item group with a <Protobuf> element that refers to the greet.proto file:

```xml
<ItemGroup>
  <Protobuf Include="Protos\greet.proto" GrpcServices="Client" />
</ItemGroup>
```

Create the Greeter client
Update the gRPC client Program.cs file with the following code.

```cs
using System.Threading.Tasks;
using Grpc.Net.Client;
using GrpcGreeterClient;

// The port number must match the port of the gRPC server.
using var channel = GrpcChannel.ForAddress("https://localhost:7042");
var client = new Greeter.GreeterClient(channel);
var reply = await client.SayHelloAsync(
                  new HelloRequest { Name = "GreeterClient" });
Console.WriteLine("Greeting: " + reply.Message);
Console.WriteLine("Press any key to exit...");
Console.ReadKey();
```

In the preceding highlighted code, replace the localhost port number 7042 with the HTTPS port number specified in Properties/launchSettings.json within the GrpcGreeter service project.

## 2026

- Grpc.AspNetCore
  - Grpc.AspNetCore.Server.ClientFactory
    - Grpc.Net.ClientFactory

On client:

```sh
dotnet add package Google.Protobuf # contains what those classes need
dotnet add package Grpc.Tools # creates C# gRPC classes
dotnet add package Grpc.Net.ClientFactory # provides AddGrpcClient method, skip if has Grpc.AspNetCore
```

```cs
builder.Services.AddGrpcClient<Greeter.GreeterClient>(o =>
{
    o.Address = new Uri("https://localhost:7124");
});
```

Inject `Greeter.GreeterClient` in controller.
