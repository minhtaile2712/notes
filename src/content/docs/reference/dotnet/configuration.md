---
title: configuration
---

# dotnet configuration

Configuration sources:

- Settings files (e.g. appsettings.json)
- Environment variables
- Command-line arguments
- Custom providers, installed or created
- Directory files
- In-memory .NET objects

## aspnet core configuration

Order: from highest to lowest priority.

Default `application configuration` sources:

1. Command-line arguments.
2. Non-prefixed environment variables.
3. User secrets in Development.
4. appsettings.{Environment}.json files.
5. appsettings.json file.

Default `host configuration` sources:

6. Command-line arguments
7. `DOTNET_`-prefixed environment variables
8. `ASPNETCORE_`-prefixed environment variables

```cs
public class PositionOptions
{
    public const string Position = "Position";

    public string Title { get; set; } = String.Empty;
    public string Name { get; set; } = String.Empty;
}

var positionOptions = new PositionOptions();
Configuration.GetSection(PositionOptions.Position)
    .Bind(positionOptions);

var positionOptions = Configuration.GetSection(PositionOptions.Position)
    .Get<PositionOptions>();

// Recommended ways
builder.Services.Configure<PositionOptions>(
    builder.Configuration.GetSection(PositionOptions.Position));

builder.Services.Configure<PositionOptions>(options =>
{
    builder.Configuration.GetSection(PositionOptions.Position).Bind(options);
});
```

## guides

Add class TmtAddressOptions
Add jsonconfig to appsettings.json
Add Configure<TmtAddressOptions>(configuration.GetSection("jsonconfig"));
Use with

```cs
private readonly TmtAddressOptions _options;

public TmtAddressService(IOptions<TmtAddressOptions> options)
{
    _options = options.Value;
    _httpClient.BaseAddress = new Uri(_options.BaseUrl);
}
```
