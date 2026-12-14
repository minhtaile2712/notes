---
title: fluentvalidation
---

# FluentValidation

Add packages

```sh
dotnet add package FluentValidation
dotnet add package FluentValidation.AspNetCore
```

Add this in `Program.cs`:

```cs
builder.Services.AddFluentValidationAutoValidation();
builder.Services.AddScoped<IValidator<RequestDto>, RequestDtoValidator>();
```

Example class:

```cs
public class RequestDtoValidator : AbstractValidator<RequestDto>
{
    public RequestDtoValidator()
    {
        RuleFor(x => x.State).IsInEnum();
    }
}
```
