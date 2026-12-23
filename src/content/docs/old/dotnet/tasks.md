---
title: tasks
---

# tasks

https://learn.microsoft.com/en-us/aspnet/core/tutorials/dotnet-watch?view=aspnetcore-8.0#dotnet-watch-configuration

https://learn.microsoft.com/en-us/aspnet/core/host-and-deploy/docker/?view=aspnetcore-9.0#systemioioexception-the-configured-user-limit-128-on-the-number-of-inotify-instances-has-been-reached

## Make HTTP requests

Read this:
https://learn.microsoft.com/en-us/dotnet/core/extensions/httpclient-factory#typed-clients
See also:
https://learn.microsoft.com/en-us/aspnet/core/fundamentals/http-requests?view=aspnetcore-9.0#typed-clients

## json serialize

https://learn.microsoft.com/en-us/dotnet/standard/serialization/system-text-json/how-to

```cs
// using System.Text.Json;

string jsonString = JsonSerializer.Serialize(weatherForecast);
```

## Add Swagger, Add OpenApi

- Add `<GenerateDocumentationFile>true</GenerateDocumentationFile>` to `.csproj`.
- Run `dotnet add package Swashbuckle.AspNetCore.SwaggerUI`.
- Add `app.UseSwaggerUI()`:

```cs
if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();

    app.UseSwaggerUI(options =>
    {
        options.SwaggerEndpoint("/openapi/v1.json", "v1");
    });
}
```

## Redirect

```cs
// using Minimal API Endpoint (recommended), 301/308, 302/307
app.MapGet("/", () => Results.Redirect("swagger/index.html", true));

// using Controller Action, 301/308, 302/307
[Route("")]
[ApiController]
public class HomeController : ControllerBase
{
    [HttpGet]
    public IActionResult Index()
    {
        return RedirectPermanent("swagger/index.html");
    }
}

// using middleware, 301/308, 302/307
app.Use(async (ctx, next) =>
{
    if (ctx.Request.Path == "/")
    {
        ctx.Response.Redirect("swagger/index.html", true);
        return;
    }
    await next();
});
```

## Get IP address of request

```cs
var ipAddress = HttpContext.Connection.RemoteIpAddress?.ToString();
```

## Format string

```cs
int num = 1;
var str = num.ToString("D4");
Console.WriteLine(str);
// => 0001
```

## Logging

- serilog
- google-cloud-dotnet
- sentry.io
- nlog

## Compare, comparison

- Order doesn't matter, duplicates don't matter

```cs
bool equal = new HashSet<int>(list1).SetEquals(list2);
```

- Order doesn't matter, duplicates do

```cs
# slow for large list
bool equal = list1.OrderBy(x => x).SequenceEqual(list2.OrderBy(x => x));

# more performance
bool ListsAreEqual(List<int> a, List<int> b)
{
    if (a.Count != b.Count) return false;
    var countA = a.GroupBy(x => x).ToDictionary(g => g.Key, g => g.Count());
    var countB = b.GroupBy(x => x).ToDictionary(g => g.Key, g => g.Count());
    return countA.Count == countB.Count && !countA.Except(countB).Any();
}
```
