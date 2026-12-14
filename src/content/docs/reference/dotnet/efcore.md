---
title: efcore
---

# Entity Framework Core

Keywords: efcore, ef core.

- https://learn.microsoft.com/en-us/aspnet/core/tutorials/first-web-api
- Entity Framework documentation hub: https://learn.microsoft.com/en-us/ef/
- .NET (C#) data documentation: https://learn.microsoft.com/en-us/ef/dotnet-data/

```sh
dotnet tool install --global dotnet-ef # --version 9.*
# dotnet tool uninstall -g dotnet-ef
```

### Create project

```sh
dotnet new webapi -o TodoApi --use-controllers --no-https
cd TodoApi
code .

# (optional) add Swagger UI
dotnet add package NSwag.AspNetCore
sed -i '/app\.MapOpenApi();/a\
    app.UseSwaggerUi(options =>\
    {\
        options.DocumentPath = "/openapi/v1.json";\
    });' Program.cs
```

```cs
if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
    app.UseSwaggerUi(options =>
    {
        options.DocumentPath = "/openapi/v1.json";
    });
}
```

### Add entity class

```cs
namespace TodoApi.Models;

public class TodoItem
{
    public long Id { get; set; }
    public string? Name { get; set; }
    public bool IsComplete { get; set; }
}
```

### Add packages

```sh
dotnet add package Npgsql.EntityFrameworkCore.PostgreSQL # --version 9.*
# or
dotnet add package Microsoft.EntityFrameworkCore.InMemory
```

### Add database context

```cs
using Microsoft.EntityFrameworkCore;

namespace NewWebApi.Models;

public class TodoContext : DbContext
{
    public DbSet<TodoItem> TodoItems { get; set; }

    public TodoContext(DbContextOptions<TodoContext> options) : base(options)
    {
    }

    // optional
    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<TodoItem>().ToTable("TodoItem");
    }
}
```

### Register database context

Open Program.cs

```cs
builder.Services.AddDbContext<TodoContext>(opt =>
    opt.UseInMemoryDatabase("TodoList"));

builder.Services.AddDbContext<TodoContext>(options => options
    .UseNpgsql(builder.Configuration.GetConnectionString("TodoDb")));

builder.Services.AddDbContext<TodoContext>(options =>
{
    options.UseNpgsql(builder.Configuration.GetConnectionString("TodoDb"));

    if (builder.Environment.IsDevelopment())
    {
        options.EnableSensitiveDataLogging();
    }
});
```

### Set connection string

Open `appsettings.json`

```json
{
  "ConnectionStrings": {
    "TodoDb": "Host=localhost;Username=postgres;Password=P@ssw0rd;Database=TodoDb"
  }
}
```

### Add migration

```sh
dotnet add package Microsoft.EntityFrameworkCore.Design # --version 9.*
dotnet ef migrations add InitialMigration
dotnet ef database update # create the db, apply the first migration
```

### Worh with migrations

```sh
dotnet ef migrations list
dotnet ef database update LastGoodMigration # undo the migration
dotnet ef database update 0 # reset to never migrate state
dotnet ef migrations remove # remove last migration files
```

## Generate controller code

```sh
dotnet add package Microsoft.EntityFrameworkCore.SqlServer
dotnet add package Microsoft.EntityFrameworkCore.Tools
dotnet add package Microsoft.VisualStudio.Web.CodeGeneration.Design
dotnet tool install -g dotnet-aspnet-codegenerator

dotnet aspnet-codegenerator controller -name TodoItemsController -async -api -m TodoItem -dc TodoContext -outDir Controllers
```

## Others

```sh
dotnet ef dbcontext list
```

```cs
Configure<AbpDbContextOptions>(options =>
{
    options.Configure(ctx =>
    {
        ctx.UseNpgsql();
        ctx.DbContextOptions.EnableSensitiveDataLogging();
    });
});
```
