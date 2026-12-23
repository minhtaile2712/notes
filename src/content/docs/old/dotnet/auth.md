---
title: auth
---

# dotnet auth

Minimum:

```cs
var builder = WebApplication.CreateBuilder(args);

builder.Services.AddAuthentication().AddBearerToken();
builder.Services.AddAuthorization();

var app = builder.Build();

app.UseAuthorization();

app.MapGet("/", () => "Hello World!")
.RequireAuthorization();

app.Run();
```

```cs
var builder = WebApplication.CreateBuilder(args);
builder.Services.AddControllers();
builder.Services.AddAuthentication().AddBearerToken();
var app = builder.Build();
app.MapControllers();
app.Run();

[Authorize]
[Route("[controller]")]
public class MyController : ControllerBase
{
  public string Get() => "Hi";
}
```

https://learn.microsoft.com/en-us/aspnet/core/security/authentication/?view=aspnetcore-8.0
