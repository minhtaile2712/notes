---
title: web-servers
---

```cs
var app = WebApplication.Create(args);
app.MapGet("/", () => "Hello World!");
app.Run();
```

```cs
var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
app.MapGet("/", () => "Hello World!");
app.Run("http://localhost:3000");
```

```js
const express = require('express');
const app = express();
app.get('/', (_, res) => res.send('Hello World!'));
app.listen(3000);
```
